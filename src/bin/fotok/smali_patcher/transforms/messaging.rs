use crate::smali_patcher::transforms::TransformResult;
use anyhow::bail;
use regex::Regex;

const RECALL_ROW_CLASS: &str =
    "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;";
const RECALL_BIND_MARKER: &str = "# FOTOK_DELETED_MESSAGES_BIND";
const MEDIA_INFO_CAPTURE_MARKER: &str = "# FOTOK_MESSAGE_MEDIA_INFO_CAPTURE";

pub(super) fn patch_dm_send_button_color(content: &str) -> TransformResult<'_> {
    const CLASS: &str =
        "Lcom/ss/android/ugc/aweme/im/chatroom/input/components/sendbtn/SendButtonAssemV2;";
    const BACKGROUND: &str = "    invoke-virtual {v4, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V";
    const HOOK: &str = "    invoke-static {v0}, Ldev/fotok/bridge/FoTokDynamicColors;->tintDmSendBackground(Landroid/graphics/drawable/Drawable;)V";
    if content
        .lines()
        .next()
        .and_then(|line| line.split_whitespace().last())
        != Some(CLASS)
        || content.contains(HOOK)
        || content.matches(BACKGROUND).count() != 1
    {
        return Ok((content.into(), 0));
    }

    Ok((
        content
            .replacen(BACKGROUND, &format!("{HOOK}\n\n{BACKGROUND}"), 1)
            .into(),
        1,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_message_json_capture(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains(IM_MESSAGE_DESCRIPTOR) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(r#"(?s)\.method\b.*?\.end method"#)?;
    let registers_pattern = Regex::new(r#"(?m)^(?P<indent>\s*)\.(?:registers|locals)\s+\d+\s*$"#)?;
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for method_match in method_pattern.find_iter(content) {
        let method = method_match.as_str();
        patched.push_str(&content[cursor..method_match.start()]);

        // Sorting revisits the same messages many times. Keep comparison free of archive work.
        let signature = method
            .lines()
            .next()
            .and_then(|header| header.split_whitespace().last());
        if signature == Some("compareTo(LX/0BVO;)I")
            || method.contains("FoTokMessageJson;->remember")
        {
            patched.push_str(method);
            cursor = method_match.end();
            continue;
        }

        let Some(message_register) = message_parameter_register(method) else {
            patched.push_str(method);
            cursor = method_match.end();
            continue;
        };

        if let Some(registers_match) = registers_pattern.captures(method) {
            let full_match = registers_match.get(0).expect("registers capture");
            let indent = registers_match
                .name("indent")
                .expect("registers indent capture")
                .as_str();

            patched.push_str(&method[..full_match.end()]);
            patched.push('\n');
            patched.push('\n');
            patched.push_str(indent);
            patched.push_str("invoke-static/range {p");
            patched.push_str(&message_register.to_string());
            patched.push_str(" .. p");
            patched.push_str(&message_register.to_string());
            patched
                .push_str("}, Ldev/fotok/bridge/FoTokMessageJson;->remember(Ljava/lang/Object;)V");
            patched.push_str(&method[full_match.end()..]);
            replacements += 1;
        } else {
            patched.push_str(method);
        }

        cursor = method_match.end();
    }

    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_message_media_info_capture(
    content: &str,
) -> TransformResult<'_> {
    if content.contains(MEDIA_INFO_CAPTURE_MARKER)
        || !content.contains("->media_info_list:")
        || !content.contains("LX/0BVO;->setAttachments(Ljava/util/List;)V")
    {
        return Ok((content.into(), 0));
    }
    // Both versions retain the raw media list in v2 through the conversion.
    // Capture it only at the setter immediately consuming that conversion result.
    let conversion = Regex::new(concat!(
        r"(?m)^[ ]*invoke-static \{v1, v0, v2\}, [^\n]+->LIZIZ\(Ljava/lang/String;Ljava/util/List;Ljava/util/List;\)Ljava/util/List;\s+",
        r"move-result-object v0\s+invoke-virtual \{(v[0-9]+), v0\}, LX/0BVO;->setAttachments\(Ljava/util/List;\)V"
    ))?;
    for captures in conversion.captures_iter(content) {
        let call = captures.get(0).expect("matched media conversion");
        let method = content[..call.start()]
            .rsplit(".method ")
            .next()
            .unwrap_or_default();
        if !method.lines().any(|line| {
            line.trim_start().starts_with("iget-object v2, ")
                && line.ends_with(
                    "Lcom/bytedance/im/core/proto/MessageBody;->media_info_list:Ljava/util/List;",
                )
        }) {
            continue;
        }
        let mut patched = content.to_owned();
        patched.insert_str(call.end(), &format!("\n\n    {MEDIA_INFO_CAPTURE_MARKER}\n    invoke-static {{{}, v2}}, Ldev/fotok/bridge/FoTokMessageJson;->captureMediaInfo(Ljava/lang/Object;Ljava/util/List;)V", &captures[1]));
        return Ok((patched.into(), 1));
    }
    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_fotok_deleted_message_recall_row(
    content: &str,
) -> TransformResult<'_> {
    let is_recall_row = content
        .lines()
        .any(|line| line.starts_with(".class ") && line.ends_with(RECALL_ROW_CLASS));
    if !is_recall_row || !content.contains(IM_MESSAGE_DESCRIPTOR) {
        return Ok((content.into(), 0));
    }
    if content.contains(RECALL_BIND_MARKER) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(r#"(?s)\.method\b.*?\.end method"#)?;
    let return_pattern = Regex::new(r#"(?m)^(?P<indent>\s*)return-void\s*$"#)?;
    // TikTok renames the recalled-text getter between releases, so reuse the
    // one the stock row methods already call.
    let getter_pattern = Regex::new(&format!(
        r#"invoke-virtual \{{p0\}}, {}->(?P<getter>[A-Za-z0-9_$]+\(\)L[^;\s]+;)"#,
        regex::escape(RECALL_ROW_CLASS)
    ))?;
    let mut patched = String::with_capacity(content.len() + 768);
    let mut cursor = 0;
    let mut target_methods = 0;
    let mut replacements = 0;

    for method_match in method_pattern.find_iter(content) {
        let method = method_match.as_str();
        patched.push_str(&content[cursor..method_match.start()]);
        let header = method.lines().next().unwrap_or_default();
        let is_target = if crate::class_profile::tiktok_version() == "48.4.2" {
            header.contains(" ru(LX/0BVO;Ljava/lang/String;)V")
                || header.contains(" su(LX/0BVO;ZZ)V")
        } else {
            header.contains(" ur(LX/0BVO;Ljava/lang/String;)V")
                || header.contains(" wr(LX/0BVO;ZZ)V")
        };
        if !is_target {
            patched.push_str(method);
            cursor = method_match.end();
            continue;
        }

        target_methods += 1;
        if !method.contains("Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V") {
            bail!("FoTok recalled-message target method has no TextView.setText call: {header}");
        }
        let Some(getter) = getter_pattern
            .captures(method)
            .and_then(|captures| captures.name("getter"))
            .map(|getter| getter.as_str().to_owned())
        else {
            bail!("FoTok recalled-message target method has no text view getter: {header}");
        };
        let method_replacements = return_pattern.find_iter(method).count();
        if method_replacements != 1 {
            bail!(
                "FoTok recalled-message target method has {method_replacements} return instructions: {header}"
            );
        }
        let rewritten = return_pattern.replace(method, |captures: &regex::Captures<'_>| {
            let indent = captures
                .name("indent")
                .expect("return indentation capture")
                .as_str();
            format!(
                "{indent}invoke-virtual {{p0}}, {RECALL_ROW_CLASS}->{getter}\n\n{indent}move-result-object v0\n\n{indent}{RECALL_BIND_MARKER}\n{indent}invoke-static {{v0, p1}}, Ldev/fotok/bridge/FoTokDeletedMessages;->bindRecall(Landroid/widget/TextView;Ljava/lang/Object;)V\n\n{indent}return-void"
            )
        });
        patched.push_str(&rewritten);
        replacements += method_replacements;
        cursor = method_match.end();
    }

    if target_methods != 2 || replacements != 2 {
        bail!(
            "unexpected FoTok recalled-message row shape: {target_methods} methods and {replacements} bind points"
        );
    }

    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn message_parameter_register(method: &str) -> Option<usize> {
    let header = method.lines().next()?;
    let params_start = header.find('(')? + 1;
    let params_end = header[params_start..].find(')')? + params_start;
    let params = &header[params_start..params_end];
    let mut slot = if header.contains(" static ") { 0 } else { 1 };
    let mut index = 0;

    while index < params.len() {
        let parameter_start = index;
        let parameter_type = params.as_bytes()[index] as char;

        match parameter_type {
            'L' => {
                let end = params[index..].find(';')? + index + 1;
                let parameter = &params[parameter_start..end];
                if parameter == IM_MESSAGE_DESCRIPTOR {
                    return Some(slot);
                }
                index = end;
                slot += 1;
            }
            '[' => {
                index += 1;
                while index < params.len() && params.as_bytes()[index] as char == '[' {
                    index += 1;
                }
                if index < params.len() && params.as_bytes()[index] as char == 'L' {
                    index = params[index..].find(';')? + index + 1;
                } else {
                    index += 1;
                }
                slot += 1;
            }
            'J' | 'D' => {
                index += 1;
                slot += 2;
            }
            _ => {
                index += 1;
                slot += 1;
            }
        }
    }

    None
}
const IM_MESSAGE_DESCRIPTOR: &str = "LX/0BVO;";
