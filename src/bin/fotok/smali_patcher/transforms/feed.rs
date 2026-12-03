use anyhow::Result;
use regex::{Captures, Regex};

pub(in crate::smali_patcher) fn patch_fotok_tako_feed_icon(
    content: &str,
) -> Result<(String, usize)> {
    if content.contains("FoTokFeedFilter;->shouldShowAiButton(Z)Z")
        || content.contains("fotok.ai_button")
    {
        return Ok((content.to_string(), 0));
    }
    if !content
        .contains(".method public final yr(Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;)Z")
    {
        return Ok((content.to_string(), 0));
    }
    if !content
        .contains(".class public final Lcom/ss/android/ugc/aweme/feed/assem/tikbot/TakoTrigger;")
        && !content.contains(
            ".class public final Lcom/ss/android/ugc/aweme/feed/assem/tikbot/TakoTriggerRoof;",
        )
    {
        return Ok((content.to_string(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?ms)\.method public final yr\(Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;\)Z\n.*?\.end method"#,
    )?;
    let Some(method_match) = method_pattern.find(content) else {
        return Ok((content.to_string(), 0));
    };
    let method = method_match.as_str();
    let return_pattern = Regex::new(r#"(?m)(?P<indent>\s*)return (?P<register>[vp]\d+)"#)?;
    let mut replacements = 0usize;
    let patched_method = return_pattern
        .replace_all(method, |captures: &Captures<'_>| {
            replacements += 1;
            let indent = captures.name("indent").expect("indent capture").as_str();
            let register = captures.name("register").expect("register capture").as_str();
            format!(
                "{indent}invoke-static {{{register}}}, Ldev/fotok/bridge/FoTokFeedFilter;->shouldShowAiButton(Z)Z\n\n{indent}move-result {register}\n\n{indent}return {register}"
            )
        })
        .to_string();

    if replacements == 0 {
        return Ok((content.to_string(), 0));
    }

    let mut patched = String::with_capacity(content.len() + patched_method.len() - method.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);

    Ok((patched, replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_feed_aweme_lists(
    content: &str,
) -> Result<(String, usize)> {
    if !content.contains(FEED_AWEME_DESCRIPTOR) && !contains_feed_aweme_list_field(content) {
        return Ok((content.to_string(), 0));
    }

    let (patched, field_replacements) = patch_aweme_list_field_accesses(content)?;
    let (patched, return_replacements) = patch_aweme_list_returns(&patched)?;

    Ok((patched, field_replacements + return_replacements))
}

pub(in crate::smali_patcher) fn patch_aweme_list_field_accesses(
    content: &str,
) -> Result<(String, usize)> {
    let method_pattern = Regex::new(r#"(?s)(?P<method>\.method[^\n]*\n.*?\.end method)"#)?;
    let field_pattern = Regex::new(
        r#"(?m)^(?P<indent>\s*)(?P<op>[is]get-object|[is]put-object)\s+(?P<register>[vp]\d+),(?:\s+[vp]\d+,)?\s+(?P<field_ref>\S+->\S+:Ljava/util/List;)\s*$"#,
    )?;
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for captures in method_pattern.captures_iter(content) {
        let method_match = captures.name("method").expect("method capture");
        let method = method_match.as_str();
        if !contains_feed_aweme_list_field(method) {
            continue;
        }

        let mut patched_method = String::with_capacity(method.len());
        let mut method_cursor = 0;
        let mut method_replacements = 0;

        for field_captures in field_pattern.captures_iter(method) {
            let full_match = field_captures.get(0).expect("field access capture");
            let indent = field_captures
                .name("indent")
                .expect("indent capture")
                .as_str();
            let op = field_captures.name("op").expect("op capture").as_str();
            let register = field_captures
                .name("register")
                .expect("register capture")
                .as_str();
            let field_ref = field_captures
                .name("field_ref")
                .expect("field reference capture")
                .as_str();
            if !is_feed_aweme_list_field(field_ref) {
                continue;
            }

            if op.ends_with("get-object") && feed_filter_follows(method, full_match.end(), register)
            {
                continue;
            }
            if op.ends_with("put-object")
                && feed_filter_precedes(method, full_match.start(), register)
            {
                continue;
            }

            patched_method.push_str(&method[method_cursor..full_match.start()]);
            if op.ends_with("put-object") {
                if !feed_filter_precedes(&patched_method, patched_method.len(), register) {
                    push_feed_filter_call(&mut patched_method, indent, register);
                    method_replacements += 1;
                }
                patched_method.push_str(full_match.as_str());
            } else {
                patched_method.push_str(full_match.as_str());
                patched_method.push('\n');
                push_feed_filter_call(&mut patched_method, indent, register);
                patched_method.pop();
                method_replacements += 1;
            }
            method_cursor = full_match.end();
        }

        if method_replacements == 0 {
            continue;
        }

        patched_method.push_str(&method[method_cursor..]);
        patched.push_str(&content[cursor..method_match.start()]);
        patched.push_str(&patched_method);
        cursor = method_match.end();
        replacements += method_replacements;
    }

    if replacements == 0 {
        return Ok((content.to_string(), 0));
    }

    patched.push_str(&content[cursor..]);
    Ok((patched, replacements))
}

pub(in crate::smali_patcher) fn patch_aweme_list_returns(content: &str) -> Result<(String, usize)> {
    let method_pattern = Regex::new(
        r#"(?s)(?P<method>\.method[^\n]*\)Ljava/util/List;\s+\.registers\s+\d+.*?\.end method)"#,
    )?;
    let return_pattern =
        Regex::new(r#"(?m)^(?P<indent>\s*)return-object\s+(?P<register>[vp]\d+)\s*$"#)?;
    let mut patched = String::with_capacity(content.len());
    let mut cursor = 0;
    let mut replacements = 0;

    for captures in method_pattern.captures_iter(content) {
        let method_match = captures.name("method").expect("method capture");
        let method = method_match.as_str();
        if !method.contains(FEED_AWEME_DESCRIPTOR) {
            continue;
        }

        let mut patched_method = String::with_capacity(method.len());
        let mut method_cursor = 0;
        let mut method_replacements = 0;

        for return_captures in return_pattern.captures_iter(method) {
            let full_match = return_captures.get(0).expect("return capture");
            let indent = return_captures
                .name("indent")
                .expect("indent capture")
                .as_str();
            let register = return_captures
                .name("register")
                .expect("register capture")
                .as_str();
            if feed_filter_precedes(method, full_match.start(), register) {
                continue;
            }

            patched_method.push_str(&method[method_cursor..full_match.start()]);
            push_feed_filter_call(&mut patched_method, indent, register);
            patched_method.push_str(full_match.as_str());
            method_cursor = full_match.end();
            method_replacements += 1;
        }

        if method_replacements == 0 {
            continue;
        }

        patched_method.push_str(&method[method_cursor..]);
        patched.push_str(&content[cursor..method_match.start()]);
        patched.push_str(&patched_method);
        cursor = method_match.end();
        replacements += method_replacements;
    }

    if replacements == 0 {
        return Ok((content.to_string(), 0));
    }

    patched.push_str(&content[cursor..]);
    Ok((patched, replacements))
}

pub(in crate::smali_patcher) fn push_feed_filter_call(
    output: &mut String,
    indent: &str,
    register: &str,
) {
    output.push_str(indent);
    output.push_str("invoke-static/range {");
    output.push_str(register);
    output.push_str(" .. ");
    output.push_str(register);
    output.push_str("}, ");
    output.push_str(FEED_FILTER_LIST_CALL);
    output.push('\n');
    output.push_str(indent);
    output.push_str("move-result-object ");
    output.push_str(register);
    output.push_str("\n\n");
}

pub(in crate::smali_patcher) fn contains_feed_aweme_list_field(content: &str) -> bool {
    FEED_AWEME_LIST_FIELDS
        .iter()
        .any(|field| content.contains(field))
}

pub(in crate::smali_patcher) fn is_feed_aweme_list_field(field_ref: &str) -> bool {
    FEED_AWEME_LIST_FIELDS.contains(&field_ref)
}

pub(in crate::smali_patcher) fn feed_filter_precedes(
    method: &str,
    offset: usize,
    register: &str,
) -> bool {
    let mut lines = method[..offset]
        .lines()
        .rev()
        .map(str::trim)
        .filter(|line| !line.is_empty());
    let Some(move_result) = lines.next() else {
        return false;
    };
    let Some(invoke) = lines.next() else {
        return false;
    };

    move_result == format!("move-result-object {register}")
        && is_feed_filter_invoke(invoke, register)
}

pub(in crate::smali_patcher) fn feed_filter_follows(
    method: &str,
    offset: usize,
    register: &str,
) -> bool {
    let mut lines = method[offset..]
        .lines()
        .map(str::trim)
        .filter(|line| !line.is_empty());
    let Some(invoke) = lines.next() else {
        return false;
    };
    let Some(move_result) = lines.next() else {
        return false;
    };

    is_feed_filter_invoke(invoke, register)
        && move_result == format!("move-result-object {register}")
}

pub(in crate::smali_patcher) fn is_feed_filter_invoke(line: &str, register: &str) -> bool {
    line == format!("invoke-static {{{register}}}, {FEED_FILTER_LIST_CALL}")
        || line
            == format!("invoke-static/range {{{register} .. {register}}}, {FEED_FILTER_LIST_CALL}")
}
const FEED_AWEME_DESCRIPTOR: &str = "Lcom/ss/android/ugc/aweme/feed/model/Aweme;";
const FEED_AWEME_LIST_FIELDS: &[&str] = &[
    "Lcom/ss/android/ugc/aweme/feed/LiveAwemeList;->items:Ljava/util/List;",
    "Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;",
    "Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->preloadAds:Ljava/util/List;",
];
pub(in crate::smali_patcher) const FEED_FILTER_LIST_CALL: &str =
    "Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;";
