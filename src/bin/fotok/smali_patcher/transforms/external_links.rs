use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, bail};
use regex::Regex;

const BRIDGE_CLASS: &str = "Ldev/fotok/bridge/FoTokExternalBrowser;";
const ROUTER_MARKER: &str = "# FOTOK_OPEN_SPARK_THIRD_EXTERNALLY";
const ROUTER_LABEL: &str = ":fotok_external_spark_router_original";
const ROUTER_PARAMETERS: &str = concat!(
    "Landroid/content/Context;",
    "Lcom/bytedance/hybrid/spark/third/router/SparkThirdContext;"
);
const ROUTER_STRINGS: &[&str] = &["\"ContainerId\"", "\"Context_startActivity_1\""];
const SPARK_ACTIVITY_CLASS: &str =
    ".class public final Lcom/bytedance/hybrid/spark/page/SparkActivity;";
const SPARK_ACTIVITY_MARKER: &str = "# FOTOK_OPEN_SPARK_ACTIVITY_EXTERNALLY";
const SPARK_ACTIVITY_LABEL: &str = ":fotok_external_spark_activity_original";
const SPARK_CONTEXT_STRING: &str = "\"SparkContextContainerId\"";
const STORY_MARKER: &str = "# FOTOK_OPEN_STORY_LINK_EXTERNALLY";
const STORY_LABEL: &str = ":fotok_external_story_original";
const STORY_PARAMETERS: &str = "Lcom/ss/android/ugc/aweme/sticker/data/InteractStickerStruct;";
const STORY_STRING: &str = "\"external_website_security_pop_up_window_show\"";

pub(in crate::smali_patcher) fn patch_fotok_external_links(content: &str) -> TransformResult<'_> {
    if ROUTER_STRINGS.iter().all(|marker| content.contains(marker)) {
        return patch_method_entry(
            content,
            MethodTarget {
                description: "Spark third-party router",
                signature_pattern: &format!(
                    r"\.method[^\r\n]*\bstatic\b[^\r\n]*\({}\)V",
                    regex::escape(ROUTER_PARAMETERS)
                ),
                required_strings: ROUTER_STRINGS,
                marker: ROUTER_MARKER,
                label: ROUTER_LABEL,
                hook: &format!(
                    "invoke-static/range {{p0 .. p1}}, {BRIDGE_CLASS}->openSparkThirdContext(Landroid/content/Context;Ljava/lang/Object;)Z"
                ),
                parameter_registers: 2,
            },
        );
    }

    if content.contains(STORY_STRING) {
        return patch_method_entry(
            content,
            MethodTarget {
                description: "story external-link sheet",
                signature_pattern: &format!(
                    r"\.method public final [^\s(]+\({}\)V",
                    regex::escape(STORY_PARAMETERS)
                ),
                required_strings: &[STORY_STRING],
                marker: STORY_MARKER,
                label: STORY_LABEL,
                hook: &format!(
                    "invoke-static/range {{p0 .. p1}}, {BRIDGE_CLASS}->openStoryLink(Ljava/lang/Object;Ljava/lang/Object;)Z"
                ),
                parameter_registers: 2,
            },
        );
    }

    if content.contains(SPARK_ACTIVITY_CLASS) && content.contains(SPARK_CONTEXT_STRING) {
        return patch_spark_activity(content);
    }

    Ok((content.into(), 0))
}

struct MethodTarget<'a> {
    description: &'a str,
    signature_pattern: &'a str,
    required_strings: &'a [&'a str],
    marker: &'a str,
    label: &'a str,
    hook: &'a str,
    parameter_registers: usize,
}

fn patch_method_entry<'a>(content: &'a str, target: MethodTarget<'_>) -> TransformResult<'a> {
    let method_pattern = Regex::new(&format!(
        r"(?ms)^{}[ \t]*\r?\n.*?^\.end method[ \t]*\r?$",
        target.signature_pattern
    ))?;
    let matches = method_pattern
        .find_iter(content)
        .filter(|method_match| {
            target
                .required_strings
                .iter()
                .all(|marker| method_match.as_str().contains(marker))
        })
        .collect::<Vec<_>>();
    if matches.len() != 1 {
        bail!(
            "{} matched {} methods, expected 1",
            target.description,
            matches.len()
        );
    }

    let method_match = matches[0];
    let method = method_match.as_str();
    validate_existing_hook(method, &target)?;
    if method.contains(target.marker) {
        return Ok((content.into(), 0));
    }
    ensure_v0_local(method, target.parameter_registers, target.description)?;

    let entry = method_entry_offset(method, target.description)?;
    let hook = format!(
        "    {}\n    {}\n\n    move-result v0\n\n    if-eqz v0, {}\n\n    return-void\n\n    {}\n",
        target.marker, target.hook, target.label, target.label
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

fn patch_spark_activity(content: &str) -> TransformResult<'_> {
    let method_pattern = Regex::new(concat!(
        r"(?ms)^\.method[^\r\n]*\sonCreate\(Landroid/os/Bundle;\)V",
        r"[ \t]*\r?\n.*?^\.end method[ \t]*\r?$"
    ))?;
    let matches = method_pattern
        .find_iter(content)
        .filter(|method_match| method_match.as_str().contains(SPARK_CONTEXT_STRING))
        .collect::<Vec<_>>();
    if matches.len() != 1 {
        bail!(
            "Spark activity onCreate matched {} methods, expected 1",
            matches.len()
        );
    }

    let method_match = matches[0];
    let method = method_match.as_str();
    let target = MethodTarget {
        description: "Spark activity onCreate",
        signature_pattern: "",
        required_strings: &[SPARK_CONTEXT_STRING],
        marker: SPARK_ACTIVITY_MARKER,
        label: SPARK_ACTIVITY_LABEL,
        hook: concat!(
            "invoke-static/range {p0 .. p0}, ",
            "Ldev/fotok/bridge/FoTokExternalBrowser;->",
            "openSparkActivity(Landroid/app/Activity;)Z"
        ),
        parameter_registers: 2,
    };
    validate_existing_hook(method, &target)?;
    if method.contains(SPARK_ACTIVITY_MARKER) {
        return Ok((content.into(), 0));
    }
    ensure_v0_local(method, target.parameter_registers, target.description)?;

    let super_pattern = Regex::new(concat!(
        r"(?m)^[ \t]*invoke-super(?:/range)?[ \t]+\{p0(?:[ \t]*\.\.[ \t]*p1|,[ \t]*p1)\},",
        r"[ \t]+L[^;\r\n]+;->onCreate\(Landroid/os/Bundle;\)V[ \t]*\r?$"
    ))?;
    let super_calls = super_pattern.find_iter(method).collect::<Vec<_>>();
    if super_calls.len() != 1 {
        bail!(
            "Spark activity onCreate matched {} super calls, expected 1",
            super_calls.len()
        );
    }

    let super_call = super_calls[0];
    let insertion = format!(
        "\n\n    {SPARK_ACTIVITY_MARKER}\n    {}\n\n    move-result v0\n\n    if-eqz v0, {SPARK_ACTIVITY_LABEL}\n\n    return-void\n\n    {SPARK_ACTIVITY_LABEL}",
        target.hook
    );
    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..super_call.end()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[super_call.end()..]);

    Ok((
        replace_method(content, method_match, &patched_method).into(),
        1,
    ))
}

fn validate_existing_hook(method: &str, target: &MethodTarget<'_>) -> Result<()> {
    let marker_count = method.matches(target.marker).count();
    let hook_count = method.matches(target.hook).count();
    let label_count = method.matches(target.label).count();
    if marker_count == 0 && hook_count == 0 && label_count == 0 {
        return Ok(());
    }
    if marker_count == 1 && hook_count == 1 && label_count == 2 {
        return Ok(());
    }
    bail!(
        "{} contains a partial or duplicate FoTok hook",
        target.description
    )
}

fn ensure_v0_local(method: &str, parameter_registers: usize, description: &str) -> Result<()> {
    let directive_pattern = Regex::new(r"(?m)^[ \t]*\.(registers|locals)[ \t]+(\d+)[ \t]*\r?$")?;
    let Some(captures) = directive_pattern.captures(method) else {
        bail!("{description} has no register directive");
    };
    let directive = captures.get(1).expect("register directive").as_str();
    let count = captures
        .get(2)
        .expect("register count")
        .as_str()
        .parse::<usize>()?;
    let has_local = match directive {
        "locals" => count > 0,
        "registers" => count > parameter_registers,
        _ => false,
    };
    if !has_local {
        bail!("{description} has no v0 local register");
    }
    Ok(())
}

pub(super) fn method_entry_offset(method: &str, description: &str) -> Result<usize> {
    let directive_pattern = Regex::new(r"(?m)^[ \t]*\.(?:registers|locals)[ \t]+\d+[ \t]*\r?$")?;
    let Some(directive) = directive_pattern.find(method) else {
        bail!("{description} has no register directive");
    };

    let mut cursor = consume_line_break(method, directive.end());
    loop {
        let Some((line_end, next_line)) = line_bounds(method, cursor) else {
            bail!("{description} has no executable body");
        };
        let trimmed = method[cursor..line_end].trim();
        if trimmed.is_empty() {
            cursor = next_line;
            continue;
        }
        if trimmed.starts_with(".annotation ") {
            cursor = annotation_end(method, cursor, description)?;
            continue;
        }
        return Ok(cursor);
    }
}

fn annotation_end(method: &str, mut cursor: usize, description: &str) -> Result<usize> {
    loop {
        let Some((line_end, next_line)) = line_bounds(method, cursor) else {
            bail!("{description} has an unterminated annotation");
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
