use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, ensure};
use regex::Regex;

const RESOURCE_HELPER: &str = "Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;";
const MARKER: &str = "# FOTOK_ALL_BUBBLES";

pub(in crate::smali_patcher) fn patch_fotok_all_bubbles(content: &str) -> TransformResult<'_> {
    if content.contains(MARKER) {
        return Ok((content.into(), 0));
    }
    let owner = content
        .lines()
        .find(|line| line.starts_with(".class "))
        .and_then(|line| line.split_whitespace().last())
        .unwrap_or_default();
    if owner == RESOURCE_HELPER {
        return patch_catalog(content);
    }
    // The Whee visibility filter is obfuscated differently in each supported build.
    if !content.contains("->isLockedWheeBubble:Z")
        || !content.contains("->getLoadedBubbleStyle(Ljava/lang/String;)")
    {
        return Ok((content.into(), 0));
    }
    let methods = Regex::new(
        r"(?ms)^\.method [^\n]*\bstatic [^\n]*\(Ljava/util/List;\)Ljava/util/List;\n.*?^\.end method",
    )?;
    let targets: Vec<_> = methods
        .find_iter(content)
        .filter(|method| method.as_str().contains("->isLockedWheeBubble:Z"))
        .collect();
    if targets.is_empty() {
        return Ok((content.into(), 0));
    }
    ensure!(
        targets.len() == 1,
        "ambiguous bubble visibility filter in {owner}"
    );
    let target = targets[0];
    let rewritten = insert_guard(
        target.as_str(),
        &format!(
            "    {MARKER}\n    invoke-static {{}}, Ldev/fotok/bridge/FoTokBubbles;->isEnabled()Z\n    move-result v0\n    if-eqz v0, :fotok_bubbles_original\n    return-object p0\n    :fotok_bubbles_original\n"
        ),
        1,
    )?;
    let mut patched = content.to_owned();
    patched.replace_range(target.range(), &rewritten);
    let lock_method = Regex::new(
        r"(?ms)^\.method [^\n]*\bstatic [^\n]*\(Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;\)Z\n.*?^\.end method",
    )?;
    let target = lock_method
        .find(&patched)
        .ok_or_else(|| anyhow::anyhow!("missing Whee bubble selection guard in {owner}"))?;
    let rewritten = insert_guard(
        target.as_str(),
        &format!(
            "    {MARKER}\n    invoke-static {{}}, Ldev/fotok/bridge/FoTokBubbles;->isEnabled()Z\n    move-result v0\n    if-eqz v0, :fotok_bubbles_original\n    const/4 v0, 0x0\n    return v0\n    :fotok_bubbles_original\n"
        ),
        1,
    )?;
    patched.replace_range(target.range(), &rewritten);
    Ok((patched.into(), 2))
}

fn patch_catalog(content: &str) -> TransformResult<'_> {
    let category_getter =
        Regex::new(r"(?m)^\.method public getCategoryFromId\(Ljava/lang/String;\)(L[^;\s]+;)$")?;
    let captures = category_getter
        .captures(content)
        .ok_or_else(|| anyhow::anyhow!("missing bubble category getter"))?;
    let category = &captures[1];
    let mut patched = content.to_owned();
    for (signature, guard) in [
        (
            "getCategories()Ljava/util/List;".to_owned(),
            format!(
                "    {MARKER}\n    invoke-direct {{p0}}, {RESOURCE_HELPER}->fotokAllBubbleCategory(){category}\n    move-result-object v0\n    if-eqz v0, :fotok_bubbles_original\n    invoke-static {{v0}}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;\n    move-result-object v0\n    return-object v0\n    :fotok_bubbles_original\n"
            ),
        ),
        (
            format!("getCategoryFromId(Ljava/lang/String;){category}"),
            format!(
                "    {MARKER}\n    const-string v0, \"settable\"\n    invoke-virtual {{v0, p1}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n    move-result v0\n    if-eqz v0, :fotok_bubbles_original\n    invoke-direct {{p0}}, {RESOURCE_HELPER}->fotokAllBubbleCategory(){category}\n    move-result-object v0\n    if-eqz v0, :fotok_bubbles_original\n    return-object v0\n    :fotok_bubbles_original\n"
            ),
        ),
        (
            "isBubbleStyleSettable(Ljava/lang/String;)Z".to_owned(),
            format!(
                "    {MARKER}\n    invoke-static {{}}, Ldev/fotok/bridge/FoTokBubbles;->isEnabled()Z\n    move-result v0\n    if-eqz v0, :fotok_bubbles_original\n    invoke-virtual {{p0, p1}}, {RESOURCE_HELPER}->getLoadedBubbleStyle(Ljava/lang/String;)Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;\n    move-result-object v0\n    if-eqz v0, :fotok_bubbles_original\n    const/4 v0, 0x1\n    return v0\n    :fotok_bubbles_original\n"
            ),
        ),
    ] {
        let method = Regex::new(&format!(
            r"(?ms)^\.method public {}\n.*?^\.end method",
            regex::escape(&signature)
        ))?;
        let target = method
            .find(&patched)
            .ok_or_else(|| anyhow::anyhow!("missing bubble catalog method {signature}"))?;
        let rewritten = insert_guard(target.as_str(), &guard, 1)?;
        patched.replace_range(target.range(), &rewritten);
    }

    // Build the picker from loaded styles, before category dates and Whee gates
    // discard entries. Keep the original catalogue intact for the disabled state.
    patched.push_str(&format!(
        r#"
.method private fotokAllBubbleCategory(){category}
    .locals 6

    invoke-static {{}}, Ldev/fotok/bridge/FoTokBubbles;->isEnabled()Z
    move-result v0
    if-eqz v0, :original
    invoke-virtual {{p0}}, {RESOURCE_HELPER}->getBubbleStyles()Ljava/util/concurrent/ConcurrentHashMap;
    move-result-object v0
    invoke-static {{v0}}, Ldev/fotok/bridge/FoTokBubbles;->resourceIds(Ljava/util/Map;)Ljava/util/List;
    move-result-object v3
    invoke-interface {{v3}}, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :original

    new-instance v0, {category}
    const-string v1, "settable"
    invoke-static {{}}, Ldev/fotok/bridge/FoTokBubbles;->title()Ljava/lang/String;
    move-result-object v2
    const/4 v4, 0x0
    const/4 v5, 0x0
    invoke-direct/range {{v0 .. v5}}, {category}-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/ss/android/ugc/aweme/models/CategoryExtra;)V
    return-object v0

    :original
    const/4 v0, 0x0
    return-object v0
.end method
"#
    ));
    Ok((patched.into(), 4))
}

fn insert_guard(method: &str, guard: &str, minimum_locals: usize) -> Result<String> {
    let registers = Regex::new(r"(?m)^    \.(registers|locals) (\d+)\n")?;
    let captures = registers
        .captures(method)
        .ok_or_else(|| anyhow::anyhow!("missing bubble method register count"))?;
    let count: usize = captures[2].parse()?;
    let header = method.lines().next().unwrap_or_default();
    let parameters =
        usize::from(!header.contains(" static ")) + usize::from(!header.contains("()"));
    let locals = if &captures[1] == "registers" {
        count.saturating_sub(parameters)
    } else {
        count
    };
    ensure!(
        locals >= minimum_locals,
        "bubble hook needs a free local register"
    );
    let insertion = captures.get(0).expect("register match").end();
    let mut patched = method.to_owned();
    patched.insert_str(insertion, &format!("\n{guard}\n"));
    Ok(patched)
}
