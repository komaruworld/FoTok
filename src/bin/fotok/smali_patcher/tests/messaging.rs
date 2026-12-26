use super::*;

#[test]
fn patch_fotok_profile_uid_copy_action_appends_current_vertical_action() {
    let smali = r#".class public final Ls8;
.super LX/02nj;

.field public final synthetic LLJJIJI:Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v4, p0

    iget-object v7, v4, Ls8;->LLJJIJI:Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    invoke-virtual {v7}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->getUid()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, LX/0ni0;

    sget-object v0, LX/0ni1;->VERTICAL_NEW:LX/0ni1;

    invoke-direct {v1, v0, v5}, LX/0ni0;-><init>(LX/0ni1;Ljava/util/List;)V

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_profile_uid_copy_action(smali).expect("patch profile uid action");

    let updated = smali
        .replace("Ls8;", "LX/0f9e;")
        .replace("LLJJIJI", "LLJJJIL");
    let (new_menu, count) = patch_fotok_profile_uid_copy_action(&updated).unwrap();
    assert_eq!(count, 1);
    assert!(new_menu.contains("FoTokCopyUidAction;-><init>"));

    assert_eq!(replacements, 1);
    assert!(
        patched.contains("invoke-direct {v0, v7}, Ldev/fotok/bridge/FoTokCopyUidAction;-><init>")
    );
    assert!(
        patched
            .contains("invoke-static {v5, v0}, Ldev/fotok/bridge/FoTokFeedFilter;->addIfAllowed")
    );
    assert!(patched.contains("FoTokFeedFilter;->addIfAllowed"));

    let (_, second_replacements) =
        patch_fotok_profile_uid_copy_action(&patched).expect("patch profile uid action twice");
    assert_eq!(second_replacements, 0);
}

#[test]
fn patch_fotok_profile_uid_copy_action_rejects_reused_descriptor() {
    let smali = r#".class public final Ls8;
.super Ljava/lang/Object;

.field public final synthetic LLJJIJI:Ljava/lang/String;

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget-object v7, p0, Ls8;->LLJJIJI:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, LX/0ni0;

    sget-object v0, LX/0ni1;->VERTICAL_NEW:LX/0ni1;

    invoke-direct {v1, v0, v5}, LX/0ni0;-><init>(LX/0ni1;Ljava/util/List;)V

    return-object v1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_profile_uid_copy_action(smali).expect("guard reused profile descriptor");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_chat_detail_copy_uid_title_uses_current_custom_title() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem;
.super Ljava/lang/Object;

.method public final rq()V
    .registers 19

    invoke-static {v0}, LX/0AIM;->LJIIJJI(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v6, 0x1

    if-lez v0, :cond_50

    invoke-virtual {v5}, Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem;->us()LX/1JPe;

    move-result-object v0

    invoke-virtual {v0, v1}, LX/1JPe;->setTitle(Ljava/lang/CharSequence;)V

    :cond_50
    invoke-virtual {v5}, Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem;->ws()LX/0nk1;

    move-result-object v0

    iget-object v4, v0, LX/0nk1;->LJ:Ljava/lang/String;

    if-eqz v4, :cond_12d

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_chat_detail_copy_uid_title(smali).expect("patch copy uid title");

    assert_eq!(replacements, 2);
    assert!(patched.contains("FoTokCopyUidAction;->titleFor"));
    assert!(patched.contains("FoTokCopyUidAction;->middleLabelFor"));

    let (_, second_replacements) =
        patch_fotok_chat_detail_copy_uid_title(&patched).expect("patch copy uid title twice");
    assert_eq!(second_replacements, 0);
}

#[test]
fn patch_fotok_message_json_capture_remembers_4623_message_models() {
    let smali = r#".class public final LX/FakeMessageBinder;
.super Ljava/lang/Object;

.method public final LIZ(Landroid/view/View;LX/0BVO;)V
    .registers 4

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_message_json_capture(smali).expect("patch 46.2.3 message JSON capture");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokMessageJson;->remember(Ljava/lang/Object;)V"
        ));

    let (patched_again, repeated) =
        patch_fotok_message_json_capture(&patched).expect("repatch 46.2.3 message JSON capture");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_message_json_capture_skips_message_comparisons() {
    let smali = r#".class public LX/0BVO;
.super Ljava/lang/Object;

.method public compareTo(LX/0BVO;)I
    .registers 3

    const/4 v0, 0x0
    return v0
.end method

.method public final bind(LX/0BVO;)V
    .registers 2

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_message_json_capture(smali).expect("skip message comparison capture");

    assert_eq!(replacements, 1);
    let (comparison, binding) = patched.split_once(".end method").unwrap();
    assert_eq!(comparison, smali.split_once(".end method").unwrap().0);
    assert!(binding.contains("FoTokMessageJson;->remember"));
}

#[test]
fn patch_fotok_message_json_capture_ignores_reused_legacy_live_model() {
    let smali = r#".class public final Lcom/bytedance/android/livesdk/game/playtogether/GameLivePlayTogetherController$billboardPickTimeHandler$2$1;
.super Ljava/lang/Object;

.method public constructor <init>(LX/0ydV;Landroid/os/Looper;)V
    .registers 3

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_message_json_capture(smali).expect("inspect reused live model");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_message_media_info_capture_preserves_server_payload() {
    let smali = r#".class public final LX/1IOE;
.super Ljava/lang/Object;

.method public static LIZIZ(LX/0BKX;Ljava/lang/String;LX/0BVO;Lcom/bytedance/im/core/proto/MessageBody;II)LX/0BVO;
    .registers 19

    iget-object v2, v4, Lcom/bytedance/im/core/proto/MessageBody;->media_info_list:Ljava/util/List;

    invoke-static {v1, v0, v2}, LX/1IOF;->LIZIZ(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v13, v0}, LX/0BVO;->setAttachments(Ljava/util/List;)V

    return-object v13
.end method
"#;

    let (patched, replacements) =
        patch_fotok_message_media_info_capture(smali).expect("patch raw media info capture");

    assert_eq!(replacements, 1);
    assert!(patched.contains("# FOTOK_MESSAGE_MEDIA_INFO_CAPTURE"));
    assert!(patched.contains(concat!(
        "invoke-static {v13, v2}, Ldev/fotok/bridge/FoTokMessageJson;",
        "->captureMediaInfo(Ljava/lang/Object;Ljava/util/List;)V"
    )));

    let (patched_again, repeated) =
        patch_fotok_message_media_info_capture(&patched).expect("repatch raw media info capture");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_deleted_message_recall_row_binds_stock_recall_labels() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;
.super Ljava/lang/Object;

.method public final Rp(LX/0BVO;ZZ)V
    .registers 11

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final ur(LX/0BVO;Ljava/lang/String;)V
    .registers 6

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;->Fr()LX/0Vzo;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final wr(LX/0BVO;ZZ)V
    .registers 11

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;->Fr()LX/0Vzo;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_deleted_message_recall_row(smali).expect("patch stock recalled-message labels");

    assert_eq!(replacements, 2);
    assert_eq!(patched.matches("# FOTOK_DELETED_MESSAGES_BIND").count(), 2);
    assert_eq!(
        patched.matches("FoTokDeletedMessages;->bindRecall").count(),
        2
    );
    assert!(patched.contains("invoke-static {v0, p1}"));
    // Two stock getter calls plus one reused call before each bind point.
    assert_eq!(patched.matches("->Fr()LX/0Vzo;").count(), 4);
    assert!(!patched.contains("->Sr()"));

    let (patched_again, repeated) = patch_fotok_deleted_message_recall_row(&patched)
        .expect("repatch stock recalled-message labels");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_deleted_message_recall_row_ignores_other_view_holders() {
    let smali = r#".class public final LX/UnrelatedRecallSlot;
.super Ljava/lang/Object;

.field private delegate:Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/viewholder/RecallMessageReusedUISlotAssem;

.method public final ur(LX/0BVO;Ljava/lang/String;)V
    .registers 6

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_deleted_message_recall_row(smali)
        .expect("ignore unrelated recalled-message view holder");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_comment_sticker_quick_save_forces_gate_across_versions() {
    let fixtures = [("45.9.3", "LX/01DI;"), ("46.2.3", "LX/01vu;")];

    for (version, lazy_holder) in fixtures {
        let smali = format!(
            r#".class public final Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;
.super Ljava/lang/Object;
.source "SourceFile"

.field public static final LIZIZ:{lazy_holder}

.method public static final LIZ()Z
    .registers 1

    const/4 v0, 0x0

    return v0
.end method

.method public static final LIZIZ()Z
    .registers 2

    sget-object v0, Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;->LIZIZ:{lazy_holder}

    invoke-interface {{v0}}, {lazy_holder}->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp$CommentStickerConsumptionConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    iget v0, v0, Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp$CommentStickerConsumptionConfig;->stickerQuickSave:I

    if-lez v0, :cond_10

    const/4 v1, 0x1

    :cond_10
    return v1
.end method

.method public static final LIZJ()Z
    .registers 1

    const/4 v0, 0x0

    return v0
.end method
"#
        );

        let (patched, replacements) =
            patch_fotok_comment_sticker_quick_save(&smali).expect("patch quick-save gate");

        assert_eq!(replacements, 1, "{version}");
        assert!(
            patched.contains("const-string v0, \"fotok.comment_sticker_quick_save\""),
            "{version}"
        );
        assert!(patched.contains("const/4 v0, 0x1"), "{version}");
        assert!(
            !patched.contains("->stickerQuickSave:I"),
            "{version} should not retain the remote experiment lookup"
        );
        assert!(
            patched.contains(".method public static final LIZ()Z"),
            "{version}"
        );
        assert!(
            patched.contains(".method public static final LIZJ()Z"),
            "{version}"
        );

        let (repatched, second_replacements) =
            patch_fotok_comment_sticker_quick_save(&patched).expect("repatch quick-save gate");
        assert_eq!(second_replacements, 0, "{version}");
        assert_eq!(repatched, patched, "{version}");
    }
}

#[test]
fn patch_fotok_comment_sticker_download_injects_both_native_rows() {
    let smali = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/tests/fixtures/comment_sticker_download/comment_long_press.smali"
    ));

    let (patched, replacements) =
        patch_fotok_comment_sticker_download(smali).expect("patch sticker download actions");

    let bridge_call = concat!(
        "Ldev/fotok/bridge/FoTokStickerDownloadMenu;->appendDownloadAction(",
        "Ljava/util/List;Ljava/lang/Object;Landroid/content/Context;",
        "Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
    );
    assert_eq!(replacements, 2);
    assert_eq!(patched.matches(bridge_call).count(), 2);
    assert_eq!(
        patched.matches("invoke-static {v5, v10, v4, v7}").count(),
        2
    );
    assert_eq!(
        patched.matches("# FOTOK_COMMENT_STICKER_DOWNLOAD").count(),
        2
    );

    let (repatched, second_replacements) =
        patch_fotok_comment_sticker_download(&patched).expect("repatch sticker download host");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_comment_sticker_download_wraps_quick_popup_content() {
    let smali = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/tests/fixtures/comment_sticker_download/comment_image_popup.smali"
    ));

    let (patched, replacements) =
        patch_fotok_comment_sticker_download(smali).expect("patch sticker quick popup");

    let bridge_call = concat!(
        "Ldev/fotok/bridge/FoTokStickerDownloadPopup;->wrap(",
        "Landroid/view/View;Landroid/content/Context;",
        "Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)",
        "Landroid/view/View;"
    );
    assert_eq!(replacements, 1);
    assert_eq!(patched.matches(bridge_call).count(), 1);
    assert!(patched.contains(
        "iget-object v0, p0, LX/17YG;->LLJJIJIL:\
Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;"
    ));
    assert!(patched.contains("invoke-static {v3, v9, v0}"));
    assert_eq!(
        patched
            .matches("# FOTOK_COMMENT_STICKER_DOWNLOAD_POPUP")
            .count(),
        1
    );
    assert_eq!(
        patched
            .matches("iput-object v3, v2, LX/0HSt;->LJIIZILJ:Landroid/view/View;")
            .count(),
        1
    );

    let (repatched, second_replacements) =
        patch_fotok_comment_sticker_download(&patched).expect("repatch sticker quick popup");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);

    let without_marker = patched.replace("    # FOTOK_COMMENT_STICKER_DOWNLOAD_POPUP\n\n", "");
    let (repackaged, repackaged_replacements) =
        patch_fotok_comment_sticker_download(&without_marker)
            .expect("recognize repackaged sticker quick popup");
    assert_eq!(repackaged_replacements, 0);
    assert_eq!(repackaged, without_marker);
}

#[test]
fn patch_fotok_comment_sticker_download_attaches_to_store_sheet() {
    let smali = r#".class public final LX/1DNw;
.super Landroid/widget/LinearLayout;

.method public final LIZ(LX/1DNv;ZLjava/lang/String;Ljava/util/Map;)V
    .registers 32

    :cond_1a9
    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_sticker_download(smali).expect("patch sticker store sheet");

    assert_eq!(replacements, 1);
    assert!(patched.contains("# FOTOK_STICKER_SHEET_DOWNLOAD"));
    assert!(patched.contains("move-object/from16 v2, p0"));
    assert!(patched.contains("move-object/from16 v3, p1"));
    assert!(patched.contains(
        "iget-object v3, v3, LX/1DNv;->LIZ:\
Lcom/ss/android/ugc/aweme/base/model/UrlModel;"
    ));
    assert!(patched.contains(
        "invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->attach(\
Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V"
    ));

    let (repatched, second_replacements) =
        patch_fotok_comment_sticker_download(&patched).expect("repatch sticker store sheet");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn patch_fotok_comment_sticker_download_migrates_markerless_store_sheet_hook() {
    let smali = r#".class public final LX/1DNw;
.super Landroid/widget/LinearLayout;

.method public final LIZ(LX/1DNv;ZLjava/lang/String;Ljava/util/Map;)V
    .registers 32

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    iget-object v3, v3, LX/1DNv;->LIZ:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->attach(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_sticker_download(smali)
        .expect("recognize markerless sticker store-sheet hook");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_comment_sticker_download_distinguishes_new_sheet_from_reassigned_class() {
    let reassigned = ".class public final LX/1DNw;\n.super Ljava/lang/Object;\n";
    assert_eq!(
        patch_fotok_comment_sticker_download(reassigned).unwrap(),
        (reassigned.into(), 0)
    );

    let smali = r#".class public final LX/17Ot;
.super Landroid/widget/LinearLayout;

.method public final LIZ(LX/17Oy;ZLjava/lang/String;Ljava/util/Map;)V
    .registers 42

    move-object/from16 v0, p0
    move-object/from16 v3, p1
    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v5
    return-void
.end method
"#;
    let (patched, replacements) = patch_fotok_comment_sticker_download(smali).unwrap();
    assert_eq!(replacements, 1);
    assert!(patched.contains(concat!(
        "iget-object v5, v3, LX/17Oy;->LIZ:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n\n",
        "    invoke-static {v0, v5}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->attachCommentSheet(",
        "Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V\n\n",
        "    invoke-static/range {p2 .. p2}, Ljava/lang/Boolean;->valueOf",
    )));
    assert_eq!(
        patch_fotok_comment_sticker_download(&patched).unwrap(),
        (patched.as_ref().into(), 0)
    );
}

#[test]
fn patch_fotok_comment_sticker_download_rejects_partial_quick_popup_hook() {
    let smali = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/tests/fixtures/comment_sticker_download/comment_image_popup.smali"
    ));
    let partial = smali.replacen(
        "    iput-object v3, v2, LX/0HSt;->LJIIZILJ:Landroid/view/View;",
        concat!(
            "    # FOTOK_COMMENT_STICKER_DOWNLOAD_POPUP\n\n",
            "    iput-object v3, v2, LX/0HSt;->LJIIZILJ:Landroid/view/View;"
        ),
        1,
    );

    let error = patch_fotok_comment_sticker_download(&partial)
        .expect_err("partial sticker quick-popup hook must fail");

    assert!(
        error
            .to_string()
            .contains("hook marker without its wrapper call")
    );
}

#[test]
fn patch_fotok_comment_sticker_download_ignores_telemetry_literals() {
    let smali = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/tests/fixtures/comment_sticker_download/telemetry.smali"
    ));

    let (patched, replacements) =
        patch_fotok_comment_sticker_download(smali).expect("inspect telemetry class");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_comment_sticker_download_rejects_partial_existing_hook() {
    let smali = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/tests/fixtures/comment_sticker_download/comment_long_press.smali"
    ));
    let partial = smali.replacen(
        "invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z",
        concat!(
            "invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z\n",
            "    invoke-static {v5, v10, v4, v7}, ",
            "Ldev/fotok/bridge/FoTokStickerDownloadMenu;->appendDownloadAction(",
            "Ljava/util/List;Ljava/lang/Object;Landroid/content/Context;",
            "Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
        ),
        1,
    );

    let error = patch_fotok_comment_sticker_download(&partial)
        .expect_err("partial sticker download hook must fail");

    assert!(error.to_string().contains("only 1 of 2 bridge calls"));
}

#[test]
fn patch_fotok_sticker_moderation_bypass_sanitizes_reused_slot_template() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;
.super Ljava/lang/Object;

.method public final vp()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;
    .registers 2

    iget-object v0, p0, Lcom/bytedance/assem/arch/reused/ReusedAssem;->LLJI:LX/18re;

    if-eqz v0, :cond_d

    iget-object v0, v0, LX/0vVC;->LL:Ljava/lang/Object;

    :goto_6
    check-cast v0, LX/0hkt;

    invoke-interface {v0}, LX/0hkt;->getContent()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_6
.end method
"#;

    let (patched, replacements) =
        patch_fotok_sticker_moderation_bypass(smali).expect("patch sticker bypass");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "FoTokStickerModerationBypass;->sanitize(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;"
        ));

    let (patched_again, repeated) =
        patch_fotok_sticker_moderation_bypass(&patched).expect("repatch sticker bypass");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_sticker_moderation_bypass_sanitizes_all_content_reads() {
    let smali = r#".class public final LX/0TA7;
.super Ljava/lang/Object;

.method public static final LIZ(LX/0hkt;)V
    .registers 2

    invoke-interface {p0}, LX/0eVV;->getContent()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object v0

    invoke-interface {p0}, LX/0hkt;->getContent()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object p0

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_sticker_moderation_bypass(smali).expect("patch sticker bypass");

    assert_eq!(replacements, 2);
    assert!(patched.contains("invoke-static/range {v0 .. v0}"));
    assert!(patched.contains("invoke-static/range {p0 .. p0}"));

    let (patched_again, repeated) =
        patch_fotok_sticker_moderation_bypass(&patched).expect("repatch sticker bypass");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_sticker_moderation_bypass_sanitizes_renderer_field_stores() {
    let smali = r#".class public final LX/0Ugg;
.super Ljava/lang/Object;

.field public LL:Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

.method public final LIZ()V
    .registers 2

    iput-object v0, p0, LX/0Ugg;->LL:Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_sticker_moderation_bypass(smali).expect("patch sticker bypass");

    assert_eq!(replacements, 1);
    assert!(patched.contains("invoke-static/range {v0 .. v0}"));
    let move_result_index = patched
        .find("move-result-object v0")
        .expect("sanitized template result");
    let store_index = patched
        .find("iput-object v0, p0, LX/0Ugg;->LL")
        .expect("renderer store");
    assert!(move_result_index < store_index);

    let (patched_again, repeated) =
        patch_fotok_sticker_moderation_bypass(&patched).expect("repatch sticker bypass");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_sticker_moderation_bypass_overrides_reused_slot_type() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;
.super Ljava/lang/Object;

.method public final Op()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;
    .registers 2

    invoke-interface {p0}, LX/0hkt;->getContent()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object v0

    return-object v0
.end method

.method public final Sp()Ljava/lang/String;
    .registers 3

    const-string v0, "a:sticker_type"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_sticker_moderation_bypass(smali).expect("patch sticker bypass");

    assert_eq!(replacements, 2);
    assert!(patched.contains("FoTokStickerModerationBypass;->visibleStickerType"));
    assert!(patched.contains(
            "StoreStickerCardReusedUISlot;->Op()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;"
        ));
    assert!(!patched.contains(
            "StoreStickerCardReusedUISlot;->vp()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;"
        ));

    let (patched_again, repeated) =
        patch_fotok_sticker_moderation_bypass(&patched).expect("repatch sticker bypass");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_sticker_moderation_bypass_targets_current_type_method() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;
.super Ljava/lang/Object;

.method public final Zp()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;
    .registers 2

    check-cast v0, LX/0hYb;

    invoke-interface {v0}, LX/0hYb;->getContent()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object v0

    return-object v0
.end method

.method public final dp()Ljava/lang/String;
    .registers 3

    const-string v0, "a:sticker_id"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final eq()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;->Zp()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    const-string v0, "a:sticker_type"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_sticker_moderation_bypass(smali).expect("patch current sticker bypass");

    assert_eq!(replacements, 2);
    assert_eq!(
        patched
            .matches("FoTokStickerModerationBypass;->visibleStickerType")
            .count(),
        1
    );
    let sticker_type_index = patched
        .find("\"a:sticker_type\"")
        .expect("sticker type marker");
    let type_override_index = patched
        .find("FoTokStickerModerationBypass;->visibleStickerType")
        .expect("sticker type override");
    assert!(sticker_type_index < type_override_index);
    assert!(patched.contains(
            "StoreStickerCardReusedUISlot;->Zp()Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;"
        ));
    assert!(!patched.contains("StoreStickerCardReusedUISlot;->vp()"));

    let (patched_again, repeated) =
        patch_fotok_sticker_moderation_bypass(&patched).expect("repatch current sticker bypass");
    assert_eq!(repeated, 0);
    assert_eq!(patched_again, patched);
}

const UNIFIED_PREVIEW_CELL: &str = r#".class public final Lcom/ss/android/ugc/aweme/im/sticker/df/stickerstore/panel/onclickdetail/unified/cells/PreviewCell;
.super Lcom/bytedance/ies/powerlist/PowerCell;

.method public final onBindItemView(LX/05ue;)V
    .registers 29

    move-object/from16 v7, p1

    check-cast v7, LX/1crf;

    iget-object v2, v7, LX/1crf;->LL:LX/0RWy;

    iget-object v1, v2, LX/0RWy;->LIZIZ:Ljava/util/List;

    return-void
.end method
"#;

const UNIFIED_ACTION_CELL: &str = r#".class public final Lcom/ss/android/ugc/aweme/im/sticker/df/stickerstore/panel/onclickdetail/unified/cells/ActionCell;
.super Lcom/bytedance/ies/powerlist/PowerCell;

.field public LLJJIJI:Landroid/widget/LinearLayout;

.method public final onBindItemView(LX/05ue;)V
    .registers 15

    iget-object v4, p0, Lcom/ss/android/ugc/aweme/im/sticker/df/stickerstore/panel/onclickdetail/unified/cells/ActionCell;->LLJJIJI:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_e0

    invoke-virtual {v4, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_e0
    return-void
.end method
"#;

#[test]
fn unified_sticker_sheet_remembers_the_bound_preview() {
    let (patched, replacements) = patch_fotok_unified_sticker_sheet_download(UNIFIED_PREVIEW_CELL)
        .expect("patch unified sticker preview cell");

    assert_eq!(replacements, 1);
    let preview_load = patched
        .find("iget-object v2, v7, LX/1crf;->LL:LX/0RWy;")
        .expect("preview load");
    let remember = patched
        .find(concat!(
            "invoke-static {v2}, Ldev/fotok/bridge/FoTokStickerSheetDownload;",
            "->rememberUnifiedPreview(LX/0RWy;)V"
        ))
        .expect("remember call");
    assert!(preview_load < remember);

    let (repatched, repeated) =
        patch_fotok_unified_sticker_sheet_download(&patched).expect("repatch preview cell");
    assert_eq!(repeated, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn unified_sticker_sheet_adds_download_after_every_button_bind() {
    let (patched, replacements) = patch_fotok_unified_sticker_sheet_download(UNIFIED_ACTION_CELL)
        .expect("patch unified sticker action cell");

    assert_eq!(replacements, 2);
    let attach_call = concat!(
        "invoke-static {v0}, Ldev/fotok/bridge/FoTokStickerSheetDownload;",
        "->attachUnified(Landroid/widget/LinearLayout;)V\n\n    return-void"
    );
    assert_eq!(patched.matches(attach_call).count(), 2);
    assert_eq!(
        patched
            .matches(concat!(
                "iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/sticker/df/stickerstore/",
                "panel/onclickdetail/unified/cells/ActionCell;->LLJJIJI:Landroid/widget/LinearLayout;"
            ))
            .count(),
        2
    );

    let (repatched, repeated) =
        patch_fotok_unified_sticker_sheet_download(&patched).expect("repatch action cell");
    assert_eq!(repeated, 0);
    assert_eq!(repatched, patched);
}

#[test]
fn unified_sticker_sheet_rejects_wide_bind_frames() {
    let wide = UNIFIED_ACTION_CELL.replace(".registers 15", ".registers 20");
    assert!(patch_fotok_unified_sticker_sheet_download(&wide).is_err());
}

#[test]
fn dynamic_feature_pipeline_only_applies_module_hooks() {
    let pipeline = PatchPipeline::dynamic_feature();
    let text_view = r#".class public final Lcom/example/Label;
.super Ljava/lang/Object;

.method public final bind(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
"#;
    let untouched = pipeline.apply(text_view).expect("apply to unrelated class");
    assert_eq!(untouched.replacements, 0);
    assert_eq!(untouched.content, text_view);

    let action = pipeline
        .apply(UNIFIED_ACTION_CELL)
        .expect("apply to sheet action cell");
    assert_eq!(action.replacements, 2);
}
