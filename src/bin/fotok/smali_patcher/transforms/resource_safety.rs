use crate::smali_patcher::transforms::TransformResult;
use regex::Regex;

// getStringOrFallback remains an external entry point for previously patched DEX files.
// Keep its name in this source so bridge obfuscation preserves those callers.

pub(in crate::smali_patcher) fn patch_fotok_missing_inner_push_string(
    content: &str,
) -> TransformResult<'_> {
    let owner = content
        .lines()
        .find(|line| line.starts_with(".class "))
        .and_then(|line| line.split_whitespace().last());
    let updated = crate::class_profile::tiktok_version() == "48.4.2";
    if !matches!(owner, Some("LX/0FDU;" | "LX/0ICi;")) {
        return Ok((content.into(), 0));
    }

    // Both the message and LIVE notification paths read this optional label.
    // Keep the original argument registers: neither path has a safe scratch register.
    let get_string_pattern = Regex::new(concat!(
        r"(?m)(?P<prefix>^[ \t]*const[ \t]+(?P<id>[vp]\d+),[ \t]*",
        r"(?P<resource>0x7f118e1f|0x7f11440b|0x7f11453f)[ \t]*(?:#[^\n]*)?\n",
        r"(?:(?:[ \t]*|[ \t]*\.line[^\n]*)\n)*)",
        r"(?P<indent>[ \t]*)invoke-virtual[ \t]+\{(?P<context>[vp]\d+),[ \t]*",
        r"(?P<invoke_id>[vp]\d+)\},[ \t]*",
        r"Landroid/content/Context;->getString\(I\)Ljava/lang/String;[ \t]*$"
    ))?;
    let mut replacements = 0;
    let patched = get_string_pattern.replace_all(content, |captures: &regex::Captures<'_>| {
        if captures["id"] != captures["invoke_id"] || updated != (&captures["resource"] == "0x7f11453f") {
            return captures[0].to_owned();
        }
        replacements += 1;
        format!(
            "{}{}invoke-static {{{}, {}}}, Ldev/fotok/bridge/FoTokResources;->getInnerPushString(Landroid/content/Context;I)Ljava/lang/String;",
            &captures["prefix"], &captures["indent"], &captures["context"], &captures["id"]
        )
    });
    Ok((patched, replacements))
}
