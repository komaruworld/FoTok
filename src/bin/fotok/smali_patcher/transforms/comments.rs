use crate::smali_patcher::transforms::TransformResult;
use regex::Regex;

pub(in crate::smali_patcher) fn patch_fotok_count_getters(content: &str) -> TransformResult<'_> {
    const STATISTICS_CLASS: &str = "Lcom/ss/android/ugc/aweme/feed/model/AwemeStatistics;";
    const COMMENT_CLASS: &str = "Lcom/ss/android/ugc/aweme/comment/model/Comment;";

    if declares_smali_class(content, STATISTICS_CLASS) {
        let mut patched = content.to_string();
        let mut replacements = 0;
        for (getter_names, override_method) in [
            ("getPlayCount", "views"),
            ("getDiggCount", "likes"),
            ("getCommentCount", "comments"),
            ("getCollectCount", "saves"),
            (r"get(?:Forward|Repost|Share)Count", "reposts"),
        ] {
            let (next, group_replacements) =
                patch_count_getter_group(&patched, getter_names, "J", true, override_method)?;
            if group_replacements > 0 {
                patched = next.into_owned();
            }
            replacements += group_replacements;
        }
        return Ok((patched.into(), replacements));
    }
    if !declares_smali_class(content, COMMENT_CLASS) {
        return Ok((content.into(), 0));
    }

    let likes = patch_count_getter_group(content, "getDiggCount", "I", false, "likes")?;
    let replies = super::chain_patch(likes, |text| {
        patch_count_getter_group(text, "getReplyCount", "I", false, "replies")
    })?;
    super::chain_patch(replies, |text| {
        patch_count_getter_group(text, "getReplyCommentTotal", "J", true, "replies")
    })
}

pub(in crate::smali_patcher) fn patch_fotok_zero_count_labels(
    content: &str,
) -> TransformResult<'_> {
    const DIGG_CLASS: &str = "Lcom/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;";
    const FAVORITE_CLASS: &str = "Lcom/ss/android/ugc/aweme/feed/favorite/VideoFavoriteVM;";
    const ZERO_COUNT_MARKER: &str = "# FOTOK_ZERO_COUNT_PREFERENCE";

    let preference_key = if declares_smali_class(content, DIGG_CLASS) {
        "fotok.hide_count.likes"
    } else if declares_smali_class(content, FAVORITE_CLASS) {
        "fotok.hide_count.saves"
    } else {
        return Ok((content.into(), 0));
    };

    let method_pattern = Regex::new(
        r"(?ms)^\.method public final getZeroNumReplaceString\(\)Ljava/lang/String;\s*\n.*?^\.end method",
    )?;
    let methods = method_pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 1 {
        anyhow::bail!(
            "expected exactly one getZeroNumReplaceString method, found {}",
            methods.len()
        );
    }

    let method = methods[0];
    let method_text = method.as_str();
    if method_text.contains(ZERO_COUNT_MARKER) {
        let is_complete = method_text.matches(ZERO_COUNT_MARKER).count() == 1
            && method_text.matches(preference_key).count() == 1
            && method_text.contains("Landroid/content/SharedPreferences;->getBoolean")
            && method_text.contains("const-string v0, \"\"")
            && method_text.contains("const-string v0, \"0\"");
        if is_complete {
            return Ok((content.into(), 0));
        }
        anyhow::bail!("zero-count preference hook is incomplete");
    }

    // Keep this hook self-contained. Calling the bridge from these hot feed view models caused
    // TikTok to enter safe mode in an earlier implementation.
    let replacement = format!(
        concat!(
            ".method public final getZeroNumReplaceString()Ljava/lang/String;\n",
            "    .registers 5\n\n",
            "    # FOTOK_ZERO_COUNT_PREFERENCE\n",
            "    invoke-static {{}}, LX/02pM;->LIZ()Landroid/content/Context;\n\n",
            "    move-result-object v0\n\n",
            "    const-string v1, \"fotok\"\n\n",
            "    const/4 v2, 0x0\n\n",
            "    invoke-virtual {{v0, v1, v2}}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;\n\n",
            "    move-result-object v0\n\n",
            "    const-string v1, \"fotok.enabled\"\n\n",
            "    const/4 v2, 0x1\n\n",
            "    invoke-interface {{v0, v1, v2}}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z\n\n",
            "    move-result v3\n\n",
            "    if-eqz v3, :visible\n\n",
            "    const-string v1, \"{}\"\n\n",
            "    const/4 v2, 0x0\n\n",
            "    invoke-interface {{v0, v1, v2}}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z\n\n",
            "    move-result v3\n\n",
            "    if-eqz v3, :visible\n\n",
            "    const-string v0, \"\"\n\n",
            "    return-object v0\n\n",
            "    :visible\n",
            "    const-string v0, \"0\"\n\n",
            "    return-object v0\n",
            ".end method"
        ),
        preference_key
    );
    let mut patched = content.to_string();
    patched.replace_range(method.range(), &replacement);
    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn declares_smali_class(content: &str, descriptor: &str) -> bool {
    content
        .lines()
        .any(|line| line.starts_with(".class ") && line.ends_with(descriptor))
}

pub(in crate::smali_patcher) fn patch_count_getter_group<'a>(
    content: &'a str,
    getter_names: &str,
    return_type: &str,
    wide: bool,
    override_method: &str,
) -> TransformResult<'a> {
    let method_pattern = Regex::new(&format!(
        r"(?ms)(?P<method>^\.method[^\n]*\b(?:{})\(\){}\s*\n.*?^\.end method)",
        getter_names,
        regex::escape(return_type)
    ))?;
    let return_instruction = if wide { "return-wide" } else { "return" };
    let return_pattern = Regex::new(&format!(
        r"(?m)^(?P<indent>\s*){}\s+(?P<register>v\d+)\s*$",
        return_instruction
    ))?;
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for captures in method_pattern.captures_iter(content) {
        let method_match = captures
            .name("method")
            .expect("count getter method capture");
        let method = method_match.as_str();
        patched.push_str(&content[cursor..method_match.start()]);

        if method.contains("Ldev/fotok/bridge/FoTokCountOverride;->") {
            patched.push_str(method);
            cursor = method_match.end();
            continue;
        }

        let Some(return_captures) = return_pattern.captures(method) else {
            patched.push_str(method);
            cursor = method_match.end();
            continue;
        };
        let return_match = return_captures.get(0).expect("count getter return capture");
        let indent = return_captures
            .name("indent")
            .expect("count getter return indent")
            .as_str();
        let register = return_captures
            .name("register")
            .expect("count getter return register")
            .as_str();
        let injection = if wide {
            let Some(register_index) = register
                .strip_prefix('v')
                .and_then(|value| value.parse::<usize>().ok())
            else {
                patched.push_str(method);
                cursor = method_match.end();
                continue;
            };
            let pair_register = format!("v{}", register_index + 1);
            format!(
                "{indent}invoke-static {{{register}, {pair_register}}}, Ldev/fotok/bridge/FoTokCountOverride;->{override_method}(J)J\n\n\
                 {indent}move-result-wide {register}\n\n\
                 {indent}return-wide {register}"
            )
        } else {
            format!(
                "{indent}invoke-static {{{register}}}, Ldev/fotok/bridge/FoTokCountOverride;->{override_method}(I)I\n\n\
                 {indent}move-result {register}\n\n\
                 {indent}return {register}"
            )
        };

        patched.push_str(&method[..return_match.start()]);
        patched.push_str(&injection);
        patched.push_str(&method[return_match.end()..]);
        cursor = method_match.end();
        replacements += 1;
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_comment_item_lists(
    content: &str,
) -> TransformResult<'_> {
    const CLASS_DESCRIPTOR: &str = "Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;";
    const ITEMS_FIELD: &str =
        "Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;->items:Ljava/util/List;";
    const FILTER_CALL: &str =
        "Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;)Ljava/util/List;";

    if !content.contains(ITEMS_FIELD) {
        return Ok((content.into(), 0));
    }

    let (patched, read_replacements) =
        patch_comment_item_list_field_reads(content, ITEMS_FIELD, FILTER_CALL)?;
    let class_pattern = Regex::new(&format!(
        r#"(?m)^\.class\s+.*{}"#,
        regex::escape(CLASS_DESCRIPTOR)
    ))?;
    if !class_pattern.is_match(&patched) {
        return Ok((patched, read_replacements));
    }

    let setter_pattern = Regex::new(
        r#"(?s)(?P<method>\.method[^\n]*\ssetItems\(Ljava/util/List;\)V\s+.*?\.end method)"#,
    )?;
    let setter_write_pattern = Regex::new(&format!(
        r#"(?m)^(?P<indent>\s*)iput-object\s+(?P<register>[vp]\d+),\s+p0,\s+{}\s*$"#,
        regex::escape(ITEMS_FIELD)
    ))?;

    super::chain_patch((patched, read_replacements), |text| {
        patch_comment_item_list_methods(text, &setter_pattern, FILTER_CALL, |method| {
            setter_write_pattern.captures(method).map(|captures| {
                let matched = captures.get(0).expect("setter write capture");
                let indent = captures.name("indent").expect("indent capture").as_str();
                let register = captures
                    .name("register")
                    .expect("register capture")
                    .as_str();
                let injection = format!(
                    "{indent}invoke-static {{{register}}}, {FILTER_CALL}\n\
                     {indent}move-result-object {register}\n\n"
                );
                (matched.start(), injection)
            })
        })
    })
}

pub(in crate::smali_patcher) fn patch_fotok_comment_timestamps(
    content: &str,
) -> TransformResult<'_> {
    const HOST: &str = "Lcom/ss/android/ugc/aweme/commentv2/commentlist/powercell/BaseCommentCell;";
    const BRIDGE: &str = "Ldev/fotok/bridge/FoTokCommentTime;->format";
    if !declares_smali_class(content, HOST) {
        return Ok((content.into(), 0));
    }

    // Keep the stock register list. The Comment register can hold a boolean by this point.
    let mut patched = content.to_owned();
    let mut replacements = 0;
    for (stock, descriptor, expected) in [
        (
            "LX/0JDo;->LJFF",
            "(J)Ljava/lang/String;",
            if crate::class_profile::tiktok_version() == "48.0.4" {
                2
            } else {
                1
            },
        ),
        (
            "LX/07Ql;->LIZJ",
            "(JLandroid/content/Context;)Ljava/lang/String;",
            1,
        ),
    ] {
        let target = format!("{BRIDGE}{descriptor}");
        let call = |method: &str| {
            Regex::new(&format!(
                r"(?m)^(\s*invoke-static(?:/range)?\s+\{{[^}}]*\}},\s*){}([ \t]*(?:#[^\n]*)?)$",
                regex::escape(method)
            ))
        };
        let stock = if crate::class_profile::tiktok_version() == "48.4.2" {
            let (owner, method) = stock.split_once("->").expect("timestamp method");
            format!(
                "{}->{method}",
                crate::class_profile::classes().resolve(owner)
            )
        } else {
            stock.to_string()
        };
        let original = call(&format!("{stock}{descriptor}"))?;
        let count = original.find_iter(&patched).count();
        let installed = call(&target)?.find_iter(&patched).count();
        anyhow::ensure!(
            count + installed == expected,
            "expected {expected} comment timestamp calls to {stock}{descriptor}, found {}",
            count + installed
        );
        if count > 0 {
            patched = original
                .replace_all(&patched, format!("${{1}}{target}${{2}}"))
                .into_owned();
            replacements += count;
        }
    }
    anyhow::ensure!(!patched.contains("Ldev/fotok/bridge/FoTokCommentTime;->format(Ljava/lang/String;Lcom/ss/android/ugc/aweme/comment/model/Comment;)"), "obsolete comment timestamp hook in input");
    super::chain_patch(
        (patched.into(), replacements),
        patch_comment_timestamp_layout,
    )
}

pub(in crate::smali_patcher) fn patch_comment_timestamp_layout(
    content: &str,
) -> TransformResult<'_> {
    const SET_LAYOUT_TEXT: &str = "Ldev/fotok/bridge/FoTokCommentTimeLayout;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V";
    let methods =
        Regex::new(r"(?ms)^\.method public (?:(?:U8|d9)|final u9)\(IZ\)V[^\n]*\n.*?^\.end method")?;
    let Some(method) = methods.find_iter(content).find(|method| {
        method
            .as_str()
            .contains("Ldev/fotok/bridge/FoTokCommentTime;->format")
    }) else {
        return Ok((content.into(), 0));
    };
    let set_text = Regex::new(
        r"(?m)^(\s*)invoke-(?:static|virtual) \{(v[78]), v0\}, (?:Ldev/fotok/bridge/FoTokVersionText;->setText\(Landroid/widget/TextView;Ljava/lang/CharSequence;\)|Landroid/widget/TextView;->setText\(Ljava/lang/CharSequence;\))V$",
    )?;
    let original = set_text.find_iter(method.as_str()).count();
    let installed = method.as_str().matches(SET_LAYOUT_TEXT).count();
    let expected = if method.as_str().starts_with(".method public final u9(") {
        1
    } else {
        2
    };
    anyhow::ensure!(
        original + installed == expected,
        "expected {expected} comment date views, found {}",
        original + installed
    );
    if original == 0 {
        return Ok((content.into(), 0));
    }
    let replacement = set_text.replace_all(
        method.as_str(),
        format!("${{1}}invoke-static {{${{2}}, v0}}, {SET_LAYOUT_TEXT}"),
    );
    let mut patched = content.to_owned();
    patched.replace_range(method.range(), &replacement);
    Ok((patched.into(), original))
}

pub(in crate::smali_patcher) fn patch_comment_item_list_field_reads<'a>(
    content: &'a str,
    items_field: &str,
    filter_call: &str,
) -> TransformResult<'a> {
    let read_pattern = Regex::new(&format!(
        r#"^(?P<indent>\s*)iget-object\s+(?P<register>[vp]\d+),\s+[vp]\d+,\s+{}\s*$"#,
        regex::escape(items_field)
    ))?;
    let lines: Vec<&str> = content.lines().collect();
    let mut patched = Vec::with_capacity(lines.len());
    let mut replacements = 0;

    for (index, line) in lines.iter().enumerate() {
        patched.push((*line).to_string());

        let Some(captures) = read_pattern.captures(line) else {
            continue;
        };
        let register = captures
            .name("register")
            .expect("register capture")
            .as_str();
        if comment_filter_follows(&lines, index, register) {
            continue;
        }

        let indent = captures.name("indent").expect("indent capture").as_str();
        patched.push(format!(
            "{indent}invoke-static {{{register}}}, {filter_call}"
        ));
        patched.push(format!("{indent}move-result-object {register}"));
        replacements += 1;
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    let mut result = patched.join("\n");
    if content.ends_with('\n') {
        result.push('\n');
    }
    Ok((result.into(), replacements))
}

pub(in crate::smali_patcher) fn comment_filter_follows(
    lines: &[&str],
    index: usize,
    register: &str,
) -> bool {
    let Some(next_line) = lines.get(index + 1) else {
        return false;
    };
    let Some(result_line) = lines.get(index + 2) else {
        return false;
    };

    next_line.contains("Ldev/fotok/bridge/FoTokCommentFilter;->filterList")
        && next_line.contains(&format!("{{{register}}}"))
        && result_line.trim() == format!("move-result-object {register}")
}

pub(in crate::smali_patcher) fn patch_comment_item_list_methods<'a, F>(
    content: &'a str,
    method_pattern: &Regex,
    filter_call: &str,
    find_injection: F,
) -> TransformResult<'a>
where
    F: Fn(&str) -> Option<(usize, String)>,
{
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for captures in method_pattern.captures_iter(content) {
        let method_match = captures.name("method").expect("method capture");
        let method = method_match.as_str();

        if method.contains(filter_call) {
            continue;
        }

        let Some((injection_offset, injection)) = find_injection(method) else {
            continue;
        };

        let absolute_offset = method_match.start() + injection_offset;
        patched.push_str(&content[cursor..absolute_offset]);
        patched.push_str(&injection);
        cursor = absolute_offset;
        replacements += 1;
    }

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    patched.push_str(&content[cursor..]);
    Ok((patched.into(), replacements))
}
