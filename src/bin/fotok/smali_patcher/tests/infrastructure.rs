use super::*;

#[test]
fn copy_smali_overlay_overwrites_target_smali() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "smali-overlay"
    ));
    let overlay_dir = dir.join("overlay");
    let target_dir = dir.join("target");
    let overlay_bridge_dir = overlay_dir.join("dev").join("fotok").join("bridge");
    let target_bridge_dir = target_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&overlay_bridge_dir).expect("create overlay dir");
    fs::create_dir_all(&target_bridge_dir).expect("create target dir");
    fs::write(target_bridge_dir.join("FoTokUi.smali"), "old").expect("write old smali");
    fs::write(overlay_bridge_dir.join("FoTokUi.smali"), "new").expect("write overlay smali");

    let copied_files = copy_smali_overlay(&overlay_dir, &target_dir).expect("copy smali overlay");

    assert_eq!(copied_files, 1);
    assert_eq!(
        fs::read_to_string(target_bridge_dir.join("FoTokUi.smali"))
            .expect("read overwritten smali"),
        "new"
    );
}

#[test]
fn write_bridge_smali_writes_standalone_bridge_root() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "standalone-bridge"
    ));
    let bridge_dir = dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }

    write_bridge_smali(&dir).expect("write bridge smali");

    assert!(bridge_dir.join("FoTokNative.smali").is_file());
    assert!(bridge_dir.join("FoTokInitProvider.smali").is_file());
    assert!(bridge_dir.join("FoTokPlayback.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsActivity.smali").is_file());
    assert!(bridge_dir.join("FoTokLogoDrawable.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsIcon.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsIconDrawable.smali").is_file());
    let logo_drawable =
        fs::read_to_string(bridge_dir.join("FoTokLogoDrawable.smali")).expect("read logo drawable");
    assert!(logo_drawable.contains("iget v6, v2, Landroid/graphics/Rect;->left:I"));
    assert!(logo_drawable.contains("iget v7, v2, Landroid/graphics/Rect;->top:I"));
    assert!(!logo_drawable.contains("Landroid/graphics/Rect;->left()I"));
    assert!(!logo_drawable.contains("Landroid/graphics/Rect;->top()I"));
    assert!(
        bridge_dir
            .join("FoTokStickerDownloadAction.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokStickerDownloadClick.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerDownloadMenu.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerDownloader.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerDownloadPopup.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerDownloadTask.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerFormat.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerFormatClick.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerTranscoder.smali").is_file());
    assert!(bridge_dir.join("FoTokStickerAnimation.smali").is_file());
    assert!(bridge_dir.join("FoTokGifEncoder.smali").is_file());
    assert!(bridge_dir.join("FoTokGifEncoder$BitWriter.smali").is_file());
    assert!(bridge_dir.join("FoTokGifEncoder$ColorBox.smali").is_file());
    assert!(
        bridge_dir
            .join("FoTokGifEncoder$ColorPoint.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokGifEncoder$Palette.smali").is_file());
    assert!(bridge_dir.join("FoTokVideoEncoder.smali").is_file());
    assert!(
        bridge_dir
            .join("FoTokVideoEncoder$EncoderState.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokStickerSheetDownload.smali").is_file());
    for photo_class in [
        "FoTokPhotoDownloader.smali",
        "FoTokPhotoDownloader$Photo.smali",
        "FoTokPhotoDownloadAction.smali",
    ] {
        assert!(
            bridge_dir.join(photo_class).is_file(),
            "missing {photo_class}"
        );
    }
    assert!(
        bridge_dir
            .join("FoTokStickerSheetDownloadClick.smali")
            .is_file()
    );
    let sticker_sheet = fs::read_to_string(bridge_dir.join("FoTokStickerSheetDownload.smali"))
        .expect("read sticker sheet bridge");
    assert!(sticker_sheet.contains("const-string v1, \"fotok_sticker_sheet_download\""));
    assert!(sticker_sheet.contains("const-string v0, \"Скачать\""));
    assert!(sticker_sheet.contains("Landroid/view/ViewGroup;->addView(Landroid/view/View;)V"));
    assert!(sticker_sheet.contains("LX/0CrK;->LLLIIIIL:I"));
    assert!(sticker_sheet.contains("FoTokStickerSheetDownload;->copySaveStyle(LX/0CrK;LX/0CrK;)V"));

    let sticker_downloader = fs::read_to_string(bridge_dir.join("FoTokStickerDownloader.smali"))
        .expect("read sticker downloader");
    assert!(sticker_downloader.contains(
        ".method public static start(Landroid/content/Context;\
Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V"
    ));
    assert!(
        sticker_downloader.contains(
            "Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUrlList()Ljava/util/List;"
        )
    );
    assert!(!sticker_downloader.contains("CommentImageStruct"));

    let sticker_task = fs::read_to_string(bridge_dir.join("FoTokStickerDownloadTask.smali"))
        .expect("read sticker download task");
    assert!(sticker_task.contains("\"TikTok\""));
    assert!(sticker_task.contains("Sticker CDN candidate failed"));
    assert!(sticker_task.contains("FoTokStickerTranscoder;->convert"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn function_obfuscation_does_not_rename_tiktok_methods() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "tiktok-obfuscation-scope"
    ));
    let smali_dir = dir.join("smali");
    let tiktok_file = smali_dir
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("StableClass.smali");
    let original = r#".class public Lcom/ss/android/ugc/aweme/StableClass;
.super Ljava/lang/Object;

.method private stableTikTokMethod()V
    .registers 1
    return-void
.end method
"#;

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(tiktok_file.parent().expect("TikTok smali parent"))
        .expect("create TikTok smali dir");
    fs::write(&tiktok_file, original).expect("write TikTok smali");

    patch_dir_with_options_and_obfuscation(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
        "scope-test-seed",
    )
    .expect("patch with FoTok-only obfuscation");

    assert_eq!(
        fs::read_to_string(&tiktok_file).expect("read TikTok smali"),
        original
    );

    fs::remove_dir_all(dir).expect("remove temp dir");
}

#[test]
fn patch_dir_external_bridge_dex_skips_embedded_bridge_classes() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "external-bridge"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
    )
    .expect("patch temp smali dir");

    assert!(!bridge_dir.join("FoTokNative.smali").exists());
    assert!(!bridge_dir.join("FoTokSettingsActivity.smali").exists());

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_injects_comment_sticker_download_host_calls() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "comment-sticker-download"
    ));
    let host_path = dir.join("smali").join("X").join("1KOk.smali");
    let json_host_path = dir
        .join("smali")
        .join("com/ss/android/ugc/aweme/comment/longpresspanel/ui")
        .join("CommentLongPressFragment.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(host_path.parent().expect("host parent")).expect("create host dir");
    fs::write(
        &host_path,
        include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/tests/fixtures/comment_sticker_download/comment_long_press.smali"
        )),
    )
    .expect("write sticker host");
    fs::create_dir_all(json_host_path.parent().expect("json host parent"))
        .expect("create json host dir");
    fs::write(
        &json_host_path,
        concat!(
            ".class public final Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;\n",
            ".super Lcom/bytedance/ies/foundation/fragment/BaseFragment;\n\n",
            ".method public final gY(Ljava/util/List;)V\n",
            "    .registers 6\n",
            "    new-instance v3, LX/16V2;\n",
            "    invoke-direct {v3}, LX/16V2;-><init>()V\n",
            "    iput-object p1, v3, LX/16V2;->LL:Ljava/util/List;\n",
            "    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;->LLJJL:Landroidx/recyclerview/widget/RecyclerView;\n",
            "    if-eqz v0, :done\n",
            "    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(LX/00IA;)V\n",
            "    :done\n",
            "    return-void\n",
            ".end method\n"
        ),
    )
    .expect("write json host");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
    )
    .expect("patch sticker host");

    let patched = fs::read_to_string(&host_path).expect("read patched sticker host");
    let patched_json = fs::read_to_string(&json_host_path).expect("read patched json host");
    assert_eq!(patched.matches("appendDownloadAction").count(), 2);
    assert_eq!(
        patched.matches("# FOTOK_COMMENT_STICKER_DOWNLOAD").count(),
        2
    );
    assert_eq!(patched_json.matches("appendCommentAction").count(), 1);
    assert_eq!(
        patched_json.matches("# FOTOK_COMMENT_JSON_ACTION").count(),
        1
    );

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_injects_comment_sticker_download_quick_popup_call() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "comment-sticker-download-popup"
    ));
    let host_path = dir.join("smali").join("X").join("0ngS.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(host_path.parent().expect("host parent")).expect("create host dir");
    fs::write(
        &host_path,
        include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/tests/fixtures/comment_sticker_download/comment_image_popup.smali"
        )),
    )
    .expect("write sticker quick-popup host");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
    )
    .expect("patch sticker quick-popup host");

    let patched = fs::read_to_string(&host_path).expect("read patched sticker quick-popup host");
    assert_eq!(
        patched.matches("FoTokStickerDownloadPopup;->wrap").count(),
        1
    );
    assert_eq!(
        patched
            .matches("# FOTOK_COMMENT_STICKER_DOWNLOAD_POPUP")
            .count(),
        1
    );

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_summary_reports_unchanged_smali_roots() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "summary"
    ));
    let smali_dir = dir.join("smali");
    let summary_file = dir.join("summary.tsv");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: Some(summary_file.clone()),
            dynamic_feature: false,
        },
    )
    .expect("patch temp smali dir");

    let summary = fs::read_to_string(&summary_file).expect("read summary");
    assert!(summary.contains("smali\t0\n"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_patches_multiple_smali_roots_consistently() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "parallel-roots"
    ));
    let summary_file = dir.join("summary.tsv");
    let source = r#".class public final LX/FakeFooter;
.super Ljava/lang/Object;

.method public final LIZ(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
"#;

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    for index in 0..8 {
        let root = if index % 2 == 0 {
            dir.join("smali")
        } else {
            dir.join("smali_classes2")
        };
        let path = root.join("X").join(format!("FakeFooter{index}.smali"));
        fs::create_dir_all(path.parent().expect("fake footer parent"))
            .expect("create fake footer dir");
        fs::write(path, source).expect("write fake footer smali");
    }

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: Some(summary_file.clone()),
            dynamic_feature: false,
        },
    )
    .expect("patch multiple smali roots");

    let summary = fs::read_to_string(&summary_file).expect("read summary");
    assert!(summary.contains("smali\t4\n"));
    assert!(summary.contains("smali_classes2\t4\n"));
    for index in 0..8 {
        let root = if index % 2 == 0 {
            dir.join("smali")
        } else {
            dir.join("smali_classes2")
        };
        let patched = fs::read_to_string(root.join("X").join(format!("FakeFooter{index}.smali")))
            .expect("read patched fake footer");
        assert_eq!(patched.matches("FoTokVersionText;->setText").count(), 1);
    }

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}
