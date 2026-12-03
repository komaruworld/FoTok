use super::*;

const COMMENT_FIXTURE: &str = r#".class public final Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;
.super Lcom/bytedance/ies/foundation/fragment/BaseFragment;

.method public final gY(Ljava/util/List;)V
    .registers 6
    new-instance v3, LX/16V2;
    invoke-direct {v3}, LX/16V2;-><init>()V
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;->LLJJLIIIJLLLLLLLZ:Lcom/ss/android/ugc/aweme/comment/model/Comment;
    iput-object v0, v3, LX/16V2;->LLJJIJI:Lcom/ss/android/ugc/aweme/comment/model/Comment;
    iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;
    iput-object v3, p0, Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;->LLJJJJLIIL:LX/16V2;
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;->LLJJL:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :done
    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(LX/00IA;)V
    :done
    return-void
.end method
"#;

const MESSAGE_FIXTURE: &str = r#".class public final Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/adapter/MessageListLongPressAssem;
.super Ljava/lang/Object;

.method public final EF1(LX/1Dpp;)V
    .registers 25
    move-object v3, p1
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V
    invoke-static {v6, v5}, LX/0XEg;->LJJ(Ljava/util/List;Ljava/util/Comparator;)V
    iput-object v5, v2, LX/1Dq3;->LIZJ:Ljava/util/List;
    return-void
.end method
"#;

#[test]
fn patch_native_json_action_into_every_comment_long_press_path() {
    let (patched, replacements) =
        patch_fotok_native_json_actions(COMMENT_FIXTURE).expect("patch comment action");

    assert_eq!(replacements, 1);
    assert_eq!(patched.matches("FOTOK_COMMENT_JSON_ACTION").count(), 1);
    assert_eq!(patched.matches("appendCommentAction(").count(), 1);
    assert!(patched.contains(
        "CommentLongPressFragment;->LLJJLIIIJLLLLLLLZ:Lcom/ss/android/ugc/aweme/comment/model/Comment;"
    ));
    assert!(patched.contains("invoke-static {p1, v1, v2}"));
    assert!(patched.contains("move-result-object p1"));
    assert!(
        patched.find("appendCommentAction(").expect("action call")
            < patched
                .find("iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;")
                .expect("adapter item sink")
    );
    assert!(
        patched.find("appendCommentAction(").expect("action call")
            < patched
                .find("RecyclerView;->setAdapter")
                .expect("adapter sink")
    );

    let without_marker = patched.replace("    # FOTOK_COMMENT_JSON_ACTION\n\n", "");
    let (repatched, second_replacements) =
        patch_fotok_native_json_actions(&without_marker).expect("repatch comment action");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, without_marker);
}

#[test]
fn comment_json_action_rejects_ambiguous_or_partial_hooks() {
    let duplicate_anchor = COMMENT_FIXTURE.replace(
        "    iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;",
        concat!(
            "    iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;\n",
            "    iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;"
        ),
    );
    assert!(patch_fotok_native_json_actions(&duplicate_anchor).is_err());

    let partial = COMMENT_FIXTURE.replace(
        ".method public final gY(Ljava/util/List;)V",
        ".method public final gY(Ljava/util/List;)V\n    # FOTOK_COMMENT_JSON_ACTION",
    );
    assert!(patch_fotok_native_json_actions(&partial).is_err());
}

#[test]
fn patch_native_json_action_into_exact_message_long_press_sink() {
    let (patched, replacements) =
        patch_fotok_native_json_actions(MESSAGE_FIXTURE).expect("patch message action");

    assert_eq!(replacements, 1);
    assert_eq!(patched.matches("FOTOK_MESSAGE_JSON_ACTION").count(), 1);
    assert_eq!(patched.matches("appendMessageAction(").count(), 1);
    assert!(patched.contains("iget-object v6, v4, LX/1Dpp;->LIZ:Landroid/view/View;"));
    assert!(patched.contains("iget-object v1, v4, LX/1Dpp;->LIZIZ:LX/0BVO;"));
    assert!(
        patched.find("LX/0XEg;->LJJ").expect("sort")
            < patched.find("appendMessageAction(").expect("action call")
    );
    assert!(
        patched.find("appendMessageAction(").expect("action call")
            < patched
                .find("LX/1Dq3;->LIZJ:Ljava/util/List;")
                .expect("action sink")
    );

    let without_marker = patched.replace("    # FOTOK_MESSAGE_JSON_ACTION\n\n", "");
    let (repatched, second_replacements) =
        patch_fotok_native_json_actions(&without_marker).expect("repatch message action");
    assert_eq!(second_replacements, 0);
    assert_eq!(repatched, without_marker);
}

#[test]
fn native_json_actions_ignore_unrelated_classes_and_fail_closed_on_drift() {
    let unrelated = ".class public final LX/Unrelated;\n.super Ljava/lang/Object;\n";
    let (unchanged, replacements) =
        patch_fotok_native_json_actions(unrelated).expect("inspect unrelated class");
    assert_eq!(replacements, 0);
    assert_eq!(unchanged, unrelated);

    let missing_method = MESSAGE_FIXTURE.replace(
        ".method public final EF1(LX/1Dpp;)V",
        ".method public final changed(LX/1Dpp;)V",
    );
    assert!(patch_fotok_native_json_actions(&missing_method).is_err());

    let duplicate_sink = MESSAGE_FIXTURE.replace(
        "    iput-object v5, v2, LX/1Dq3;->LIZJ:Ljava/util/List;",
        concat!(
            "    iput-object v5, v2, LX/1Dq3;->LIZJ:Ljava/util/List;\n",
            "    iput-object v5, v2, LX/1Dq3;->LIZJ:Ljava/util/List;"
        ),
    );
    assert!(patch_fotok_native_json_actions(&duplicate_sink).is_err());
}

#[test]
fn message_long_press_offers_sticker_download_for_chat_stickers() {
    let actions = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokNativeJsonActions.smali"
    );
    let append = actions
        .split_once(".method public static appendMessageAction")
        .expect("appendMessageAction method")
        .1
        .split_once(".end method")
        .expect("appendMessageAction end")
        .0;
    let json_row = append
        .find("const-string v1, \"fotok_message_json\"")
        .expect("JSON row");
    let sticker_lookup = append
        .find("FoTokMessageJson;->stickerUrlModel(Ljava/lang/Object;)")
        .expect("sticker lookup");
    assert!(json_row < sticker_lookup);
    assert!(append.contains("const-string v1, \"fotok_message_sticker\""));
    assert!(append.contains("const-string v10, \"Скачать стикер\""));
    assert!(append.contains(
        "FoTokStickerSheetDownloadClick;-><init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V"
    ));

    let message_json = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/messages/FoTokMessageJson.smali"
    );
    let sticker_url_model = message_json
        .split_once(".method private static templateStickerUrlModel")
        .expect("templateStickerUrlModel method")
        .1
        .split_once(".end method")
        .expect("templateStickerUrlModel end")
        .0;
    for field in ["\"sticker_card\"", "\"sticker\"", "\"url_list\""] {
        assert!(sticker_url_model.contains(field), "missing {field}");
    }
    assert!(sticker_url_model.contains("LX/0BVO;->getContentPB()Lokio/ByteString;"));
    assert!(sticker_url_model.contains("\"decrypt_key\""));
    assert!(sticker_url_model.contains("FoTokMessageJson;->withUrlKey("));
    assert!(message_json.contains("const-string v2, \"%%secretKey=\""));
    let sticker_task = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadTask.smali"
    );
    assert!(sticker_task.contains("FoTokPhotoDownloader;->stripUrlKey(Ljava/lang/String;)"));
    assert!(sticker_task.contains("FoTokPhotoDownloader;->decryptForUrl(Ljava/lang/String;[B)[B"));

    // Stickers sent from the chat sticker panel carry GifContent JSON instead.
    let gif_sticker_url_model = message_json
        .split_once(".method private static gifStickerUrlModel")
        .expect("gifStickerUrlModel method")
        .1
        .split_once(".end method")
        .expect("gifStickerUrlModel end")
        .0;
    assert!(gif_sticker_url_model.contains(concat!(
        "BaseContentParserKt;->getOrParseJsonContent(LX/0BVO;Ljava/lang/Class;)",
        "Lcom/ss/android/ugc/aweme/im/message/content/BaseContent;"
    )));
    assert!(gif_sticker_url_model.contains("GifContent;->getUrl()"));
    assert!(gif_sticker_url_model.contains("GifContent;->getStaticUrl()"));
    let dispatcher = message_json
        .split_once(".method public static stickerUrlModel")
        .expect("stickerUrlModel method")
        .1
        .split_once(".end method")
        .expect("stickerUrlModel end")
        .0;
    let template_lookup = dispatcher
        .find("->templateStickerUrlModel(")
        .expect("template lookup");
    let gif_lookup = dispatcher
        .find("->gifStickerUrlModel(")
        .expect("GIF lookup");
    assert!(template_lookup < gif_lookup);

    let click = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/stickers/FoTokStickerSheetDownloadClick.smali"
    );
    assert!(click.contains(".implements Lkotlin/jvm/functions/Function1;"));
    assert!(click.contains(".method public invoke(Ljava/lang/Object;)Ljava/lang/Object;"));
}

fn native_action_method<'a>(actions: &'a str, name: &str) -> &'a str {
    actions
        .split_once(&format!(".method public static {name}"))
        .unwrap_or_else(|| panic!("{name} method"))
        .1
        .split_once(".end method")
        .unwrap_or_else(|| panic!("{name} end"))
        .0
}

#[test]
fn comment_long_press_offers_photo_and_sticker_downloads_without_stock_rows() {
    let actions = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokNativeJsonActions.smali"
    );
    let append = native_action_method(actions, "appendCommentAction");

    // Existing stock or FoTok rows suppress duplicates.
    for key in [
        "\"save_photo\"",
        "\"fotok_download_photo\"",
        "\"download_sticker\"",
        "\"copy_comment_json\"",
    ] {
        assert!(append.contains(key), "missing duplicate guard {key}");
    }
    assert!(append.contains("FoTokPhotoDownloader;->hasCommentPhotos(Ljava/lang/Object;)Z"));
    assert!(append.contains(
        "FoTokPhotoDownloadAction;-><init>(Landroid/content/Context;Ljava/lang/Object;Z)V"
    ));
    assert!(append.contains("Comment;->getStickerStruct()"));
    assert!(append.contains(
        "FoTokStickerDownloadAction;-><init>(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
    ));
    assert!(append.contains("\"Скачать фото\""));
    assert!(append.contains("\"Скачать стикер\""));
    assert!(append.contains("\"icon_arrow_down_to_line\""));
    assert!(append.contains("\"icon_doc_on_doc\""));
    assert!(!append.contains("0x7f01066e"));
    assert!(actions.contains(concat!(
        ".method private static newCommentRow(Ljava/lang/String;ILjava/lang/String;",
        "Lkotlin/jvm/functions/Function0;)LX/16VK;"
    )));
}

#[test]
fn message_long_press_offers_photo_download_for_chat_photos() {
    let actions = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokNativeJsonActions.smali"
    );
    let append = native_action_method(actions, "appendMessageAction");

    let sticker_lookup = append
        .find("FoTokMessageJson;->stickerUrlModel(Ljava/lang/Object;)")
        .expect("sticker lookup");
    let photo_lookup = append
        .find("FoTokPhotoDownloader;->hasMessagePhotos(Ljava/lang/Object;)Z")
        .expect("photo lookup");
    assert!(sticker_lookup < photo_lookup);
    assert!(append.contains("const-string v1, \"fotok_message_photo\""));
    assert!(append.contains("const-string v10, \"Скачать фото\""));
    assert!(append.contains(
        "FoTokPhotoDownloadAction;-><init>(Landroid/content/Context;Ljava/lang/Object;Z)V"
    ));
    assert!(!append.contains("0x7f01066e"));
    assert!(!append.contains("0x7f01067f"));

    let action = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloadAction.smali"
    );
    assert!(action.contains(".implements Lkotlin/jvm/functions/Function0;"));
    assert!(action.contains(".implements Lkotlin/jvm/functions/Function1;"));

    let downloader = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloader.smali"
    );
    assert!(downloader.contains("\"AES/GCM/NoPadding\""));
    assert!(downloader.contains("\"getSecretKey\""));
    assert!(downloader.contains("\"mediaUrlStruct\""));
    assert!(downloader.contains("CommentImageStruct;->getOriginUrl()"));
}
