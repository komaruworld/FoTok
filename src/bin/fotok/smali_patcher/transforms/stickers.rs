use crate::smali_patcher::transforms::TransformResult;
use regex::Regex;
use std::sync::LazyLock;

const RENDERER_STORE_FIELD: &str =
    "->LL:Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;";
const SANITIZE_CALL: &str = "Ldev/fotok/bridge/FoTokStickerModerationBypass;->sanitize(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;";
static CONTENT_READ_PATTERN: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(
        r#"(?m)(?P<call>\s*invoke-interface(?:/range)?\s+\{[^}]+\},\s+L[^;\r\n]+;->getContent\(\)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;\s*\r?\n\s*move-result-object (?P<register>[vp]\d+))"#,
    )
    .expect("valid sticker content pattern")
});
static STORE_PATTERN: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(
        r#"(?m)(?P<call>\s*iput-object (?P<register>[vp]\d+), [vp]\d+, LX/0(?:Ugf|Ugg|IQO|IQM);->LL:Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;)"#,
    )
    .expect("valid sticker store pattern")
});

pub(in crate::smali_patcher) fn patch_fotok_comment_sticker_quick_save(
    content: &str,
) -> TransformResult<'_> {
    let is_experiment_class = content.lines().any(|line| {
        let line = line.trim();
        line.starts_with(".class ") && line.ends_with(COMMENT_STICKER_EXPERIMENT_CLASS)
    });
    if !is_experiment_class {
        return Ok((content.into(), 0));
    }

    let method_pattern =
        Regex::new(r#"(?ms)^\.method public static final LIZIZ\(\)Z\r?\n.*?^\.end method$"#)?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let replacement = format!(
        r#".method public static final LIZIZ()Z
    .registers 1

    const-string v0, "{COMMENT_STICKER_QUICK_SAVE_MARKER}"

    const/4 v0, 0x1

    return v0
.end method"#
    );
    if method_match.as_str() == replacement {
        return Ok((content.into(), 0));
    }

    let mut patched = String::with_capacity(content.len() + replacement.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&replacement);
    patched.push_str(&content[method_match.end()..]);
    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_sticker_moderation_bypass(
    content: &str,
) -> TransformResult<'_> {
    if !CONTENT_READ_PATTERN.is_match(content) && !content.contains(RENDERER_STORE_FIELD) {
        return Ok((content.into(), 0));
    }
    if !content.contains(
        ".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;",
    ) && !content.contains(".class public final LX/0TA7;")
        && !content
            .contains("Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;")
        && !content.contains(".class public final LX/0Ugf;")
        && !content.contains(".class public final LX/0Ugg;")
        && !content.contains(".class public final LX/0IQO;")
        && !content.contains(".class public final LX/0IQM;")
    {
        return Ok((content.into(), 0));
    }

    let (mut patched, mut replacements) = patch_sticker_template_register_sanitizer(
        content,
        &CONTENT_READ_PATTERN,
        SANITIZE_CALL,
        StickerSanitizerPosition::After,
    )?;

    let (store_patched, store_replacements) = patch_sticker_template_register_sanitizer(
        &patched,
        &STORE_PATTERN,
        SANITIZE_CALL,
        StickerSanitizerPosition::Before,
    )?;
    if store_replacements > 0 {
        patched = store_patched.into_owned().into();
        replacements += store_replacements;
    }

    let (type_patched, type_replacements) = patch_sticker_type_override(&patched)?;
    if type_replacements > 0 {
        patched = type_patched.into_owned().into();
        replacements += type_replacements;
    }

    Ok((patched, replacements))
}

pub(in crate::smali_patcher) fn patch_sticker_type_override(content: &str) -> TransformResult<'_> {
    const REUSED_SLOT: &str =
        "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;";
    const STICKER_TEMPLATE: &str =
        "Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;";
    const TYPE_MARKER: &str = r#""a:sticker_type""#;

    if !content.contains(&format!(".class public final {REUSED_SLOT}"))
        || content.contains("FoTokStickerModerationBypass;->visibleStickerType")
    {
        return Ok((content.into(), 0));
    }

    let getter_pattern = Regex::new(
        r#"(?ms)^\.method[^\r\n]*\s(?P<name>[^\s(]+)\(\)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;\r?\n(?P<body>.*?)^\.end method$"#,
    )?;
    let getter_name = getter_pattern.captures_iter(content).find_map(|captures| {
        let body = captures.name("body")?.as_str();
        if !body.contains(&format!("->getContent(){STICKER_TEMPLATE}")) {
            return None;
        }
        Some(captures.name("name")?.as_str().to_string())
    });
    let Some(getter_name) = getter_name else {
        return Ok((content.into(), 0));
    };

    let string_method_pattern =
        Regex::new(r#"(?ms)^\.method[^\r\n]*\)Ljava/lang/String;\r?\n.*?^\.end method$"#)?;
    let type_method = string_method_pattern
        .find_iter(content)
        .find(|method_match| method_match.as_str().contains(TYPE_MARKER));
    let Some(type_method) = type_method else {
        return Ok((content.into(), 0));
    };
    let method = type_method.as_str();
    let marker_offset = method.find(TYPE_MARKER).expect("type marker exists");
    let cast_pattern = Regex::new(
        r#"(?m)^(?P<indent>[ \t]*)check-cast (?P<register>[vp]\d+), Ljava/lang/String;\r?$"#,
    )?;
    let Some(cast_captures) = cast_pattern.captures(&method[marker_offset..]) else {
        return Ok((content.into(), 0));
    };
    let cast_match = cast_captures.get(0).expect("cast capture");
    let result_register = cast_captures
        .name("register")
        .expect("cast register capture")
        .as_str();
    let return_pattern = Regex::new(&format!(
        r#"(?m)^[ \t]*return-object {}\r?$"#,
        regex::escape(result_register)
    ))?;
    if !return_pattern.is_match(&method[marker_offset + cast_match.end()..]) {
        return Ok((content.into(), 0));
    }

    let insertion = format!(
        r#"

    invoke-virtual {{p0}}, {REUSED_SLOT}->{getter_name}(){STICKER_TEMPLATE}

    move-result-object p0

    invoke-static {{p0, {result_register}}}, Ldev/fotok/bridge/FoTokStickerModerationBypass;->visibleStickerType(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;Ljava/lang/String;)Ljava/lang/String;

    move-result-object {result_register}"#
    );
    let insertion_offset = type_method.start() + marker_offset + cast_match.end();
    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..insertion_offset]);
    patched.push_str(&insertion);
    patched.push_str(&content[insertion_offset..]);

    Ok((patched.into(), 1))
}

#[derive(Clone, Copy)]
pub(in crate::smali_patcher) enum StickerSanitizerPosition {
    Before,
    After,
}

pub(in crate::smali_patcher) fn patch_sticker_template_register_sanitizer<'a>(
    content: &'a str,
    pattern: &Regex,
    sanitize_call: &str,
    position: StickerSanitizerPosition,
) -> TransformResult<'a> {
    let mut patched = String::with_capacity(content.len() + 256);
    let mut last_end = 0;
    let mut replacements = 0;

    for captures in pattern.captures_iter(content) {
        let Some(whole_match) = captures.get(0) else {
            continue;
        };
        match position {
            StickerSanitizerPosition::Before => {
                let lookbehind_start = whole_match.start().saturating_sub(240);
                if content[lookbehind_start..whole_match.start()].contains(sanitize_call) {
                    continue;
                }
            }
            StickerSanitizerPosition::After => {
                let lookahead_end = (whole_match.end() + 240).min(content.len());
                if content[whole_match.end()..lookahead_end].contains(sanitize_call) {
                    continue;
                }
            }
        }

        let register = captures
            .name("register")
            .map(|match_| match_.as_str())
            .unwrap_or("v0");
        match position {
            StickerSanitizerPosition::Before => {
                patched.push_str(&content[last_end..whole_match.start()]);
            }
            StickerSanitizerPosition::After => {
                patched.push_str(&content[last_end..whole_match.end()]);
            }
        }
        patched.push_str("\n\n    invoke-static/range {");
        patched.push_str(register);
        patched.push_str(" .. ");
        patched.push_str(register);
        patched.push_str("}, ");
        patched.push_str(sanitize_call);
        patched.push_str("\n\n    move-result-object ");
        patched.push_str(register);
        patched.push('\n');
        if matches!(position, StickerSanitizerPosition::Before) {
            patched.push_str(whole_match.as_str());
        }
        last_end = whole_match.end();
        replacements += 1;
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    patched.push_str(&content[last_end..]);
    Ok((patched.into(), replacements))
}
const COMMENT_STICKER_EXPERIMENT_CLASS: &str =
    "Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;";
const COMMENT_STICKER_QUICK_SAVE_MARKER: &str = "fotok.comment_sticker_quick_save";
