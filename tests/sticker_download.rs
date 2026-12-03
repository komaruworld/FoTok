use std::fs;
use std::path::{Path, PathBuf};

fn bridge_path(file_name: &str) -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("android/smali/dev/fotok/bridge")
        .join(file_name)
}

#[test]
fn sticker_download_bridge_only_adds_the_download_action() {
    let menu = fs::read_to_string(bridge_path("stickers/FoTokStickerDownloadMenu.smali"))
        .expect("read menu bridge");

    assert!(menu.contains(
        "appendDownloadAction(Ljava/util/List;Ljava/lang/Object;Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
    ));
    assert!(menu.contains("Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;"));
    assert!(menu.contains("Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;"));
    assert!(menu.contains("\"save_sticker\""));
    assert!(menu.contains("\"unsave_sticker\""));
    assert!(menu.contains("\"download_sticker\""));
    assert!(menu.contains("\"Скачать стикер\""));
    assert!(menu.contains(
        "FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;"
    ));
    assert!(menu.contains(
        "FoTokStickerDownloadAction;-><init>(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
    ));
    assert!(!menu.contains("LX/16VK;"));
    assert!(!menu.contains("LX/0ny9;"));
    assert!(!menu.contains("copy_comment_json"));
    assert!(!menu.contains("FoTokJsonMenuClick"));
}

#[test]
fn comment_json_action_is_native_and_uses_stable_api_contracts() {
    let click = fs::read_to_string(bridge_path("diagnostics/FoTokJsonMenuClick.smali"))
        .expect("read JSON action");
    let json = fs::read_to_string(bridge_path("messages/FoTokMessageJson.smali"))
        .expect("read JSON serializer");
    let legacy_menu = fs::read_to_string(bridge_path("diagnostics/FoTokJsonMenu.smali"))
        .expect("read legacy JSON menu");
    let version_text = fs::read_to_string(bridge_path("settings/FoTokVersionText.smali"))
        .expect("read text hook bridge");
    let native_actions =
        fs::read_to_string(bridge_path("diagnostics/FoTokNativeJsonActions.smali"))
            .expect("read native JSON actions");

    assert!(click.contains(".implements Lkotlin/jvm/functions/Function0;"));
    assert!(click.contains(".implements Lkotlin/jvm/functions/Function1;"));
    assert!(click.contains(".method public invoke()Ljava/lang/Object;"));
    assert!(click.contains(".method public invoke(Ljava/lang/Object;)Ljava/lang/Object;"));
    assert!(click.contains("->target:Ljava/lang/Object;"));
    assert!(click.contains("instance-of v1, v0, Lcom/ss/android/ugc/aweme/comment/model/Comment;"));
    assert!(click.contains("instance-of v1, v0, LX/0BVO;"));

    assert!(native_actions.contains("appendCommentAction"));
    assert!(native_actions.contains("Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V"));
    assert!(native_actions.contains("new-instance v0, LX/16VK;"));
    assert!(native_actions.contains("LX/16VK;->LJ:Lkotlin/jvm/functions/Function0;"));
    assert!(native_actions.contains("appendMessageAction"));
    assert!(native_actions.contains("new-instance v0, LX/1Gz6;"));
    assert!(native_actions.contains("LX/1Dpc;->COPY:LX/1Dpc;"));
    assert!(native_actions.contains("LX/1Gyz;->PRIMARY:LX/1Gyz;"));
    assert!(native_actions.contains("LX/1Gqu;-><init>(Ljava/lang/String;)V"));
    assert!(
        native_actions
            .contains("FoTokJsonMenuClick;-><init>(Landroid/content/Context;Ljava/lang/Object;)V")
    );
    assert_eq!(native_actions.matches("\"Скопировать JSON\"").count(), 2);

    for marker in [
        "\"fotok.comment.v1\"",
        "\"fotok.im_message.v1\"",
        "\"created_at_seconds\"",
        "\"created_at_ms\"",
        "\"author\"",
        "\"stats\"",
        "\"viewer_state\"",
        "\"reply_to\"",
        "\"content\"",
        "\"content_pb\"",
        "\"payload\"",
        "\"reference_info\"",
        "\"referenced_message_id\"",
        "\"referenced_message_status\"",
        "\"root_message_conv_index\"",
        "\"media_info_list\"",
        "\"url_info_list\"",
        "\"display_type\"",
        "\"video_model\"",
        "\"attachments\"",
    ] {
        assert!(
            json.contains(marker),
            "missing JSON contract marker {marker}"
        );
    }
    assert!(json.contains("Lorg/json/JSONObject;->NULL:Ljava/lang/Object;"));
    assert!(json.contains("Ljava/lang/String;->valueOf(J)Ljava/lang/String;"));
    assert!(json.contains("Comment;->getCid()Ljava/lang/String;"));
    assert!(json.contains("Comment;->getStickerStruct()"));
    assert!(json.contains("CommentStickerStruct;->getAnimatedUrl()"));
    assert!(json.contains("UrlModel;->getUrlList()Ljava/util/List;"));
    assert!(json.contains("instance-of v0, p0, LX/0BVO;"));
    assert!(json.contains("LX/0BVO;->getConversationId()Ljava/lang/String;"));
    assert!(json.contains("LX/0BVO;->getContentPB()Lokio/ByteString;"));
    assert!(json.contains(concat!(
        "LX/0BVO;->getReferenceInfo()",
        "Lcom/bytedance/im/core/proto/ReferenceInfo;"
    )));
    assert!(json.contains(concat!(
        "Lcom/bytedance/im/core/proto/ReferenceInfo;",
        "->fallback_text:Ljava/lang/String;"
    )));
    assert!(json.contains(concat!(
        "Lcom/bytedance/im/core/proto/MediaInfo;",
        "->url_info_list:Ljava/util/List;"
    )));
    assert!(json.contains(concat!(
        "Lcom/bytedance/im/core/proto/MediaURLStruct;",
        "->url_list:Ljava/util/List;"
    )));
    assert!(json.contains(".method public static captureMediaInfo"));
    for reference_field in [
        "referenced_message_id:Ljava/lang/Long;",
        "sender:Ljava/lang/Long;",
        "ref_message_type:Ljava/lang/Long;",
        "referenced_message_status:LX/0CXw;",
        "referenced_message_scene:Ljava/lang/String;",
        "hint:Ljava/lang/String;",
        "fallback_text:Ljava/lang/String;",
        "root_message_id:Ljava/lang/Long;",
        "root_message_conv_index:Ljava/lang/Long;",
    ] {
        assert!(
            json.contains(&format!(
                "Lcom/bytedance/im/core/proto/ReferenceInfo;->{reference_field}"
            )),
            "missing reference field {reference_field}"
        );
    }
    for media_field in [
        "display_type:Ljava/lang/String;",
        "url_list:Ljava/util/List;",
        "video_model:Ljava/lang/String;",
        "width:Ljava/lang/Integer;",
        "height:Ljava/lang/Integer;",
        "duration:Ljava/lang/Long;",
        "size:Ljava/lang/Long;",
        "name:Ljava/lang/String;",
        "codec:Ljava/lang/String;",
    ] {
        assert!(
            json.contains(&format!(
                "Lcom/bytedance/im/core/proto/MediaURLStruct;->{media_field}"
            )),
            "missing media URL field {media_field}"
        );
    }
    for media_info_field in [
        "id:Ljava/lang/String;",
        "type:LX/1ILZ;",
        "decrypt_key:Ljava/lang/String;",
        "url_info_list:Ljava/util/List;",
    ] {
        assert!(
            json.contains(&format!(
                "Lcom/bytedance/im/core/proto/MediaInfo;->{media_info_field}"
            )),
            "missing media info field {media_info_field}"
        );
    }
    assert!(json.contains("const-string v0, \"X.1I3c\""));
    assert!(json.contains("Lcom/squareup/wire/ProtoAdapter;->decode(Lokio/ByteString;)"));
    for sticker_marker in [
        "\"sticker_id\"",
        "\"image_id\"",
        "\"display_name\"",
        "\"urls\"",
        "\"width\"",
        "\"height\"",
        "\"decrypt_key\"",
        "\"variant\"",
        "\"tenor_id\"",
        "\"size_bytes\"",
        "\"base64\"",
    ] {
        assert!(
            json.contains(sticker_marker),
            "missing sticker payload marker {sticker_marker}"
        );
    }
    assert!(!json.contains("raw_gson"));
    assert!(!json.contains("\"class\""));
    assert!(!json.contains("dumpFields"));

    assert!(!version_text.contains("FoTokJsonMenu;->attachToActionText"));
    assert!(!legacy_menu.contains("fotok_json_action_row"));
    assert!(!legacy_menu.contains("new-instance v3, Landroid/widget/LinearLayout;"));
    assert!(!legacy_menu.contains("const/16 v4, 0x38"));
}

#[test]
fn sticker_download_bridge_exports_the_selected_real_media_format() {
    let action = fs::read_to_string(bridge_path("stickers/FoTokStickerDownloadAction.smali"))
        .expect("read action bridge");
    let downloader = fs::read_to_string(bridge_path("stickers/FoTokStickerDownloader.smali"))
        .expect("read downloader bridge");
    let task = fs::read_to_string(bridge_path("stickers/FoTokStickerDownloadTask.smali"))
        .expect("read task bridge");
    let format = fs::read_to_string(bridge_path("stickers/FoTokStickerFormat.smali"))
        .expect("read sticker format bridge");
    let format_click = fs::read_to_string(bridge_path("stickers/FoTokStickerFormatClick.smali"))
        .expect("read sticker format click bridge");
    let transcoder = fs::read_to_string(bridge_path("stickers/FoTokStickerTranscoder.smali"))
        .expect("read sticker transcoder bridge");
    let animation = fs::read_to_string(bridge_path("stickers/FoTokStickerAnimation.smali"))
        .expect("read sticker animation bridge");
    let gif_encoder = fs::read_to_string(bridge_path("stickers/FoTokGifEncoder.smali"))
        .expect("read GIF encoder bridge");
    let gif_palette = fs::read_to_string(bridge_path("stickers/FoTokGifEncoder$Palette.smali"))
        .expect("read GIF adaptive palette bridge");
    let gif_color_box = fs::read_to_string(bridge_path("stickers/FoTokGifEncoder$ColorBox.smali"))
        .expect("read GIF color box bridge");
    let gif_color_point =
        fs::read_to_string(bridge_path("stickers/FoTokGifEncoder$ColorPoint.smali"))
            .expect("read GIF color point bridge");
    let video_encoder = fs::read_to_string(bridge_path("stickers/FoTokVideoEncoder.smali"))
        .expect("read video encoder bridge");

    assert!(action.contains(".implements Lkotlin/jvm/functions/Function0;"));
    assert!(action.contains("->comment:Lcom/ss/android/ugc/aweme/comment/model/Comment;"));
    assert!(action.contains(
        "FoTokStickerDownloader;->start(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/comment/model/Comment;)V"
    ));
    assert!(downloader.contains(
        ".method public static start(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V"
    ));
    assert!(downloader.contains(
        ".method public static start(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V"
    ));
    assert!(downloader.contains("Comment;->getStickerStruct()"));
    assert!(!downloader.contains("Comment;->getImageList()Ljava/util/List;"));
    assert!(!downloader.contains("CommentImageStruct"));
    assert!(downloader.contains("UrlModel;->getUrlList()Ljava/util/List;"));
    assert!(downloader.contains("->highResolutionUrl:"));
    assert!(downloader.contains("->midResolutionUrl:"));
    assert!(downloader.contains("->lowResolutionUrl:"));
    assert!(downloader.contains("FoTokStickerDownloadTask;-><init>"));
    assert!(task.contains("\"TikTok\""));
    assert!(!task.contains("\"Accept\""));
    assert!(task.contains("Sticker CDN candidate failed"));
    assert!(task.contains("Sticker exceeds the 32 MiB safety limit"));
    assert!(
        task.contains(
            "FoTokStickerTranscoder;->convert(Landroid/content/Context;[B)Ljava/io/File;"
        )
    );
    assert!(task.contains("FoTokStickerTranscoder;->formatOf"));
    assert!(task.contains("\"is_pending\""));
    assert!(task.contains("MediaStore did not publish the sticker"));
    assert!(task.contains("Ldev/fotok/bridge/FoTokFont;->toast"));

    assert!(format.contains("\"fotok.sticker.download_format\""));
    assert!(format.contains("\"fotok.sticker.animated_format\""));
    assert!(format.contains("\"fotok.sticker.static_format\""));
    assert!(format.contains("\"image/png\""));
    assert!(format.contains("\"image/jpeg\""));
    assert!(format.contains("\"Movies/FoTok/Stickers\""));
    assert!(format.contains("\"Pictures/FoTok/Stickers\""));
    assert!(format.contains("Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI"));
    assert!(format.contains("Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI"));
    assert!(format_click.contains("\".gif\""));
    assert!(format_click.contains("\".mp4\""));
    assert!(format_click.contains("\".webm\""));
    assert!(format_click.contains("\".png\""));
    assert!(format_click.contains("\".jpg\""));
    assert!(format_click.contains("\".jpeg\""));
    assert!(format_click.contains("\"\\u0421\\u0442\\u0430\\u0442"));
    assert!(format_click.contains("\"\\u0410\\u043d\\u0438\\u043c"));
    assert!(format_click.contains("setSingleChoiceItems"));

    assert!(transcoder.contains("FoTokStickerAnimation;->frameCount()I"));
    assert!(
        transcoder.contains(
            "FoTokStickerFormat;->selected(Landroid/content/Context;Z)Ljava/lang/String;"
        )
    );
    assert!(transcoder.contains("FoTokGifEncoder;-><init>"));
    assert!(transcoder.contains("FoTokVideoEncoder;->write"));
    assert!(transcoder.contains("Landroid/graphics/Bitmap$CompressFormat;->PNG"));
    assert!(transcoder.contains("Landroid/graphics/Bitmap$CompressFormat;->JPEG"));
    assert!(animation.contains("com.facebook.animated.gif.GifImage"));
    assert!(animation.contains("com.facebook.animated.webp.WebPImage"));
    assert!(animation.contains("\"renderFrame\""));
    assert!(gif_encoder.contains("\"GIF89a\""));
    assert!(gif_encoder.contains("\"NETSCAPE2.0\""));
    assert!(gif_encoder.contains("FoTokGifEncoder$Palette;->create"));
    assert!(gif_encoder.contains("const/16 v0, 0x87"));
    assert!(gif_palette.contains("FoTokGifEncoder$ColorBox;->split"));
    assert!(gif_palette.contains("->distribute([I[III)V"));
    assert!(gif_color_box.contains(".method public averageColor()I"));
    assert!(gif_color_point.contains(".method public channel(I)I"));
    assert!(video_encoder.contains("\"video/avc\""));
    assert!(video_encoder.contains("\"video/x-vnd.on2.vp8\""));
    assert!(video_encoder.contains("Landroid/media/MediaCodec;->createEncoderByType"));
    assert!(video_encoder.contains("Landroid/media/MediaMuxer;->writeSampleData"));
    assert!(video_encoder.contains("Video encoder timed out while draining output"));
    assert!(
        video_encoder
            .contains("queueEndOfStream(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;")
    );
}

#[test]
fn sticker_detail_sheet_adds_a_third_stock_button_after_save() {
    let sheet = fs::read_to_string(bridge_path("stickers/FoTokStickerSheetDownload.smali"))
        .expect("read sticker sheet bridge");
    let click = fs::read_to_string(bridge_path("stickers/FoTokStickerSheetDownloadClick.smali"))
        .expect("read sticker sheet click bridge");

    let download_signature = "(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V";
    for (entry, save_button, layout) in [
        ("attach", "0x7f0a7204", "0x7f0d0373"),
        ("attachCommentSheet", "0x7f0a71c1", "0x7f0d035f"),
    ] {
        let (_, definition) = sheet
            .split_once(&format!(
                ".method public static {entry}{download_signature}"
            ))
            .expect("sticker sheet download entry");
        let (body, _) = definition.split_once(".end method").expect("end of entry");
        assert!(body.contains(&format!("const v0, {save_button}")));
        assert!(body.contains(&format!("const v1, {layout}")));
        assert!(body.contains("invoke-static {p0, p1, v0, v1}"));
    }
    assert!(sheet.contains("invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)"));
    assert!(
        sheet.contains("invoke-virtual {v4, p3, v0, v6}, Landroid/view/LayoutInflater;->inflate")
    );
    assert!(sheet.contains("Landroid/view/View;->getParent()Landroid/view/ViewParent;"));
    assert!(sheet.contains("Landroid/view/View;->getId()I"));
    assert!(sheet.contains("const-string v1, \"fotok_sticker_sheet_download\""));
    assert!(sheet.contains("Landroid/view/ViewGroup;->addView(Landroid/view/View;)V"));
    assert!(sheet.contains("LX/0CrK;->LLLIIIIL:I"));
    for stale_id in ["0x7f0a1d34", "0x7f0d03a7", "0x7f0a6c45", "->LLJJL:I"] {
        assert!(
            !sheet.contains(stale_id),
            "stale sticker sheet reference {stale_id}"
        );
    }
    assert!(sheet.contains("FoTokStickerSheetDownload;->copySaveStyle(LX/0CrK;LX/0CrK;)V"));
    assert!(sheet.contains("Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable"));
    assert!(sheet.contains("Landroid/view/View;->getBackgroundTintList()"));
    assert!(sheet.contains("const-string v0, \"Скачать\""));
    assert!(sheet.contains("FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;"));
    assert!(click.contains(
        "FoTokStickerDownloader;->start(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V"
    ));
}

#[test]
fn sticker_download_quick_popup_matches_stock_styling_and_preserves_fallback() {
    let click = fs::read_to_string(bridge_path("stickers/FoTokStickerDownloadClick.smali"))
        .expect("read sticker download click bridge");
    let popup = fs::read_to_string(bridge_path("stickers/FoTokStickerDownloadPopup.smali"))
        .expect("read sticker download popup bridge");

    assert!(popup.contains("\"Скачать стикер\""));
    assert!(popup.contains(
        "FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;"
    ));
    assert!(popup.contains("const-string v4, \"icon_arrow_down_to_line\""));
    assert!(!popup.contains("0x7f01067f"));
    assert!(popup.contains("Lcom/bytedance/tux/input/TuxTextView;-><init>"));
    assert!(popup.contains("Lcom/bytedance/tux/drawable/TuxIconDrawable;-><init>"));
    assert!(popup.contains("Ldev/fotok/bridge/FoTokStickerDownloadClick;-><init>"));
    assert!(popup.contains("Sticker quick popup download action prepared"));
    assert!(popup.contains("const/high16 v8, 0x41600000    # 14.0f"));
    assert!(popup.contains("Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V"));
    assert!(popup.contains("Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V"));
    assert!(
        popup.contains("iput v8, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I")
    );

    let download_row_add = popup
        .find(
            "invoke-virtual {v0, v2}, \
Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V",
        )
        .expect("download row add");
    let stock_row_add = popup
        .find(
            "invoke-virtual {v0, p0, v1}, \
Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V",
        )
        .expect("stock row add");
    assert!(
        download_row_add < stock_row_add,
        "the stock row must remain unattached until all fallible popup setup is complete"
    );

    assert!(click.contains(".implements Landroid/view/View$OnClickListener;"));
    assert!(click.contains(
        "FoTokStickerDownloader;->start(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V"
    ));
}

#[test]
fn unified_sticker_sheet_download_uses_the_remembered_preview() {
    let sheet = fs::read_to_string(bridge_path("stickers/FoTokStickerSheetDownload.smali"))
        .expect("read sticker sheet bridge");
    let click = fs::read_to_string(bridge_path("stickers/FoTokStickerSheetDownloadClick.smali"))
        .expect("read sticker sheet click bridge");

    assert!(sheet.contains(".method public static rememberUnifiedPreview(LX/0RWy;)V"));
    assert!(sheet.contains("LX/0RWy;->LIZIZ:Ljava/util/List;"));
    assert!(sheet.contains(".method public static attachUnified(Landroid/widget/LinearLayout;)V"));
    assert!(sheet.contains("LX/0CrK;->setButtonVariant(I)V"));
    assert!(sheet.contains("const-string v1, \"fotok_sticker_sheet_download\""));
    assert!(click.contains("FoTokStickerSheetDownload;->currentUnifiedPreview()"));
}
