use crate::smali_patcher::transforms::TransformResult;
use regex::Regex;

pub(in crate::smali_patcher) fn patch_fotok_settings_list(content: &str) -> TransformResult<'_> {
    if content.contains("Ldev/fotok/bridge/FoTokSettingsHook;->appendIfSupported") {
        return Ok((content.into(), 0));
    }
    if content.contains(
        ".class public abstract Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;",
    ) && content.contains("p53(Landroidx/fragment/app/Fragment;)Ljava/util/List;")
    {
        // Current RVMP settings builds the support list through the compose OpenDebug cell path.
        // Adding the legacy cell here creates a duplicate FoTok row in TikTok settings.
        return Ok((content.into(), 0));
    }
    let has_legacy_cell_marker = content.contains("LX/1Mn9;")
        && content.contains("Ljava/util/List;->add(Ljava/lang/Object;)Z");
    let has_rvmp_support = content.contains("SupportGroupVM") || content.contains("LX/0pbL");
    if !(has_legacy_cell_marker || has_rvmp_support && content.contains("Ljava/util/List;")) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method\s+(?P<flags>[^\n]*)\(\)Ljava/util/List;\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let return_pattern = Regex::new(r#"(?m)(?P<indent>\s*)return-object\s+(?P<list>[vp]\d+)"#)?;
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for captures in method_pattern.captures_iter(content) {
        let method_match = captures.name("method").expect("method capture");
        let flags = captures.name("flags").expect("flags capture").as_str();
        let method = method_match.as_str();

        if flags.contains(" static")
            || (!method.contains("LX/1Mn9;") && !has_rvmp_support)
            || !method.contains("Ljava/util/List;->add(Ljava/lang/Object;)Z")
        {
            continue;
        }

        let Some(return_captures) = return_pattern.captures(method) else {
            continue;
        };
        let return_match = return_captures.get(0).expect("return capture");
        let indent = return_captures
            .name("indent")
            .expect("indent capture")
            .as_str();
        let list_register = return_captures.name("list").expect("list capture").as_str();

        patched.push_str(&content[cursor..method_match.start() + return_match.start()]);
        patched.push_str(indent);
        patched.push_str("invoke-static {p0, ");
        patched.push_str(list_register);
        patched.push_str("}, Ldev/fotok/bridge/FoTokSettingsHook;->appendIfSupported(Ljava/lang/Object;Ljava/util/List;)V\n");
        patched.push_str(return_match.as_str());

        cursor = method_match.start() + return_match.end();
        replacements += 1;
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_group_chat_visibility(
    content: &str,
) -> TransformResult<'_> {
    if content.contains("FoTokGroups;->isEnabled()Z") {
        return Ok((content.into(), 0));
    }

    if content.contains(".class public final LX/0CCO;")
        && content.contains("LIZ:LX/03DT;")
        && content.contains(".method public static LIZ()Z")
    {
        return patch_fotok_group_chat_gate_method(
            content,
            ".method public static LIZ()Z",
            r"(?m)^\s*\.registers\s+\d+\n",
        );
    }

    if content.contains(".class public final LX/0CCO;")
        && content.contains("LX/0CCO;->LIZIZ()Ljava/lang/Boolean;")
        && content.contains(".method public static final LIZ()Z")
    {
        return patch_fotok_group_chat_gate_method(
            content,
            ".method public static final LIZ()Z",
            r"(?m)^\s*\.registers\s+\d+\n",
        );
    }

    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_fotok_group_chat_gate_method<'a>(
    content: &'a str,
    method_signature: &str,
    registers_pattern: &str,
) -> TransformResult<'a> {
    let method_start = content
        .find(method_signature)
        .ok_or_else(|| anyhow::anyhow!("group chat gate method not found"))?;
    let method_end = content[method_start..]
        .find(".end method")
        .map(|index| method_start + index + ".end method".len())
        .ok_or_else(|| anyhow::anyhow!("group chat gate method end not found"))?;
    let method = &content[method_start..method_end];

    let registers_match = Regex::new(registers_pattern)?;
    let Some(registers_match) = registers_match.find(method) else {
        return Ok((content.into(), 0));
    };

    let insertion = concat!(
        "    invoke-static {}, Ldev/fotok/bridge/FoTokGroups;->isEnabled()Z\n",
        "    move-result v0\n\n",
        "    if-eqz v0, :cond_fotok_group_chat_visible\n\n",
        "    const/4 v0, 0x1\n",
        "    return v0\n\n",
        ":cond_fotok_group_chat_visible\n"
    );

    let insertion_idx = method_start + registers_match.end();
    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..insertion_idx]);
    patched.push_str(insertion);
    patched.push_str(&content[insertion_idx..]);

    Ok((patched.into(), 1))
}
