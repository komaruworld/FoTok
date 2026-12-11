use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, bail};
use regex::{Captures, Regex};

use crate::class_profile::classes;

const LONG_PRESS_ENABLE_KEY: &str = "long_press_speed_up_enable";
const LONG_PRESS_ENABLE_MARKER: &str = "# FOTOK_ENABLE_LONG_PRESS_SPEED";
const LONG_PRESS_ENABLE_METHOD: &str = "<clinit>()V";
const LONG_PRESS_ENABLE_PARAMETERS: &str = "ILjava/lang/String;ZZ";
const LONG_PRESS_ENABLE_RETURN_TYPE: &str = "Z";
const LONG_PRESS_ENABLE_HOOK: &str = concat!(
    "Ldev/fotok/bridge/FoTokPlayback;->",
    "overrideLongPressSpeedUpEnabled(Z)Z"
);
const LONG_PRESS_LOCK_KEY: &str = "long_press_speed_up_lock";
const LONG_PRESS_LOCK_MARKER: &str = "# FOTOK_ENABLE_LONG_PRESS_SPEED_LOCK";
const LONG_PRESS_LOCK_METHOD: &str = "invoke()Ljava/lang/Object;";
const LONG_PRESS_LOCK_PARAMETERS: &str = "IILjava/lang/String;Z";
const LONG_PRESS_LOCK_RETURN_TYPE: &str = "I";
const LONG_PRESS_LOCK_HOOK: &str = concat!(
    "Ldev/fotok/bridge/FoTokPlayback;->",
    "overrideLongPressSpeedUpLockDistance(I)I"
);
const REMEMBER_SPEED_HOOK: &str = "Ldev/fotok/bridge/FoTokPlayback;->rememberPlaybackSpeed(F)V";
const REMEMBER_SPEED_MARKER: &str = "# FOTOK_REMEMBER_PLAYBACK_SPEED";
const RESTORE_SPEED_HOOK: &str = "Ldev/fotok/bridge/FoTokPlayback;->getPlaybackSpeed()F";
const RESTORE_SPEED_MARKER: &str = "# FOTOK_RESTORE_PLAYBACK_SPEED";
const SPEED_STATE_SOURCE: &str = "\"swipe_up_lock_persist\"";
const AWEME_DESCRIPTOR: &str = "Lcom/ss/android/ugc/aweme/feed/model/Aweme;";

pub(in crate::smali_patcher) fn patch_clear_display_lock(content: &str) -> TransformResult<'_> {
    // Both supported versions use this field for setSupportSwipeKeepImmersive.
    // The panel and its swipe listeners read it directly, bypassing the getter.
    const FIELD: &str =
        "Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;->LLJJL:Z";
    const HOOK: &str = "Ldev/fotok/bridge/FoTokPlayback;->keepClearDisplayOnSwipe(Z)Z";
    if !content.contains(FIELD) {
        return Ok((content.into(), 0));
    }

    let read = Regex::new(&format!(
        r"(?m)^[ \t]*iget-boolean[ \t]+([vp]\d+),[ \t]*[vp]\d+,[ \t]*{}[ \t]*\r?$",
        regex::escape(FIELD)
    ))?;
    let count = read.find_iter(content).count();
    let existing = content.matches(HOOK).count();
    if existing == count {
        return Ok((content.into(), 0));
    }
    if existing != 0 {
        bail!("incomplete clear display lock patch: {existing} hooks for {count} reads");
    }
    let patched = read.replace_all(content, |captures: &Captures<'_>| {
        let register = &captures[1];
        format!(
            "{}\n\n    invoke-static {{{register}}}, {HOOK}\n\n    move-result {register}",
            &captures[0]
        )
    });
    Ok((patched, count))
}

pub(in crate::smali_patcher) fn patch_fotok_playback_speed(content: &str) -> TransformResult<'_> {
    let descriptor = super::smali_class_descriptor(content);
    if descriptor == Some(classes().feed_panel.as_str()) {
        return patch_selected_playback_speed(content);
    }
    if descriptor == Some(classes().player.as_str()) {
        return patch_rendered_playback_speed(content);
    }
    if content.contains(SPEED_STATE_SOURCE) {
        return patch_inherited_playback_speed(content);
    }
    Ok((content.into(), 0))
}

fn patch_inherited_playback_speed(content: &str) -> TransformResult<'_> {
    let Some(descriptor) = super::smali_class_descriptor(content) else {
        return Ok((content.into(), 0));
    };
    if !content.contains(&format!("->LIZIZ:{AWEME_DESCRIPTOR}"))
        || !content.contains(&format!("{descriptor}->LIZLLL:F"))
    {
        return Ok((content.into(), 0));
    }

    let mut result = (content.into(), 0);
    for (getter, field) in [("LIZIZ", "LIZLLL"), ("LIZJ", "LIZJ")] {
        result = super::chain_patch(result, |text| {
            patch_speed_getter(text, descriptor, getter, field)
        })?;
    }
    Ok(result)
}

fn patch_speed_getter<'a>(
    content: &'a str,
    descriptor: &str,
    getter: &str,
    field: &str,
) -> TransformResult<'a> {
    let method_pattern = Regex::new(&format!(
        r"(?ms)^\.method public static {getter}\({}\)F[ \t]*\r?\n.*?^\.end method[ \t]*\r?$",
        regex::escape(AWEME_DESCRIPTOR)
    ))?;
    let Some(method_match) = method_pattern.find(content) else {
        bail!("playback state getter {getter} is missing");
    };
    let method = method_match.as_str();
    let different_item_pattern = Regex::new(concat!(
        r"(?m)^[ \t]*invoke-static \{v1, v0\}, ",
        r"Landroid/text/TextUtils;->equals\(Ljava/lang/CharSequence;Ljava/lang/CharSequence;\)Z",
        r"[ \t]*\r?\n(?:(?:[ \t]*\.line [0-9]+)?[ \t]*\r?\n)*",
        r"[ \t]*move-result v0[ \t]*\r?\n(?:(?:[ \t]*\.line [0-9]+)?[ \t]*\r?\n)*",
        r"[ \t]*if-nez v0, (?P<same_item>:[^\s]+)[ \t]*\r?$"
    ))?;
    let Some(branch) = different_item_pattern.captures(method) else {
        bail!("playback state getter {getter} has no item comparison");
    };
    let label = &branch["same_item"];
    let same_item_read = Regex::new(&format!(
        r"(?m)^[ \t]*{}[ \t]*\r?\n(?:(?:[ \t]*\.line [0-9]+)?[ \t]*\r?\n)*[ \t]*sget v0, {}->{field}:F[ \t]*\r?$",
        regex::escape(label),
        regex::escape(descriptor)
    ))?;
    if !same_item_read.is_match(method) {
        bail!("playback state getter {getter} has no same-item speed read");
    }
    if method.matches(RESTORE_SPEED_HOOK).count() == 1 {
        return Ok((content.into(), 0));
    }
    if method.contains(RESTORE_SPEED_HOOK) {
        bail!("playback state getter {getter} contains duplicate FoTok hooks");
    }

    // Let an explicit choice on this item reach the player, including a reset to 1x.
    // On a different item the native menu and edge gesture need the same speed
    // that FoTok restored on the player before the first frame.
    let entry = branch.get(0).expect("item comparison").end();
    let mut patched_method = method.to_owned();
    patched_method.insert_str(
        entry,
        &format!(
            "\n\n    if-eqz p0, :fotok_playback_stock\n\n    invoke-static {{}}, {RESTORE_SPEED_HOOK}\n\n    move-result v0\n\n    const/high16 v1, 0x3f800000\n\n    cmpl-float v1, v0, v1\n\n    if-eqz v1, :fotok_playback_stock\n\n    return v0\n\n    :fotok_playback_stock"
        ),
    );
    Ok((
        replace_method(content, method_match, &patched_method).into(),
        1,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_long_press_speed_lock(
    content: &str,
) -> TransformResult<'_> {
    let initial = patch_experiment_result(
        content,
        ExperimentHook {
            key: LONG_PRESS_ENABLE_KEY,
            marker: LONG_PRESS_ENABLE_MARKER,
            method_signature: LONG_PRESS_ENABLE_METHOD,
            parameters: LONG_PRESS_ENABLE_PARAMETERS,
            return_type: LONG_PRESS_ENABLE_RETURN_TYPE,
            hook: LONG_PRESS_ENABLE_HOOK,
        },
    )?;
    super::chain_patch(initial, |text| {
        patch_experiment_result(
            text,
            ExperimentHook {
                key: LONG_PRESS_LOCK_KEY,
                marker: LONG_PRESS_LOCK_MARKER,
                method_signature: LONG_PRESS_LOCK_METHOD,
                parameters: LONG_PRESS_LOCK_PARAMETERS,
                return_type: LONG_PRESS_LOCK_RETURN_TYPE,
                hook: LONG_PRESS_LOCK_HOOK,
            },
        )
    })
}

struct ExperimentHook<'a> {
    key: &'a str,
    marker: &'a str,
    method_signature: &'a str,
    parameters: &'a str,
    return_type: &'a str,
    hook: &'a str,
}

fn patch_experiment_result<'a>(content: &'a str, hook: ExperimentHook<'_>) -> TransformResult<'a> {
    let quoted_key = format!("\"{}\"", hook.key);
    if !content.contains(&quoted_key) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(&format!(
        r"(?ms)^\.method[^\r\n]*\s{}[ \t]*\r?\n.*?^\.end method[ \t]*\r?$",
        regex::escape(hook.method_signature)
    ))?;
    let result_pattern = Regex::new(&format!(
        concat!(
            r"(?m)^(?P<result>[ \t]*invoke-(?:static|virtual|interface)(?:/range)?",
            r"[ \t]+\{{[^}}\r\n]+\}},[ \t]+L[^;\r\n]+;->[^\s(]+\({}\){}[ \t]*\r?\n",
            r"(?:[ \t]*\r?\n)*[ \t]*move-result[ \t]+(?P<register>[vp]\d+)[ \t]*\r?)$"
        ),
        regex::escape(hook.parameters),
        regex::escape(hook.return_type)
    ))?;

    let matching_methods = method_pattern
        .find_iter(content)
        .filter(|method_match| {
            let method = method_match.as_str();
            method.contains(&quoted_key) && result_pattern.is_match(method)
        })
        .collect::<Vec<_>>();
    if matching_methods.is_empty() {
        return Ok((content.into(), 0));
    }
    if matching_methods.len() != 1 {
        bail!(
            "playback experiment {} matched {} methods, expected 1",
            hook.key,
            matching_methods.len()
        );
    }

    let method_match = matching_methods[0];
    let method = method_match.as_str();
    let marker_count = method.matches(hook.marker).count();
    let hook_count = method.matches(hook.hook).count();
    if marker_count == 1 && hook_count == 1 {
        return Ok((content.into(), 0));
    }
    if marker_count != 0 || hook_count != 0 {
        bail!(
            "playback experiment {} contains a partial or duplicate FoTok hook",
            hook.key
        );
    }

    let result_count = result_pattern.find_iter(method).count();
    if result_count != 1 {
        bail!(
            "playback experiment {} matched {result_count} result calls, expected 1",
            hook.key
        );
    }
    let patched_method = result_pattern
        .replace(method, |captures: &Captures<'_>| {
            let result = captures.name("result").expect("experiment result").as_str();
            let register = captures
                .name("register")
                .expect("experiment result register")
                .as_str();
            format!(
                "{result}\n\n    {}\n    invoke-static {{{register}}}, {}\n\n    move-result {register}",
                hook.marker, hook.hook
            )
        })
        .into_owned();

    let mut patched = String::with_capacity(content.len() + patched_method.len() - method.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);
    Ok((patched.into(), 1))
}

fn patch_selected_playback_speed(content: &str) -> TransformResult<'_> {
    let method_pattern = Regex::new(concat!(
        r"(?ms)^\.method[^\r\n]*\sonFeedSpeedSelectedEvent\([^)]*\)V",
        r"[ \t]*\r?\n.*?^\.end method[ \t]*\r?$"
    ))?;
    let method_matches = method_pattern.find_iter(content).collect::<Vec<_>>();
    if method_matches.len() != 1 {
        bail!(
            "playback speed selection matched {} methods, expected 1",
            method_matches.len()
        );
    }

    let method_match = method_matches[0];
    let method = method_match.as_str();
    validate_existing_hook(
        method,
        REMEMBER_SPEED_MARKER,
        REMEMBER_SPEED_HOOK,
        "playback speed selection",
    )?;
    if method.contains(REMEMBER_SPEED_HOOK) {
        return Ok((content.into(), 0));
    }

    let float_result_pattern = Regex::new(concat!(
        r"(?m)^(?P<result>[ \t]*invoke-(?:static|virtual|interface)(?:/range)?",
        r"[ \t]+\{[^}\r\n]*\},[ \t]+L[^;\r\n]+;->[^\s(]+\([^)]*\)F[ \t]*\r?\n",
        r"(?:[ \t]*\r?\n)*[ \t]*move-result[ \t]+(?P<register>[vp]\d+)[ \t]*\r?)$"
    ))?;
    let Some(result_match) = float_result_pattern.captures(method) else {
        bail!("playback speed selection has no float-returning call");
    };
    let whole = result_match.get(0).expect("playback speed float result");
    let register = result_match
        .name("register")
        .expect("playback speed result register")
        .as_str();
    let insertion = format!(
        "{}\n\n    {REMEMBER_SPEED_MARKER}\n    invoke-static {{{register}}}, {REMEMBER_SPEED_HOOK}",
        whole.as_str()
    );
    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..whole.start()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[whole.end()..]);

    Ok((
        replace_method(content, method_match, &patched_method).into(),
        1,
    ))
}

fn patch_rendered_playback_speed(content: &str) -> TransformResult<'_> {
    let method_pattern = Regex::new(&format!(
        concat!(
            r"(?ms)^\.method public final onRenderFirstFrame\({}\)V",
            r"[ \t]*\r?\n.*?^\.end method[ \t]*\r?$"
        ),
        regex::escape(&classes().first_frame_event)
    ))?;
    let method_matches = method_pattern.find_iter(content).collect::<Vec<_>>();
    if method_matches.len() != 1 {
        bail!(
            "playback first-frame callback matched {} methods, expected 1",
            method_matches.len()
        );
    }

    let method_match = method_matches[0];
    let method = method_match.as_str();
    let speed_setter = resolve_playback_speed_setter(content)?;
    let setter_call = format!(
        "invoke-virtual {{p0, v0}}, {}->{speed_setter}(F)V",
        classes().player
    );
    validate_existing_hook(
        method,
        RESTORE_SPEED_MARKER,
        RESTORE_SPEED_HOOK,
        "playback first-frame callback",
    )?;
    if method.contains(RESTORE_SPEED_HOOK) {
        if method.matches(&setter_call).count() != 1 {
            bail!("playback first-frame callback has a stale or missing speed setter call");
        }
        return Ok((content.into(), 0));
    }

    let registers_pattern = Regex::new(r"(?m)^[ \t]*\.(?:registers|locals)[ \t]+\d+[ \t]*\r?$")?;
    let Some(registers_match) = registers_pattern.find(method) else {
        bail!("playback first-frame callback has no register directive");
    };
    let entry = method_entry_offset(method, registers_match.end())?;
    let hook = format!(
        "    {RESTORE_SPEED_MARKER}\n    invoke-static {{}}, {RESTORE_SPEED_HOOK}\n\n    move-result v0\n\n    {setter_call}\n\n"
    );
    let mut patched_method = String::with_capacity(method.len() + hook.len());
    patched_method.push_str(&method[..entry]);
    patched_method.push_str(&hook);
    patched_method.push_str(&method[entry..]);

    Ok((
        replace_method(content, method_match, &patched_method).into(),
        1,
    ))
}

fn resolve_playback_speed_setter(content: &str) -> Result<&str> {
    // TikTok 47.1.3 obfuscates setSpeed. Match its telemetry and player delegation
    // instead of emitting a reference that smali accepts but ART cannot resolve.
    let method_pattern = Regex::new(concat!(
        r"(?ms)^\.method public final (?P<name>[^\s(]+)\(F\)V[ \t]*\r?\n",
        r".*?^\.end method[ \t]*\r?$"
    ))?;
    let delegate_pattern = Regex::new(concat!(
        r"(?m)^[ \t]*invoke-interface \{[vp]\d+, p1\}, ",
        r"LX/[^;]+;->[^\s(]+\(F\)V[ \t]*\r?$"
    ))?;
    let manager_call = format!("{}->getPlayerManager()", classes().player);
    let setters = method_pattern
        .captures_iter(content)
        .filter(|captures| {
            let method = captures.get(0).expect("speed setter method").as_str();
            method.contains("\"speed_begin\"")
                && method.contains("\"begin_speed\"")
                && method.contains(&manager_call)
                && delegate_pattern.is_match(method)
        })
        .map(|captures| captures.name("name").expect("speed setter name").as_str())
        .collect::<Vec<_>>();
    if setters.len() != 1 {
        bail!(
            "playback speed setter matched {} methods, expected 1",
            setters.len()
        );
    }
    Ok(setters[0])
}

fn validate_existing_hook(method: &str, marker: &str, hook: &str, target: &str) -> Result<()> {
    let marker_count = method.matches(marker).count();
    let hook_count = method.matches(hook).count();
    if marker_count == hook_count && marker_count <= 1 {
        return Ok(());
    }
    bail!("{target} contains a partial or duplicate FoTok hook")
}

fn method_entry_offset(method: &str, register_end: usize) -> Result<usize> {
    let mut cursor = consume_line_break(method, register_end);
    loop {
        let Some((line_end, next_line)) = line_bounds(method, cursor) else {
            bail!("playback target method has no executable body");
        };
        let trimmed = method[cursor..line_end].trim();
        if trimmed.is_empty() {
            cursor = next_line;
            continue;
        }
        if trimmed.starts_with(".annotation ") {
            cursor = annotation_end(method, cursor)?;
            continue;
        }
        return Ok(cursor);
    }
}

fn annotation_end(method: &str, mut cursor: usize) -> Result<usize> {
    loop {
        let Some((line_end, next_line)) = line_bounds(method, cursor) else {
            bail!("playback target method has an unterminated annotation");
        };
        if method[cursor..line_end].trim() == ".end annotation" {
            return Ok(next_line);
        }
        cursor = next_line;
    }
}

fn line_bounds(content: &str, start: usize) -> Option<(usize, usize)> {
    if start >= content.len() {
        return None;
    }
    match content[start..].find('\n') {
        Some(relative_end) => {
            let end = start + relative_end;
            Some((end, end + 1))
        }
        None => Some((content.len(), content.len())),
    }
}

fn consume_line_break(content: &str, start: usize) -> usize {
    if content[start..].starts_with("\r\n") {
        start + 2
    } else if content[start..].starts_with('\n') {
        start + 1
    } else {
        start
    }
}

fn replace_method(content: &str, method_match: regex::Match<'_>, method: &str) -> String {
    let mut patched = String::with_capacity(content.len() + method.len() - method_match.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(method);
    patched.push_str(&content[method_match.end()..]);
    patched
}
