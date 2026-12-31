use super::*;

#[test]
fn patch_dir_removes_obsolete_bridge_features() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "stats-cleanup"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");
    let hook_dir = smali_dir
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("upvote")
        .join("api");
    let hook_path = hook_dir.join("UpvoteApi.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&bridge_dir).expect("create bridge dir");
    fs::create_dir_all(&hook_dir).expect("create hook dir");
    fs::write(
        bridge_dir.join("FoTokStats.smali"),
        ".class public Ldev/fotok/bridge/FoTokStats;\n",
    )
    .expect("write stale stats class");
    fs::write(
        bridge_dir.join("FoTokStatsClick.smali"),
        ".class public Ldev/fotok/bridge/FoTokStatsClick;\n",
    )
    .expect("write stale stats click class");
    let removed_feature_files = [
        "FoTokGameScore.smali",
        "FoTokGameScoreClick.smali",
        "FoTokIconPackApplyRunnable.smali",
        "FoTokIconPackDeleteClick.smali",
        "FoTokOfflineLimitClick.smali",
        "FoTokOfflineLimitSaveClick.smali",
        "FoTokSvgDrawable.smali",
        "FoTokTheme.smali",
        "FoTokThemeAsset.smali",
        "FoTokThemeImports.smali",
        "FoTokThemeRuntime.smali",
    ];
    for file_name in removed_feature_files {
        fs::write(
            bridge_dir.join(file_name),
            ".class public Ldev/fotok/bridge/RemovedFeature;\n",
        )
        .expect("write stale removed feature");
    }
    fs::write(
        &hook_path,
        r#".class public final Lcom/ss/android/ugc/aweme/upvote/api/UpvoteApi;
.super Ljava/lang/Object;

.method public static publishUpvote()V
    .registers 1
    const-string v0, "repost"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokStats;->track(Ljava/lang/String;)V
    return-void
.end method
"#,
    )
    .expect("write stale stats hook");

    patch_dir(&dir).expect("patch temp smali dir");

    let hook_smali = fs::read_to_string(&hook_path).expect("read hook smali");
    assert!(!hook_smali.contains("FoTokStats"));
    assert!(!bridge_dir.join("FoTokStats.smali").exists());
    assert!(!bridge_dir.join("FoTokStatsClick.smali").exists());
    for file_name in removed_feature_files {
        assert!(!bridge_dir.join(file_name).exists());
    }

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn device_info_previews_the_same_settings_that_are_copied() {
    let dir = tempfile::tempdir().unwrap();
    let smali = dir.path().join("smali");
    fs::create_dir(&smali).unwrap();
    patch_dir(dir.path()).unwrap();
    let bridge = smali.join("dev/fotok/bridge");
    let dialog = fs::read_to_string(bridge.join("FoTokDeviceInfoClick.smali")).unwrap();
    let report = fs::read_to_string(bridge.join("FoTokSettingsReport.smali")).unwrap();
    let hook = "invoke-static {v0, v1, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->append";
    assert!(report.contains("Lorg/json/JSONObject;->quote("));
    assert!(report.contains("  # changed"));
    assert_eq!(dialog.matches(hook).count(), 1);
    let (_, after) = dialog.split_once(hook).unwrap();
    let save = after
        .find("iput-object v1, p0, Ldev/fotok/bridge/FoTokDeviceInfoClick;->deviceInfo")
        .unwrap();
    let preview = after
        .find("invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage")
        .unwrap();
    assert!(save < preview);
    assert!(
        dialog.contains("iget-object v1, p0, Ldev/fotok/bridge/FoTokDeviceInfoClick;->deviceInfo")
    );
    assert!(dialog.contains("invoke-static {v3, v1}, Landroid/content/ClipData;->newPlainText"));
    for key in [
        "quick.new_profile",
        "feed.date_format",
        "comment_filter.blocked_words",
        "comment_filter.min_words",
        "ab.custom.boolean",
    ] {
        assert!(report.contains(key), "missing setting {key}");
    }
    for private_key in [
        "autostreak.sessions",
        "rss.synthetic.messages",
        "fake_streak.uid",
        "inbox.users.json",
        "font_path",
        "installer.session",
    ] {
        assert!(!report.contains(private_key), "private field {private_key}");
    }
}

#[test]
fn patch_dir_writes_git_label_to_device_info() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "git-label"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let device_info = fs::read_to_string(bridge_dir.join("FoTokDeviceInfoClick.smali"))
        .expect("read device info smali");
    assert_eq!(
        device_info.matches("FoTokSettingsReport;->append").count(),
        1
    );
    assert!(!device_info.contains(r#"\nGit: "#));
    assert!(!device_info.contains(r#"\nGIT: "#));
    assert!(!device_info.contains("__FOTOK_GIT_LABEL__"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn camera2_controls_are_hidden_from_settings() {
    let dir = tempfile::tempdir().unwrap();
    let smali = dir.path().join("smali");
    fs::create_dir(&smali).unwrap();
    patch_dir(dir.path()).unwrap();

    let bridge = smali.join("dev/fotok/bridge");
    let presets = fs::read_to_string(bridge.join("FoTokBetaFlagsUi.smali")).unwrap();
    assert!(!presets.contains("Camera2"));
    assert!(!presets.contains("fotok.quick.camera2"));
    assert!(!presets.contains(r#""camera""#));
    assert!(presets.contains("fotok.quick.upload_quality"));

    let navigation = fs::read_to_string(bridge.join("FoTokSectionClick.smali")).unwrap();
    assert!(!navigation.contains("FoTokCameraActivity;"));
    assert!(navigation.contains("FoTokSettingsActivity;"));
    let report = fs::read_to_string(bridge.join("FoTokSettingsReport.smali")).unwrap();
    assert!(!report.contains("quick.camera2"));
}

#[test]
fn patch_dir_writes_fotok_hook_tools_bridge() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "hook-tools"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let hook_tools =
        fs::read_to_string(bridge_dir.join("FoTokHookTools.smali")).expect("read hook tools smali");
    assert!(hook_tools.contains(".class public final Ldev/fotok/bridge/FoTokHookTools;"));
    assert!(hook_tools.contains(".method public static callStatic("));
    assert!(hook_tools.contains(".method public static call("));
    assert!(hook_tools.contains(".method public static getStaticField("));
    assert!(hook_tools.contains(".method public static getField("));
    assert!(hook_tools.contains(".method public static setStaticField("));
    assert!(hook_tools.contains(".method public static setField("));
    assert!(hook_tools.contains(".method public static dumpFields("));
    assert!(hook_tools.contains(".method public static dumpStaticFields("));
    assert!(hook_tools.contains(".method public static listFields("));
    assert!(hook_tools.contains(".method public static listMethods("));
    assert!(hook_tools.contains(".method public static newInstance("));
    assert!(hook_tools.contains(".method public static classForName("));

    let camera_60_fps = fs::read_to_string(bridge_dir.join("FoTokCamera60Fps.smali"))
        .expect("read camera 60 FPS bridge");
    assert!(camera_60_fps.contains(".class public final Ldev/fotok/bridge/FoTokCamera60Fps;"));
    assert!(camera_60_fps.contains("FoTokAbOverrides;->camera2Enabled()Z"));
    assert!(!camera_60_fps.contains("\"mFpsRange\""));
    assert!(camera_60_fps.contains("select(Lcom/ss/android/vesdk/VECameraSettings$CAMERA_TYPE;"));
    assert!(camera_60_fps.contains("TYPE2"));

    let recorder = fs::read_to_string(bridge_dir.join("FoTokCameraActivity.smali"))
        .expect("read Camera2 activity");
    for api in [
        "->getHighSpeedVideoFpsRangesFor(",
        "->areSizeAndRateSupported(",
        "->createConstrainedHighSpeedCaptureSession(",
        "->setVideoFrameRate(",
        "->getSampleTime()J",
    ] {
        assert!(recorder.contains(api), "missing Camera2 API {api}");
    }
    let callback = fs::read_to_string(bridge_dir.join("FoTokCameraActivity$2.smali"))
        .expect("read Camera2 session callback");
    assert!(callback.contains("->createHighSpeedRequestList("));
    assert!(callback.contains("->setRepeatingBurst("));
    let native = fs::read_to_string(bridge_dir.join("FoTokNativeCamera.smali"))
        .expect("read native Camera2 session");
    assert!(native.contains("FoTokDirectVideo;->prepare("));
    assert!(native.contains("FoTokDirectVideo;->repeat("));
    assert!(bridge_dir.join("FoTokNativeCamera$1.smali").is_file());
    assert!(!bridge_dir.join("FoTokCameraShortcut.smali").exists());
    let direct = fs::read_to_string(bridge_dir.join("FoTokDirectVideo.smali"))
        .expect("read native Camera2 recorder");
    for api in [
        "start(Ljava/lang/String;FI)V",
        "stop()V",
        "complete(Ljava/lang/String;I)V",
        "->setInputSurface(",
        "->createHighSpeedRequestList(",
    ] {
        assert!(direct.contains(api), "missing native recorder API {api}");
    }
    assert!(!direct.contains("->setAudioSource("));
    for nested in ["Mode", "VideoReport", "VideoReport$1"] {
        assert!(
            bridge_dir
                .join(format!("FoTokCameraActivity${nested}.smali"))
                .is_file()
        );
    }

    let json_menu_click = fs::read_to_string(bridge_dir.join("FoTokJsonMenuClick.smali"))
        .expect("read json menu click smali");
    assert!(json_menu_click.contains("const v1, 0x30000"));
    assert!(json_menu_click.contains("shareLargeJson"));
    assert!(json_menu_click.contains("android.intent.action.SEND"));
    assert!(
        json_menu_click.contains("Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI")
    );
    assert!(json_menu_click.contains("android.intent.extra.STREAM"));
    assert!(json_menu_click.contains("Поделиться JSON"));
    assert!(json_menu_click.contains(".catchall {:try_start .. :try_end} :catch_copy"));
    assert!(json_menu_click.contains(".implements Lkotlin/jvm/functions/Function0;"));
    assert!(json_menu_click.contains(".implements Lkotlin/jvm/functions/Function1;"));
    assert!(json_menu_click.contains(".method public invoke()Ljava/lang/Object;"));
    assert!(
        json_menu_click.contains(".method public invoke(Ljava/lang/Object;)Ljava/lang/Object;")
    );
    assert!(!json_menu_click.contains("dumpFields"));
    assert!(!json_menu_click.contains("fotok_message_json"));
    assert!(!json_menu_click.contains("fotok_menu_dump_error"));

    let native_json_actions = fs::read_to_string(bridge_dir.join("FoTokNativeJsonActions.smali"))
        .expect("read native JSON actions bridge");
    assert!(native_json_actions.contains("appendCommentAction"));
    assert!(native_json_actions.contains("appendMessageAction"));
    assert!(native_json_actions.contains("new-instance v0, LX/16VK;"));
    assert!(native_json_actions.contains("new-instance v0, LX/1Gz6;"));

    let sticker_bypass = fs::read_to_string(bridge_dir.join("FoTokStickerModerationBypass.smali"))
        .expect("read sticker moderation bypass");
    assert!(sticker_bypass.contains(".method private static isEnabled()Z"));
    assert!(sticker_bypass.contains("const/4 v0, 0x1"));
    assert!(!sticker_bypass.contains("fotok.beta.show_moderated_stickers"));
    assert!(sticker_bypass.contains("StickerCardFallbackInfoComponent;->EMPTY_FALLBACK"));
    assert!(sticker_bypass.contains("FoTokTikTokApi;->copySticker"));
    assert!(sticker_bypass.contains("FoTokTikTokYouFilter;->shouldHideStickerTemplate"));
    assert!(sticker_bypass.contains("Ljava/util/Collections;->emptyList()Ljava/util/List;"));
    assert!(sticker_bypass.contains("const v10, 0xfffc"));

    let playback =
        fs::read_to_string(bridge_dir.join("FoTokPlayback.smali")).expect("read playback bridge");
    assert!(playback.contains("fotok.playback.hold_slide_2x_lock"));
    assert!(playback.contains("overrideLongPressSpeedUpEnabled(Z)Z"));
    assert!(playback.contains("overrideLongPressSpeedUpLockDistance(I)I"));
    assert!(playback.contains("const/16 p0, 0x8c"));
    assert!(playback.contains("rememberPlaybackSpeed(F)V"));
    assert!(playback.contains("getPlaybackSpeed()F"));
    assert!(playback.contains("fotok.playback.remembered_speed"));
    assert!(playback.contains("SharedPreferences$Editor;->putFloat"));
    assert!(playback.contains("SharedPreferences;->getFloat"));

    let external_browser = fs::read_to_string(bridge_dir.join("FoTokExternalBrowser.smali"))
        .expect("read external browser bridge");
    assert!(external_browser.contains("fotok.links.open_external_directly"));
    assert!(external_browser.contains("openSparkThirdContext"));
    assert!(external_browser.contains("openStoryLink"));
    assert!(external_browser.contains("openSparkActivity"));
    assert!(external_browser.contains("sec_link_scene"));
    assert!(external_browser.contains("bio_url"));
    assert!(external_browser.contains("openSystemBrowser"));
    assert!(external_browser.contains("equalsIgnoreCase"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}
