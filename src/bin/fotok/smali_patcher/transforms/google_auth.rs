use crate::smali_patcher::transforms::TransformResult;
use anyhow::bail;
use regex::Regex;

const GOOGLE_AUTH_CLASS: &str = "Lcom/bytedance/lobby/google/GoogleAuth;";
const GOOGLE_LOGIN_FIX_MARKER: &str = "# FOTOK_GOOGLE_LOGIN_FIX";
const GOOGLE_ONE_TAP_AUTH_CLASS: &str = "Lcom/bytedance/lobby/google/GoogleOneTapAuth;";

pub(in crate::smali_patcher) fn patch_fotok_google_login(content: &str) -> TransformResult<'_> {
    if !is_target_class(content) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(concat!(
        r"(?ms)^(?P<header>\.method (?P<modifiers>[^\r\n]*?) ",
        r"(?P<name>[^\s(]+)\(\)Z[ \t]*)\r?\n.*?^\.end method[ \t]*$"
    ))?;
    let mut existing_fixes = 0;
    let mut replacements = Vec::new();

    for captures in method_pattern.captures_iter(content) {
        let modifiers = captures["modifiers"].split_whitespace().collect::<Vec<_>>();
        if !modifiers.contains(&"public") || !modifiers.contains(&"final") {
            continue;
        }

        let method = captures.get(0).expect("Google auth method capture");
        let method_text = method.as_str();
        let marker_count = method_text.matches(GOOGLE_LOGIN_FIX_MARKER).count();
        if marker_count == 1 {
            if !method_text.contains("    const/4 v0, 0x0\n\n    return v0") {
                bail!("Google login method contains an incomplete FoTok fix");
            }
            existing_fixes += 1;
            continue;
        }
        if marker_count != 0 {
            bail!("Google login method contains duplicate FoTok fix markers");
        }
        if method_text.contains(".annotation ") {
            bail!("Google login boolean method contains unsupported annotations");
        }
        if modifiers.contains(&"native") || modifiers.contains(&"abstract") {
            bail!("Google login boolean method has no patchable implementation");
        }

        let header = captures
            .name("header")
            .expect("Google auth method header")
            .as_str()
            .trim_end();
        let replacement = format!(
            "{header}\n    .locals 1\n\n    {GOOGLE_LOGIN_FIX_MARKER}\n\
             \n    const/4 v0, 0x0\n\n    return v0\n.end method"
        );
        replacements.push((method.start(), method.end(), replacement));
    }

    if content.matches(GOOGLE_LOGIN_FIX_MARKER).count() != existing_fixes {
        bail!("Google auth class contains a partial or misplaced FoTok fix");
    }
    if replacements.is_empty() {
        return Ok((content.into(), 0));
    }

    let replacement_count = replacements.len();
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    for (start, end, replacement) in replacements {
        patched.push_str(&content[cursor..start]);
        patched.push_str(&replacement);
        cursor = end;
    }
    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacement_count))
}

fn is_target_class(content: &str) -> bool {
    content.lines().any(|line| {
        let line = line.trim_end_matches('\r');
        line.starts_with(".class ")
            && (line.ends_with(GOOGLE_AUTH_CLASS) || line.ends_with(GOOGLE_ONE_TAP_AUTH_CLASS))
    })
}
