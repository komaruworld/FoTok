use super::*;

#[test]
fn repost_gradient_only_tints_the_animated_fill() {
    let source = r##".class public final LX/0AhH;
.super Landroid/view/View;
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const-string v0, "#FE2C55"
    const-string v0, "#FF3353"
    const-string v0, "#FF4B80"
.end method
.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 23
    move-object/from16 v1, p0
    iget-object v12, v1, LX/0AhH;->LLJJIJIIJIL:[I
    iget-object v13, v1, LX/0AhH;->LLJJIJIL:[F
    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-direct {v1, v0}, LX/0AhH;->setDstIn(Landroid/graphics/Paint;)V
    iget-object v2, v1, LX/0AhH;->LLJJJ:[I
    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
.end method
"##;
    let (patched, count) = patch_fotok_like_lottie_animation(source).unwrap();
    assert_eq!(count, 1);
    let hook = "\n\n    invoke-static {v1, v12}, Ldev/fotok/bridge/FoTokAccentView;->repostGradient(Landroid/view/View;[I)[I\n\n    move-result-object v12";
    assert_eq!(
        patched,
        source.replace("LLJJIJIIJIL:[I", &format!("LLJJIJIIJIL:[I{hook}"))
    );
    assert_eq!(patch_fotok_like_lottie_animation(&patched).unwrap().1, 0);
    for other in [
        source.replace("#FF3353", "#123456"),
        source.replace("setDstIn", "anotherShader"),
        source.replace("v7 .. v14", "v8 .. v15"),
        source.replace("LLJJIJIIJIL:[I", "LLJJIJIIJIL:[F"),
    ] {
        assert_eq!(patch_fotok_like_lottie_animation(&other).unwrap().1, 0);
    }
}

#[test]
fn window_brightness_only_redirects_android_field_writes() {
    let field = "Landroid/view/WindowManager$LayoutParams;->screenBrightness:F";
    let read = format!("    iget v2, v1, {field}");
    let model = "    iput p1, p0, Lcom/example/Model;->screenBrightness:F";
    let source = format!("{read}\n    iput p1, v1, {field}\n{model}\n");
    let (patched, count) = patch_window_brightness(&source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains(&read));
    assert!(patched.contains(model));
    assert!(patched.contains("invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokBrightness;->setWindowBrightness(FLandroid/view/WindowManager$LayoutParams;)V"));
    assert_eq!(patch_window_brightness(&patched).unwrap().1, 0);
}

#[test]
fn like_selector_tints_only_the_checked_child() {
    let source = r#".class public LX/09TD;
.super Landroid/widget/ImageView;

.method public static LJI(Landroid/content/Context;Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Landroid/graphics/drawable/Drawable;
    .registers 9
    const v0, -0x10100a1
    aput v0, v1, v3
    invoke-virtual {v6, v1, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    const v0, 0x10100a1
    aput v0, v1, v3
    invoke-virtual {v6, v1, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    return-object v6
.end method
"#;
    let (patched, count) = patch_fotok_like_state_drawables(source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains("invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokAccentView;"));
    assert_eq!(patch_fotok_like_state_drawables(&patched).unwrap().1, 0);
    for other in [
        source.replace("LX/09TD;", "LX/other;"),
        source.replace("const v0, 0x10100a1", "const v0, -0x10100a1"),
    ] {
        assert_eq!(patch_fotok_like_state_drawables(&other).unwrap().1, 0);
    }
}

#[test]
fn direct_feed_like_animation_tints_the_filled_drawable_once() {
    let owner = crate::class_profile::classes().like_drawable.as_str();
    let source = format!(
        ".class public {owner}\n    invoke-static {{v0, p2}}, {owner}->LJII(Landroid/content/Context;Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Landroid/graphics/drawable/Drawable;\n    move-result-object v1\n    invoke-virtual {{p0}}, Landroid/view/View;->getContext()Landroid/content/Context;\n"
    );
    let (patched, count) = patch_fotok_like_state_drawables(&source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains("invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAccentView;->applyLikeDrawablePairAfterStock"));
    assert_eq!(patch_fotok_like_state_drawables(&patched).unwrap().1, 0);
}

#[test]
fn patch_fotok_comment_like_widget_tints_current_comment_view_children() {
    let smali = r#".class public final LX/0H5B;
.super Landroid/widget/FrameLayout;

.field public LLJLILLLLZIIL:Lcom/bytedance/tux/icon/TuxIconView;

.field public LLJLLL:Lcom/bytedance/tux/input/TuxTextView;

.method public final LJIIJ(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ)V
    .registers 12

    invoke-virtual {v2, v0}, Lcom/bytedance/tux/input/TuxTextView;->setTextColorRes(I)V

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentLikeWidget(Ljava/lang/Object;Ljava/lang/Boolean;)V

    :goto_90
    if-eqz p5, :cond_c8

    :cond_c8
    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_like_widget(smali).expect("patch comment like widget");

    assert_eq!(replacements, 1);
    assert!(patched.contains("    .registers 13"));
    assert!(patched.contains(
        "iget-object v6, p0, LX/0H5B;->LLJLILLLLZIIL:Lcom/bytedance/tux/icon/TuxIconView;"
    ));
    assert!(
        patched
            .contains("iget-object v6, p0, LX/0H5B;->LLJLLL:Lcom/bytedance/tux/input/TuxTextView;")
    );
    assert_eq!(
        patched
            .matches("FoTokAccentView;->applyMainCommentLikeChild")
            .count(),
        2
    );

    let (patched_again, second_replacements) =
        patch_fotok_comment_like_widget(&patched).expect("patch comment like widget twice");

    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_comment_like_widget_tints_photo_comment_children() {
    for class_descriptor in [
        "Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssem;",
        "Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssemV2;",
    ] {
        let bridge_method = if class_descriptor.ends_with("CommentInnerDiggAssem;") {
            "applyPhotoCommentLikeChild"
        } else {
            "applyPhotoCommentLikeChildV2"
        };
        let smali = format!(
            r#".class public final {class_descriptor}
.super Lcom/bytedance/assem/arch/reused/ReusedUIContentAssem;

.field public LLLII:Lcom/bytedance/tux/icon/TuxIconView;

.field public LLLIIIIL:Lcom/bytedance/tux/input/TuxTextView;

.method public final Kp(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ)V
    .registers 10

    :goto_58
    if-eqz p5, :cond_90

    :cond_90
    return-void
.end method
"#
        );

        let (patched, replacements) =
            patch_fotok_comment_like_widget(&smali).expect("patch photo comment like widget");

        assert_eq!(replacements, 1);
        assert!(patched.contains("    .registers 11"));
        assert!(patched.contains(&format!(
            "iget-object v4, p0, {class_descriptor}->LLLII:Lcom/bytedance/tux/icon/TuxIconView;"
        )));
        assert!(patched.contains(&format!(
            "iget-object v4, p0, {class_descriptor}->LLLIIIIL:Lcom/bytedance/tux/input/TuxTextView;"
        )));
        assert_eq!(
            patched
                .matches(&format!("FoTokAccentView;->{bridge_method}"))
                .count(),
            2
        );
    }
}

#[test]
fn patch_fotok_comment_like_widget_tints_current_compact_comment_children() {
    let smali = r#".class public final LX/1KbD;
.super Landroid/widget/FrameLayout;

.field public LLJJJ:Lcom/bytedance/tux/icon/TuxIconView;

.field public LLJJJJJIL:Lcom/bytedance/tux/input/TuxTextView;

.method public final LJIIIIZZ(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ)V
    .registers 14

    if-eqz p1, :cond_d7

    :cond_8a
    return-void

    :cond_d7
    goto :cond_8a
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_like_widget(smali).expect("patch compact comment like widget");

    assert_eq!(replacements, 1);
    assert!(patched.contains("    .registers 15"));
    let label_position = patched.find(":cond_8a").expect("convergence label");
    let hook_position = patched
        .find("FoTokAccentView;->applyCompactCommentLikeChild")
        .expect("compact comment hook");
    let return_position = patched.find("    return-void").expect("converged return");
    assert!(label_position < hook_position);
    assert!(hook_position < return_position);
    assert!(
        patched
            .contains("iget-object v8, p0, LX/1KbD;->LLJJJ:Lcom/bytedance/tux/icon/TuxIconView;")
    );
    assert!(
        patched.contains(
            "iget-object v8, p0, LX/1KbD;->LLJJJJJIL:Lcom/bytedance/tux/input/TuxTextView;"
        )
    );
}

#[test]
fn patch_fotok_comment_like_widget_rejects_stale_or_incomplete_hosts() {
    let stale_smali = r#".class public final LX/06C8;
.super Ljava/lang/Object;

.method public final LJIIJ(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ)V
    .registers 12

    if-eqz p5, :cond_1

    :cond_1
    return-void
.end method
"#;
    let (stale_patched, stale_replacements) =
        patch_fotok_comment_like_widget(stale_smali).expect("reject stale comment host");

    assert_eq!(stale_replacements, 0);
    assert_eq!(stale_patched, stale_smali);

    let missing_field_smali = r#".class public final LX/0H5B;
.super Landroid/widget/FrameLayout;

.field public LLJLLL:Lcom/bytedance/tux/input/TuxTextView;

.method public final LJIIJ(Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Integer;ZZ)V
    .registers 12

    if-eqz p5, :cond_1

    :cond_1
    return-void
.end method
"#;
    let (missing_field_patched, missing_field_replacements) =
        patch_fotok_comment_like_widget(missing_field_smali)
            .expect("reject comment host with missing field");

    assert_eq!(missing_field_replacements, 0);
    assert_eq!(missing_field_patched, missing_field_smali);
}

#[test]
fn patch_missing_block_user_toast_strings_uses_resource_free_fallback() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/common/controller/block/BlockUserController;
.super Ljava/lang/Object;

.method public final LJIIL(ILandroid/app/Activity;)V
    .registers 7

    const/4 v0, -0x1

    const v1, 0x7f113b13

    if-eq p1, v0, :cond_44

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/sdk/common/controller/block/BlockUserController;->LL:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-void

    :cond_44
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/sdk/common/controller/block/BlockUserController;->LL:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_missing_block_user_toast_strings(smali).expect("patch block user toast");

    assert_eq!(replacements, 1);
    assert!(patched.contains("FoTok block user fallback toast"));
    assert!(patched.contains("const-string v1, \"Action failed\""));
    assert!(patched.contains(
            "Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;"
        ));
    assert!(!patched.contains("LX/12Zu;"));
    assert!(!patched.contains("0x7f113b13"));
}

#[test]
fn patch_fotok_comment_clipboard_attribution_strips_author_prefix_4593() {
    let smali = r#".class public final LX/0oDR;
.super Ljava/lang/Object;

.method public static LIZ(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/bytedance/bpea/basics/Cert;)V
    .registers 6

    const-string v0, "clipboard"

    invoke-static {p2, v0}, LX/0Tdo;->B2(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    invoke-static {p0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_clipboard_attribution(smali)
        .expect("patch 45.9.3 comment clipboard attribution");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokClipboard;->stripCommentAttribution(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;"
        ));
}

#[test]
fn patch_fotok_comment_clipboard_attribution_supports_tiktok_4623() {
    let smali = r#".class public final LX/0XAF;
.super Ljava/lang/Object;

.method public static LIZ(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/bytedance/bpea/basics/Cert;)V
    .registers 6

    .prologue
    .line 67108864
    const-string v0, "clipboard"

    invoke-static {p2, v0}, LX/0t4I;->z2(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    invoke-static {p0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-static {v1, v0, p3}, LX/0XAG;->LIZJ(Landroid/content/ClipboardManager;Landroid/content/ClipData;Lcom/bytedance/bpea/basics/Cert;)V

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_clipboard_attribution(smali)
        .expect("patch 46.2.3 comment clipboard attribution");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokClipboard;->stripCommentAttribution(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;"
        ));
    let hook_position = patched
        .find("FoTokClipboard;->stripCommentAttribution")
        .expect("clipboard attribution hook");
    let prologue_position = patched.find(".prologue").expect("method prologue");
    assert!(hook_position < prologue_position);
}

#[test]
fn patch_fotok_comment_clipboard_attribution_strips_author_prefix() {
    let smali = r#".class public final LX/0oN4;
.super Ljava/lang/Object;

.method public static LIZ(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/bytedance/bpea/basics/Cert;)V
    .registers 6

    const-string v0, "clipboard"

    invoke-static {p2, v0}, LX/0T82;->A2(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    invoke-static {p0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-static {v1, v0, p3}, LX/0hps;->LIZJ(Landroid/content/ClipboardManager;Landroid/content/ClipData;Lcom/bytedance/bpea/basics/Cert;)V

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_clipboard_attribution(smali)
        .expect("patch comment clipboard attribution");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokClipboard;->stripCommentAttribution(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;"
        ));
    assert!(patched.contains("move-result-object p1"));

    let (patched_again, second_replacements) = patch_fotok_comment_clipboard_attribution(&patched)
        .expect("patch comment clipboard attribution twice");

    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_comment_clipboard_attribution_drops_prefix_4713() {
    let smali = r#".class public final LX/17bL;
.super Ljava/lang/Object;

.method public static final LIZ(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Landroid/content/ClipData;
    .registers 11

    invoke-static {}, LX/0F25;->LIZIZ()Z

    move-result v0

    const-string v4, "copy_label"

    if-eqz v0, :cond_67

    :cond_67
    invoke-static {}, LX/02mq;->LIZ()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, LX/02mq;->LIZIZ(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_clipboard_attribution(smali)
        .expect("patch 47.1.3 comment ClipData builder");

    assert_eq!(replacements, 1);
    let hook = concat!(
        "    .registers 11\n\n",
        "    invoke-static {p0}, Ldev/fotok/bridge/FoTokClipboard;->",
        "dropCommentAttribution(Ljava/lang/String;)Ljava/lang/String;\n\n",
        "    move-result-object p0\n\n",
        "    invoke-static {}, LX/0F25;->LIZIZ()Z"
    );
    assert!(patched.contains(hook));
    assert!(!patched.contains("stripCommentAttribution"));

    let (patched_again, second_replacements) = patch_fotok_comment_clipboard_attribution(&patched)
        .expect("patch 47.1.3 comment ClipData builder twice");

    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_comment_clipboard_attribution_ignores_unrelated_methods() {
    let smali = r#".class public final LX/0XAF;
.super Ljava/lang/Object;

.method public static LIZ(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/bytedance/bpea/basics/Cert;)V
    .registers 6

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_clipboard_attribution(smali)
        .expect("ignore unrelated four-argument method");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn feed_animation_colors_the_current_lottie_frame() {
    let source = ".class public LX/09TD;\n.super LX/09SA;\n.method public onDraw(Landroid/graphics/Canvas;)V\n    .registers 3\n    :try_start_0\n    invoke-super {p0, p1}, LX/09SA;->onDraw(Landroid/graphics/Canvas;)V\n    return-void\n    throw v0\n.end method\n";
    let (patched, count) = patch_fotok_like_lottie_animation(source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains("instance-of v0, v0, LX/00R6;"));
    assert!(
        patched.contains("beginLikeFrame(Landroid/widget/ImageView;Landroid/graphics/Canvas;)I")
    );
    assert_eq!(patched.matches("->endLikeFrame(").count(), 2);
    assert_eq!(patch_fotok_like_lottie_animation(&patched).unwrap().1, 0);
}

#[test]
fn double_tap_colors_stock_drawables_and_theme_tints() {
    let source = r#".class public LX/05zn;
.method public final LIZJ(FFLcom/ss/android/ugc/aweme/feed/model/Aweme;)V
    invoke-virtual {v2, v0}, Lcom/bytedance/tux/icon/TuxIconView;->setTintColor(I)V
    sget-object v0, LX/05zn;->LLJLIL:Landroid/graphics/drawable/Drawable;
    invoke-static {v6, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
.end method
"#;
    let (patched, count) = patch_fotok_like_lottie_animation(source).unwrap();
    assert_eq!(count, 2);
    assert!(patched.contains(
        "invoke-static {v2, v0}, Ldev/fotok/bridge/FoTokAccentView;->doubleTapLikeColor("
    ));
    assert!(patched.contains(
        "invoke-static {v6}, Ldev/fotok/bridge/FoTokAccentView;->applyDoubleTapLikeDrawable("
    ));
    assert_eq!(patch_fotok_like_lottie_animation(&patched).unwrap().1, 0);
}

#[test]
fn inbox_colors_patch_only_the_expected_bindings() {
    let current = crate::class_profile::tiktok_version() == "48.0.4";
    let (badge, entrance, bind, avatar, popup, window) = if current {
        ("LX/0Epr;", "LX/0MTc;", "g6", "p6", "LX/0IDY;", "LX/0ID4;")
    } else {
        ("LX/01fJ;", "LX/0JkO;", "n6", "y6", "LX/0Icx;", "LX/0IbS;")
    };
    let badge_background =
        format!("invoke-virtual {{v2, v0}}, {badge}->setBadgeBackgroundColor(I)V");
    let badge_content = format!("invoke-virtual {{v2, v0}}, {badge}->setBadgeContentColor(I)V");
    let badge_source = format!(
        ".class public Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListIMBaseVH;\n    {badge_background}\n    {badge_content}\n    {badge_background}\n"
    );
    let (patched, count) = patch_fotok_badge_colors(&badge_source).unwrap();
    assert_eq!(count, 3);
    assert_eq!(
        patched.matches("->resolveInboxRowBadgeBackground(").count(),
        2
    );
    assert_eq!(patched.matches("->resolveInboxRowBadgeContent(").count(), 1);
    assert_eq!(patched.matches(&badge_background).count(), 2);
    assert_eq!(patched.matches(&badge_content).count(), 1);
    assert_eq!(
        patch_fotok_badge_colors(&patched).unwrap(),
        (patched.clone(), 0)
    );

    let entrance_source = format!(
        ".class public {entrance}\n.method public {bind}(Lcom/ss/android/ugc/aweme/inbox/widget/multi/InboxEntrancePod;)V\n    .registers 10\n    return-void\n.end method\n"
    );
    let (patched, count) = patch_fotok_badge_colors(&entrance_source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains("->isActivity()Z"));
    assert!(patched.contains(&format!("invoke-virtual {{p0}}, {entrance}->{avatar}()")));
    assert!(patched.contains("->tintInboxActivityIcon(Landroid/widget/ImageView;Z)V"));
    assert_eq!(
        patch_fotok_badge_colors(&patched).unwrap(),
        (patched.clone(), 0)
    );

    let body = format!("iput-object v2, v0, {window}->LLJLL:Landroid/widget/LinearLayout;");
    let arrow = format!("iput-object v5, v0, {window}->LLJLLIL:Landroid/widget/ImageView;");
    let popup_source = format!(".class public {popup}\n    {body}\n    {arrow}\n");
    let (patched, count) = patch_fotok_badge_colors(&popup_source).unwrap();
    assert_eq!(count, 2);
    assert!(patched.contains(&format!("{body}\n\n    invoke-static {{v2}},")));
    assert!(patched.contains("->tintInboxPopupBody(Landroid/view/View;)V"));
    assert!(patched.contains(&format!("{arrow}\n\n    invoke-static {{v5}},")));
    assert!(patched.contains("->tintInboxPopupArrow(Landroid/widget/ImageView;)V"));
    assert_eq!(
        patch_fotok_badge_colors(&patched).unwrap(),
        (patched.clone(), 0)
    );

    let unrelated = popup_source.replace(popup, "LX/Other;");
    assert_eq!(
        patch_fotok_badge_colors(&unrelated).unwrap(),
        (unrelated.as_str().into(), 0)
    );
}

#[test]
fn inbox_badge_uses_tab_identity_and_leaves_other_factories_alone() {
    let source = ".class public LX/067i;\n.super LX/067h;\n.method public final LJJIL()Landroid/widget/TextView;\n    .registers 7\n    invoke-virtual {v4, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V\n    return-object v4\n.end method\n";
    let (patched, count) = patch_fotok_badge_colors(source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains("LX/05wK;->LIZIZ:Ljava/lang/String;"));
    assert!(
        patched.contains(
            "invoke-static {v4, v0}, Ldev/fotok/bridge/FoTokAccentView;->applyInboxBadge"
        )
    );
    assert_eq!(patch_fotok_badge_colors(&patched).unwrap().1, 0);
    assert_eq!(
        patch_fotok_badge_colors(&source.replace("LX/067i;", "LX/other;"))
            .unwrap()
            .1,
        0
    );
}

#[test]
fn friends_dot_is_tinted_after_the_stock_drawable_binding() {
    let source = r#".class public LX/067i;
.super LX/067h;

.method public LJFF()Landroid/widget/ImageView;
    .registers 8
    invoke-virtual {v2, v0, v1}, Lcom/ss/android/ugc/aweme/homepage/ui/inflate/PreDrawableInflate;->LIZ(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x8
    return-object v3
.end method
"#;
    let (patched, count) = patch_fotok_badge_colors(source).unwrap();
    assert_eq!(count, 1);
    assert!(patched.contains("LX/05wK;->LIZIZ:Ljava/lang/String;"));
    let draw = patched.find("->setImageDrawable(").unwrap();
    let tint = patched.find("->applyFriendsDot(").unwrap();
    let next = patched.find("const/16 v0, 0x8").unwrap();
    assert!(draw < tint && tint < next);
    assert_eq!(patch_fotok_badge_colors(&patched).unwrap().1, 0);
}
