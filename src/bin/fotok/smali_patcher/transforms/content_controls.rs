use crate::smali_patcher::transforms::TransformResult;
use anyhow::{Result, bail};
use regex::Regex;

const POPULAR_SEARCH_BRIDGE_CALL: &str =
    "Ldev/fotok/bridge/FoTokContentControls;->hidePopularQueries()Z";
const POPULAR_SEARCH_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/search/middle/DynamicSingleIntermediateFragmentNew;"
);
const POPULAR_SEARCH_MARKER: &str = "# FOTOK_HIDE_POPULAR_SEARCH_QUERIES";
const POPULAR_SEARCH_DATA_TYPE: &str =
    "Lcom/ss/android/ugc/aweme/discover/model/suggest/RecomDataWrapper;";
const COMMENT_STICKER_TRIGGER_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/comment/keyboard/keyboardv2/refactor/",
    "TypingStickerRecommendTrigger;"
);
const DM_STICKER_PANEL_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/base/assems/input/",
    "typingrecommendation/TypingRecommendationPanelAssem;"
);
const DM_STICKER_BANNER_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/base/assems/input/",
    "typingrecommendation/TypingRecommendationBannerReusedUISlotAssem;"
);
const DM_STICKER_RENDERER_ANCHOR: &str = "typingRecommendStickerAnalytics";
const STICKER_SUGGESTION_BRIDGE_CALL: &str =
    "Ldev/fotok/bridge/FoTokContentControls;->hideStickerSuggestions()Z";
const STICKER_SUGGESTION_MARKER: &str = "# FOTOK_HIDE_STICKER_SUGGESTIONS";

pub(in crate::smali_patcher) fn patch_fotok_popular_search_queries(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains(POPULAR_SEARCH_CLASS) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(&format!(
        r"(?ms)^\.method public final [^\s(]+\({}\)V\r?\n.*?^\.end method$",
        regex::escape(POPULAR_SEARCH_DATA_TYPE)
    ))?;
    let methods = method_pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 1 {
        bail!(
            "popular-search target must contain exactly one recommendation renderer, found {}",
            methods.len()
        );
    }

    let method_match = methods[0];
    let method = method_match.as_str();
    if !method.contains("guessSearchDataProcess") || !method.contains("search_update_recom") {
        bail!("popular-search renderer is missing its semantic anchors");
    }

    let bridge_call_count = content.matches(POPULAR_SEARCH_BRIDGE_CALL).count();
    let marker_count = content.matches(POPULAR_SEARCH_MARKER).count();
    if bridge_call_count == 1 && marker_count == 1 {
        return Ok((content.into(), 0));
    }
    if bridge_call_count != 0 || marker_count != 0 {
        bail!("popular-search renderer contains a partial or misplaced FoTok guard");
    }

    let registers_pattern = Regex::new(r"(?m)^    \.registers (?P<count>\d+)\r?$")?;
    let registers = registers_pattern
        .captures(method)
        .ok_or_else(|| anyhow::anyhow!("popular-search renderer has no register directive"))?;
    let register_count = registers["count"].parse::<usize>()?;
    if register_count < 3 {
        bail!("popular-search renderer has no local scratch register");
    }
    let registers_line = registers.get(0).expect("register directive capture");
    let insertion_offset = registers_line.end();
    const GUARD: &str = concat!(
        "\n\n    # FOTOK_HIDE_POPULAR_SEARCH_QUERIES\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->hidePopularQueries()Z\n\n",
        "    move-result v0\n\n",
        "    if-eqz v0, :fotok_popular_search_queries_continue\n\n",
        "    return-void\n\n",
        "    :fotok_popular_search_queries_continue"
    );
    let mut patched_method = String::with_capacity(method.len() + GUARD.len());
    patched_method.push_str(&method[..insertion_offset]);
    patched_method.push_str(GUARD);
    patched_method.push_str(&method[insertion_offset..]);

    let mut patched = String::with_capacity(content.len() + GUARD.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);
    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_fotok_sticker_suggestions(
    content: &str,
) -> TransformResult<'_> {
    if content.contains(COMMENT_STICKER_TRIGGER_CLASS) {
        return patch_comment_sticker_trigger(content);
    }
    if content.contains(DM_STICKER_PANEL_CLASS) {
        return patch_dm_sticker_panel(content);
    }
    if content.contains(DM_STICKER_BANNER_CLASS) {
        return patch_dm_sticker_banner(content);
    }
    if content.contains(DM_STICKER_RENDERER_ANCHOR)
        && content.contains(".super Landroid/widget/LinearLayout;")
    {
        return patch_dm_sticker_renderer(content);
    }
    Ok((content.into(), 0))
}

fn patch_comment_sticker_trigger(content: &str) -> TransformResult<'_> {
    if !content.contains(
        "Lcom/ss/android/ugc/aweme/comment/keyboard/keyboardv2/refactor/TypingStickerRecommendAssem;",
    ) {
        bail!("comment sticker trigger is missing its recommendation component");
    }

    let method_pattern = Regex::new(concat!(
        r"(?ms)^\.method public final [^\s(]+\(",
        r"Lcom/ss/android/ugc/aweme/comment/model/CommentContextSource;",
        r"L[^;\r\n]+;\)Z\r?\n.*?^\.end method$"
    ))?;
    let methods = method_pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 1 {
        bail!(
            "comment sticker trigger must contain exactly one visibility method, found {}",
            methods.len()
        );
    }

    let method_match = methods[0];
    let method = method_match.as_str();
    if !method.contains("CommentKeyboardModel;->isLandscapeMode()Z") {
        bail!("comment sticker trigger is missing its landscape guard");
    }
    ensure_guard_state(content, method)?;
    if method.matches(STICKER_SUGGESTION_BRIDGE_CALL).count() == 1 {
        return Ok((content.into(), 0));
    }

    let registers_pattern = Regex::new(r"(?m)^    \.registers (?P<count>\d+)\r?$")?;
    let registers = registers_pattern
        .captures(method)
        .ok_or_else(|| anyhow::anyhow!("comment sticker trigger has no register directive"))?;
    let register_count = registers["count"].parse::<usize>()?;
    if register_count < 4 {
        bail!("comment sticker trigger has no local scratch register");
    }
    let registers_line = registers.get(0).expect("register directive capture");
    const GUARD: &str = concat!(
        "\n\n    # FOTOK_HIDE_STICKER_SUGGESTIONS\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->hideStickerSuggestions()Z\n\n",
        "    move-result v0\n\n",
        "    if-eqz v0, :fotok_comment_sticker_suggestions_continue\n\n",
        "    const/4 v0, 0x0\n\n",
        "    return v0\n\n",
        "    :fotok_comment_sticker_suggestions_continue"
    );
    Ok(replace_method_with_insertion(
        content,
        method_match,
        registers_line.end(),
        GUARD,
    ))
}

fn patch_dm_sticker_panel(content: &str) -> TransformResult<'_> {
    if !content.contains("typing_recommendation_banner")
        || !content.contains("TypingRecommendationStickerDataVM;")
    {
        bail!("DM sticker panel is missing its recommendation anchors");
    }

    let method_pattern =
        Regex::new(r"(?ms)^\.method public final onCreate\(\)V\r?\n.*?^\.end method$")?;
    let methods = method_pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 1 {
        bail!(
            "DM sticker panel must contain exactly one onCreate method, found {}",
            methods.len()
        );
    }

    let method_match = methods[0];
    let method = method_match.as_str();
    ensure_guard_state(content, method)?;
    if method.matches(STICKER_SUGGESTION_BRIDGE_CALL).count() == 1 {
        return Ok((content.into(), 0));
    }

    let super_pattern =
        Regex::new(r"(?m)^    invoke-super \{(?:p0|v\d+)\}, L[^;]+;->onCreate\(\)V\r?$")?;
    let super_calls = super_pattern.find_iter(method).collect::<Vec<_>>();
    if super_calls.len() != 1 {
        bail!(
            "DM sticker panel onCreate must contain exactly one super call, found {}",
            super_calls.len()
        );
    }

    const GUARD: &str = concat!(
        "\n\n    # FOTOK_HIDE_STICKER_SUGGESTIONS\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->hideStickerSuggestions()Z\n\n",
        "    move-result v0\n\n",
        "    if-eqz v0, :fotok_dm_sticker_suggestions_continue\n\n",
        "    return-void\n\n",
        "    :fotok_dm_sticker_suggestions_continue"
    );
    Ok(replace_method_with_insertion(
        content,
        method_match,
        super_calls[0].end(),
        GUARD,
    ))
}

fn patch_dm_sticker_banner(content: &str) -> TransformResult<'_> {
    if !content.contains("Lcom/bytedance/assem/arch/reused/ReusedUISlotAssem;")
        || !content.contains(
            "Lcom/ss/android/ugc/aweme/chatnotice/feature/suggestedstickers/\
             TypingRecommendationStickerDataVM;",
        )
    {
        bail!("DM sticker banner is missing its recommendation anchors");
    }

    let method_pattern = Regex::new(
        r"(?ms)^\.method public final onViewCreated\(Landroid/view/View;\)V\r?\n.*?^\.end method$",
    )?;
    let methods = method_pattern.find_iter(content).collect::<Vec<_>>();
    if methods.len() != 1 {
        bail!(
            "DM sticker banner must contain exactly one onViewCreated method, found {}",
            methods.len()
        );
    }

    let method_match = methods[0];
    let method = method_match.as_str();
    ensure_guard_state(content, method)?;
    if method.matches(STICKER_SUGGESTION_BRIDGE_CALL).count() == 1 {
        return Ok((content.into(), 0));
    }

    let registers_pattern = Regex::new(r"(?m)^    \.registers (?P<count>\d+)\r?$")?;
    let registers = registers_pattern
        .captures(method)
        .ok_or_else(|| anyhow::anyhow!("DM sticker banner has no register directive"))?;
    let register_count = registers["count"].parse::<usize>()?;
    if register_count < 3 {
        bail!("DM sticker banner has no local scratch register");
    }
    let registers_line = registers.get(0).expect("register directive capture");
    const GUARD: &str = concat!(
        "\n\n    # FOTOK_HIDE_STICKER_SUGGESTIONS\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->hideStickerSuggestions()Z\n\n",
        "    move-result v0\n\n",
        "    if-eqz v0, :fotok_dm_sticker_banner_continue\n\n",
        "    const/16 v0, 0x8\n\n",
        "    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V\n\n",
        "    return-void\n\n",
        "    :fotok_dm_sticker_banner_continue"
    );
    Ok(replace_method_with_insertion(
        content,
        method_match,
        registers_line.end(),
        GUARD,
    ))
}

fn patch_dm_sticker_renderer(content: &str) -> TransformResult<'_> {
    if !content.contains(".super Landroid/widget/LinearLayout;")
        || !content.contains("Landroidx/lifecycle/GenericLifecycleObserver;")
        || !content.contains(
            "Lcom/ss/android/ugc/aweme/im/sdk/chat/feature/suggestedstickers/ui/\
             RecommendedStickerBanner$initView$1;",
        )
    {
        bail!("DM sticker renderer is missing its recommendation anchors");
    }

    let method_pattern = Regex::new(concat!(
        r"(?ms)^\.method public final [^\s(]+\(",
        r"Ljava/util/List;Ljava/lang/String;L[^;\r\n]+;L[^;\r\n]+;\)V\r?\n",
        r".*?^\.end method$"
    ))?;
    let methods = method_pattern
        .find_iter(content)
        .filter(|method_match| {
            let method = method_match.as_str();
            method.contains("Landroid/widget/LinearLayout;->inflate(")
                && method.contains("->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;")
                && method.contains("RecommendedStickerBanner$initView$1;-><init>")
        })
        .collect::<Vec<_>>();
    if methods.len() != 1 {
        bail!(
            "DM sticker renderer must contain exactly one list renderer, found {}",
            methods.len()
        );
    }

    let method_match = methods[0];
    let method = method_match.as_str();
    ensure_guard_state(content, method)?;
    if method.matches(STICKER_SUGGESTION_BRIDGE_CALL).count() == 1 {
        return Ok((content.into(), 0));
    }

    let registers_pattern = Regex::new(r"(?m)^    \.registers (?P<count>\d+)\r?$")?;
    let registers = registers_pattern
        .captures(method)
        .ok_or_else(|| anyhow::anyhow!("DM sticker renderer has no register directive"))?;
    let register_count = registers["count"].parse::<usize>()?;
    if register_count < 7 {
        bail!("DM sticker renderer has fewer than two local scratch registers");
    }
    let registers_line = registers.get(0).expect("register directive capture");
    const GUARD: &str = concat!(
        "\n\n    # FOTOK_HIDE_STICKER_SUGGESTIONS\n",
        "    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->hideStickerSuggestions()Z\n\n",
        "    move-result v0\n\n",
        "    if-eqz v0, :fotok_dm_sticker_renderer_continue\n\n",
        "    move-object/from16 v1, p0\n\n",
        "    const/16 v0, 0x8\n\n",
        "    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V\n\n",
        "    return-void\n\n",
        "    :fotok_dm_sticker_renderer_continue"
    );
    Ok(replace_method_with_insertion(
        content,
        method_match,
        registers_line.end(),
        GUARD,
    ))
}

fn ensure_guard_state(content: &str, method: &str) -> Result<()> {
    let bridge_call_count = content.matches(STICKER_SUGGESTION_BRIDGE_CALL).count();
    let marker_count = content.matches(STICKER_SUGGESTION_MARKER).count();
    let method_bridge_call_count = method.matches(STICKER_SUGGESTION_BRIDGE_CALL).count();
    let method_marker_count = method.matches(STICKER_SUGGESTION_MARKER).count();
    if (bridge_call_count == 0 && marker_count == 0)
        || (bridge_call_count == 1
            && marker_count == 1
            && method_bridge_call_count == 1
            && method_marker_count == 1)
    {
        return Ok(());
    }
    bail!("sticker-suggestion target contains a partial or misplaced FoTok guard")
}

fn replace_method_with_insertion<'a>(
    content: &'a str,
    method_match: regex::Match<'_>,
    insertion_offset: usize,
    insertion: &str,
) -> (std::borrow::Cow<'a, str>, usize) {
    let method = method_match.as_str();
    let mut patched_method = String::with_capacity(method.len() + insertion.len());
    patched_method.push_str(&method[..insertion_offset]);
    patched_method.push_str(insertion);
    patched_method.push_str(&method[insertion_offset..]);

    let mut patched = String::with_capacity(content.len() + insertion.len());
    patched.push_str(&content[..method_match.start()]);
    patched.push_str(&patched_method);
    patched.push_str(&content[method_match.end()..]);
    (patched.into(), 1)
}
