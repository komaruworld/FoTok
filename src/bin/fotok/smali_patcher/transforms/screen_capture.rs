use anyhow::{Result, bail};
use regex::{Captures, Regex};

const CALLBACK_MARKER: &str = "# FOTOK_DISABLE_SCREEN_CAPTURE_CALLBACK";
const CLEAR_MODE_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;"
);
const DISPLAY_ADDED_LOG_MARKER: &str = "[onDisplayAdded]";
const DISPLAY_ADDED_METHOD: &str = "onDisplayAdded";
const DISPLAY_ADDED_PATCH_MARKER: &str = "# FOTOK_DISABLE_DISPLAY_ADDED";
const DISPLAY_REMOVED_LOG_MARKER: &str = "[onDisplayRemoved]";
const DISPLAY_REMOVED_METHOD: &str = "onDisplayRemoved";
const DISPLAY_REMOVED_PATCH_MARKER: &str = "# FOTOK_DISABLE_DISPLAY_REMOVED";

pub(in crate::smali_patcher) fn patch_fotok_screen_capture_detection(
    content: &str,
) -> Result<(String, usize)> {
    let (mut patched, mut replacements) = disable_clear_mode_callbacks(content)?;

    let callback_pattern = Regex::new(concat!(
        r"(?m)^(?P<indent>[ \t]*)invoke-virtual(?:/range)?[ \t]+",
        r"\{[^}\r\n]+\},[ \t]+Landroid/app/Activity;->",
        r"(?:registerScreenCaptureCallback\(Ljava/util/concurrent/Executor;",
        r"Landroid/app/Activity\$ScreenCaptureCallback;\)|",
        r"unregisterScreenCaptureCallback\(Landroid/app/Activity\$ScreenCaptureCallback;\))",
        r"V[ \t]*\r?$"
    ))?;
    let callback_count = callback_pattern.find_iter(&patched).count();
    if callback_count == 0 {
        return Ok((patched, replacements));
    }

    patched = callback_pattern
        .replace_all(&patched, |captures: &Captures<'_>| {
            let indent = captures.name("indent").expect("callback indent").as_str();
            format!("{indent}{CALLBACK_MARKER}\n{indent}nop")
        })
        .into_owned();
    replacements += callback_count;

    Ok((patched, replacements))
}

fn disable_clear_mode_callbacks(content: &str) -> Result<(String, usize)> {
    if !content.contains(CLEAR_MODE_CLASS) {
        return Ok((content.to_string(), 0));
    }

    let (patched, added_replacements) = disable_clear_mode_callback(
        content,
        DISPLAY_ADDED_METHOD,
        DISPLAY_ADDED_LOG_MARKER,
        DISPLAY_ADDED_PATCH_MARKER,
    )?;
    let (patched, removed_replacements) = disable_clear_mode_callback(
        &patched,
        DISPLAY_REMOVED_METHOD,
        DISPLAY_REMOVED_LOG_MARKER,
        DISPLAY_REMOVED_PATCH_MARKER,
    )?;

    Ok((patched, added_replacements + removed_replacements))
}

fn disable_clear_mode_callback(
    content: &str,
    method_name: &str,
    log_marker: &str,
    patch_marker: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(&format!(
        r"(?ms)^\.method[^\r\n]*\s{}\(I\)V[ \t]*\r?\n.*?^\.end method[ \t]*\r?$",
        regex::escape(method_name)
    ))?;
    let matching_methods = method_pattern.find_iter(content).collect::<Vec<_>>();
    if matching_methods.len() != 1 {
        bail!(
            "screen-capture target {method_name}(I)V matched {} times, expected 1",
            matching_methods.len()
        );
    }

    let method_match = matching_methods[0];
    let method = method_match.as_str();
    if method.matches(log_marker).count() != 1 {
        bail!("screen-capture target {method_name}(I)V is missing its log marker");
    }

    let patch_marker_count = method.matches(patch_marker).count();
    if patch_marker_count == 1 {
        if !method.contains(&format!("    {patch_marker}\n    return-void")) {
            bail!("screen-capture target {method_name}(I)V contains a partial FoTok patch");
        }
        return Ok((content.to_string(), 0));
    }
    if patch_marker_count != 0 {
        bail!("screen-capture target {method_name}(I)V contains duplicate FoTok patches");
    }

    let registers_pattern = Regex::new(r"(?m)^[ \t]*\.(?:registers|locals)[ \t]+\d+[ \t]*\r?\n")?;
    let Some(registers_match) = registers_pattern.find(method) else {
        bail!("screen-capture target {method_name}(I)V has no register directive");
    };
    let insertion = format!("\n    {patch_marker}\n    return-void\n");
    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..registers_match.end()]);
    patched_method.push_str(&insertion);
    patched_method.push_str(&method[registers_match.end()..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);
    Ok((patched, 1))
}
