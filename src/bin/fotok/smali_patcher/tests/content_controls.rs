use super::*;

const POPULAR_SEARCH_CLASS: &str = concat!(
    ".class public final ",
    "Lcom/ss/android/ugc/aweme/search/middle/DynamicSingleIntermediateFragmentNew;\n",
    ".super Lcom/ss/android/ugc/aweme/search/middle/AbstractSearchIntermediateFragmentNew;\n\n"
);

#[test]
fn patch_fotok_popular_search_queries_guards_recommendation_renderer() {
    for method_name in ["JS", "vS"] {
        let smali = popular_search_smali(method_name);

        let (patched, replacements) =
            patch_fotok_popular_search_queries(&smali).expect("patch popular-search renderer");

        assert_eq!(replacements, 1);
        assert!(patched.contains("# FOTOK_HIDE_POPULAR_SEARCH_QUERIES"));
        assert!(patched.contains("FoTokContentControls;->hidePopularQueries()Z"));
        assert!(patched.contains("if-eqz v0, :fotok_popular_search_queries_continue"));
        assert!(patched.contains("return-void"));

        let (idempotent, idempotent_replacements) =
            patch_fotok_popular_search_queries(&patched).expect("repatch popular-search renderer");
        assert_eq!(idempotent_replacements, 0);
        assert_eq!(idempotent, patched);
    }
}

#[test]
fn patch_fotok_popular_search_queries_fails_closed_on_changed_target() {
    let missing_renderer = POPULAR_SEARCH_CLASS.to_string();
    assert!(patch_fotok_popular_search_queries(&missing_renderer).is_err());

    let missing_anchor = popular_search_smali("JS").replace("search_update_recom", "other_event");
    assert!(patch_fotok_popular_search_queries(&missing_anchor).is_err());

    let partial = popular_search_smali("JS").replace(
        "    .registers 12",
        concat!(
            "    .registers 12\n\n",
            "    invoke-static {}, ",
            "Ldev/fotok/bridge/FoTokContentControls;->hidePopularQueries()Z"
        ),
    );
    assert!(patch_fotok_popular_search_queries(&partial).is_err());
}

#[test]
fn patch_fotok_popular_search_queries_ignores_unrelated_classes() {
    let smali = popular_search_smali("JS").replace(
        "DynamicSingleIntermediateFragmentNew;",
        "OtherSearchFragment;",
    );

    let (patched, replacements) =
        patch_fotok_popular_search_queries(&smali).expect("ignore unrelated search class");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

fn popular_search_smali(method_name: &str) -> String {
    format!(
        r#"{POPULAR_SEARCH_CLASS}.method public final {method_name}(Lcom/ss/android/ugc/aweme/discover/model/suggest/RecomDataWrapper;)V
    .registers 12

    const-string v0, "guessSearchDataProcess"

    const-string v0, "search_update_recom"

    return-void
.end method
"#
    )
}

#[test]
fn patch_fotok_sticker_suggestions_disables_comment_trigger() {
    for (method_name, state_type) in [("Cp", "LX/0nny;"), ("qp", "LX/0n35;")] {
        let smali = comment_sticker_trigger_smali(method_name, state_type);

        let (patched, replacements) =
            patch_fotok_sticker_suggestions(&smali).expect("patch comment sticker trigger");

        assert_eq!(replacements, 1);
        assert!(patched.contains("# FOTOK_HIDE_STICKER_SUGGESTIONS"));
        assert!(patched.contains("FoTokContentControls;->hideStickerSuggestions()Z"));
        assert!(patched.contains("if-eqz v0, :fotok_comment_sticker_suggestions_continue"));
        assert!(patched.contains("const/4 v0, 0x0\n\n    return v0"));

        let (idempotent, idempotent_replacements) =
            patch_fotok_sticker_suggestions(&patched).expect("repatch comment sticker trigger");
        assert_eq!(idempotent_replacements, 0);
        assert_eq!(idempotent, patched);
    }
}

#[test]
fn patch_fotok_sticker_suggestions_disables_dm_panel_after_super() {
    for receiver in ["v8", "p0"] {
        let smali = dm_sticker_panel_smali(receiver);

        let (patched, replacements) =
            patch_fotok_sticker_suggestions(&smali).expect("patch DM sticker panel");

        assert_eq!(replacements, 1);
        assert!(patched.contains("# FOTOK_HIDE_STICKER_SUGGESTIONS"));
        assert!(patched.contains("FoTokContentControls;->hideStickerSuggestions()Z"));
        assert!(patched.contains("if-eqz v0, :fotok_dm_sticker_suggestions_continue"));
        let super_call = patched.find("->onCreate()V").expect("super onCreate call");
        let guard = patched
            .find("FoTokContentControls;->hideStickerSuggestions()Z")
            .expect("sticker-suggestion guard");
        assert!(super_call < guard);

        let (idempotent, idempotent_replacements) =
            patch_fotok_sticker_suggestions(&patched).expect("repatch DM sticker panel");
        assert_eq!(idempotent_replacements, 0);
        assert_eq!(idempotent, patched);
    }
}

#[test]
fn patch_fotok_sticker_suggestions_hides_dm_banner_before_creation() {
    let smali = dm_sticker_banner_smali();

    let (patched, replacements) =
        patch_fotok_sticker_suggestions(&smali).expect("patch DM sticker banner");

    assert_eq!(replacements, 1);
    assert!(patched.contains("# FOTOK_HIDE_STICKER_SUGGESTIONS"));
    assert!(patched.contains("FoTokContentControls;->hideStickerSuggestions()Z"));
    assert!(patched.contains("if-eqz v0, :fotok_dm_sticker_banner_continue"));
    assert!(patched.contains("Landroid/view/View;->setVisibility(I)V"));
    let guard = patched
        .find("FoTokContentControls;->hideStickerSuggestions()Z")
        .expect("sticker-suggestion guard");
    let banner_creation = patched.find("new-instance v4").expect("banner creation");
    assert!(guard < banner_creation);

    let (idempotent, idempotent_replacements) =
        patch_fotok_sticker_suggestions(&patched).expect("repatch DM sticker banner");
    assert_eq!(idempotent_replacements, 0);
    assert_eq!(idempotent, patched);
}

#[test]
fn patch_fotok_sticker_suggestions_hides_shared_dm_renderer() {
    let smali = dm_sticker_renderer_smali();

    let (patched, replacements) =
        patch_fotok_sticker_suggestions(&smali).expect("patch shared DM sticker renderer");

    assert_eq!(replacements, 1);
    assert!(patched.contains("# FOTOK_HIDE_STICKER_SUGGESTIONS"));
    assert!(patched.contains("FoTokContentControls;->hideStickerSuggestions()Z"));
    assert!(patched.contains("if-eqz v0, :fotok_dm_sticker_renderer_continue"));
    assert!(patched.contains("move-object/from16 v1, p0"));
    assert!(patched.contains("invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V"));
    let guard = patched
        .find("FoTokContentControls;->hideStickerSuggestions()Z")
        .expect("sticker-suggestion guard");
    let list_inflate = patched
        .find("Landroid/widget/LinearLayout;->inflate(")
        .expect("sticker list inflate");
    assert!(guard < list_inflate);

    let (idempotent, idempotent_replacements) =
        patch_fotok_sticker_suggestions(&patched).expect("repatch shared DM sticker renderer");
    assert_eq!(idempotent_replacements, 0);
    assert_eq!(idempotent, patched);
}

#[test]
fn patch_fotok_sticker_suggestions_ignores_renderer_helpers() {
    let helper = r#".class public final LX/0kvP;
.super Ljava/lang/Object;

.method public final analytics()V
    .registers 2

    const-string v0, "typingRecommendStickerAnalytics"

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_sticker_suggestions(helper).expect("ignore DM renderer helper");

    assert_eq!(replacements, 0);
    assert_eq!(patched, helper);
}

#[test]
fn patch_fotok_sticker_suggestions_fails_closed_on_changed_targets() {
    let missing_comment_anchor =
        comment_sticker_trigger_smali("Cp", "LX/0nny;").replace("isLandscapeMode", "isOtherMode");
    assert!(patch_fotok_sticker_suggestions(&missing_comment_anchor).is_err());

    let missing_dm_super = dm_sticker_panel_smali("v8").replace("invoke-super", "invoke-virtual");
    assert!(patch_fotok_sticker_suggestions(&missing_dm_super).is_err());

    let missing_banner_anchor = dm_sticker_banner_smali().replace(
        "TypingRecommendationStickerDataVM",
        "OtherRecommendationDataVM",
    );
    assert!(patch_fotok_sticker_suggestions(&missing_banner_anchor).is_err());

    let missing_renderer_anchor = dm_sticker_renderer_smali().replace(
        "RecommendedStickerBanner$initView$1",
        "OtherStickerBanner$initView$1",
    );
    assert!(patch_fotok_sticker_suggestions(&missing_renderer_anchor).is_err());

    let partial = dm_sticker_panel_smali("v8").replace(
        "    return-void",
        concat!("    # FOTOK_HIDE_STICKER_SUGGESTIONS\n", "    return-void"),
    );
    assert!(patch_fotok_sticker_suggestions(&partial).is_err());
}

fn comment_sticker_trigger_smali(method_name: &str, state_type: &str) -> String {
    format!(
        r#".class public final Lcom/ss/android/ugc/aweme/comment/keyboard/keyboardv2/refactor/TypingStickerRecommendTrigger;
.super Lcom/ss/android/ugc/aweme/comment/keyboard/keyboardv2/refactor/BaseSlotComponentTrigger;

.method public final getType()Ljava/lang/Class;
    .registers 2

    const-class v0, Lcom/ss/android/ugc/aweme/comment/keyboard/keyboardv2/refactor/TypingStickerRecommendAssem;

    return-object v0
.end method

.method public final {method_name}(Lcom/ss/android/ugc/aweme/comment/model/CommentContextSource;{state_type})Z
    .registers 6

    invoke-virtual {{p1}}, Lcom/ss/android/ugc/aweme/comment/model/CommentContextSource;->getKeyboardModel()Lcom/ss/android/ugc/aweme/comment/model/CommentKeyboardModel;

    move-result-object v0

    invoke-virtual {{v0}}, Lcom/ss/android/ugc/aweme/comment/model/CommentKeyboardModel;->isLandscapeMode()Z

    move-result v0

    return v0
.end method
"#
    )
}

fn dm_sticker_panel_smali(receiver: &str) -> String {
    format!(
        r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/base/assems/input/typingrecommendation/TypingRecommendationPanelAssem;
.super LX/0p2G;

.field public stickerData:Lcom/ss/android/ugc/aweme/chatnotice/feature/suggestedstickers/TypingRecommendationStickerDataVM;

.method public final onCreate()V
    .registers 11

    invoke-super {{{receiver}}}, LX/0p2G;->onCreate()V

    const-string v0, "typing_recommendation_banner"

    return-void
.end method
"#
    )
}

fn dm_sticker_banner_smali() -> String {
    r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/base/assems/input/typingrecommendation/TypingRecommendationBannerReusedUISlotAssem;
.super Lcom/bytedance/assem/arch/reused/ReusedUISlotAssem;

.field public stickerData:Lcom/ss/android/ugc/aweme/chatnotice/feature/suggestedstickers/TypingRecommendationStickerDataVM;

.method public final onViewCreated(Landroid/view/View;)V
    .registers 7

    new-instance v4, LX/0wUF;

    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method
"#
    .to_owned()
}

fn dm_sticker_renderer_smali() -> String {
    r#".class public final LX/0wUF;
.super Landroid/widget/LinearLayout;
.implements Landroidx/lifecycle/GenericLifecycleObserver;

.method public static constructor <clinit>()V
    .registers 2

    const-string v0, "typingRecommendStickerAnalytics"

    return-void
.end method

.method public final LIZJ(Ljava/util/List;Ljava/lang/String;LX/11jA;LX/0Yse;)V
    .registers 21

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v0, 0x7f0d1192

    invoke-static {v1, v0, p0}, Landroid/widget/LinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p0}, LX/0wUF;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v2

    new-instance v0, Lcom/ss/android/ugc/aweme/im/sdk/chat/feature/suggestedstickers/ui/RecommendedStickerBanner$initView$1;

    invoke-direct {v0, p0, v1}, Lcom/ss/android/ugc/aweme/im/sdk/chat/feature/suggestedstickers/ui/RecommendedStickerBanner$initView$1;-><init>(LX/0wUF;Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    return-void
.end method
"#
    .to_owned()
}
