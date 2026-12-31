use super::*;

#[test]
fn network_logcat_defaults_to_disabled() {
    let smart_ui = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartUi.smali"
    ));
    let toggle_row = smart_ui
        .split_once(".method private static httpLogToggleRow")
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find HTTP log toggle row");
    assert!(toggle_row.contains("const/4 v4, 0x0"));
    assert!(!toggle_row.contains("const/4 v4, 0x1"));

    let http_logger = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/diagnostics/FoTokHttpLogger.smali"
    ));
    let is_enabled = http_logger
        .split_once(".method public static isEnabled()Z")
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find HTTP logger state method");
    let persisted_default = is_enabled
        .split_once(r#"const-string v1, "fotok.http_log.enabled""#)
        .map(|(_, content)| content)
        .expect("find HTTP logger preference");
    assert!(persisted_default.contains("const/4 v2, 0x0"));
    assert!(!persisted_default.contains("const/4 v2, 0x1"));
}

#[test]
fn comment_time_menu_exposes_presets_and_localized_custom_template() {
    let comment_time = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/comments/FoTokCommentTime.smali"
    ));
    assert!(comment_time.contains("fotok.comment_time.mode"));
    assert!(comment_time.contains("fotok.comment_time.previous_year_date"));
    assert!(comment_time.contains("fotok.comment_time.template"));
    assert!(comment_time.contains("{d} {h} {m} {s}"));
    assert!(comment_time.contains("Крупнейшая часть · 2д"));
    assert!(comment_time.contains("Две части · 2д 4ч"));
    assert!(comment_time.contains("Все ненулевые · 2д 4ч 7м 12с"));
    assert!(comment_time.contains("Дата · 27.07.2026"));
    assert!(comment_time.contains("Свой шаблон"));
    assert!(comment_time.contains("{date} {ago}"));
    assert!(comment_time.contains("const-string v2, \"год\""));
    assert!(comment_time.contains("const-string v3, \"天\""));

    let section_ui = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/settings/FoTokSectionUi.smali"
    ));
    assert!(section_ui.contains("new-instance v4, Ldev/fotok/bridge/FoTokCommentTimeClick;"));
    assert!(section_ui.contains("fotok.comment_time.previous_year_date"));

    let comment_time_click = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/comments/FoTokCommentTimeClick.smali"
    ));
    assert!(
        comment_time_click
            .contains(".method public onClick(Landroid/view/View;)V\n    .registers 7")
    );
    assert!(comment_time_click.contains(
        "invoke-virtual {v3, v1, v2, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems"
    ));

    let custom_save = include_str!(concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/android/smali/dev/fotok/bridge/comments/FoTokCommentTimeCustomSaveClick.smali"
    ));
    assert!(custom_save.contains("FoTokCommentTime;->saveTemplate"));
    assert!(custom_save.contains("FoTokCommentTime;->saveMode"));
}

#[test]
fn patch_dir_writes_fotok_settings_bridge_classes() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "settings-bridge"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");
    let secondary_bridge_dir = dir
        .join("smali_classes8")
        .join("dev")
        .join("fotok")
        .join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&bridge_dir).expect("create temp bridge dir");
    fs::create_dir_all(&secondary_bridge_dir).expect("create secondary temp bridge dir");
    fs::write(
        bridge_dir.join("FoTokStats.smali"),
        ".class public LFoTokStats;\n",
    )
    .expect("write stale stats class");
    fs::write(
        secondary_bridge_dir.join("FoTokStatsClick.smali"),
        ".class public LFoTokStatsClick;\n",
    )
    .expect("write secondary stale stats class");
    fs::write(
        secondary_bridge_dir.join("FoTokVersionText.smali"),
        ".class public LFoTokVersionText;\n",
    )
    .expect("write secondary stale bridge class");
    fs::write(
        bridge_dir.join("FoTokSettingsSaveClick.smali"),
        ".class public LFoTokSettingsSaveClick;\n",
    )
    .expect("write stale settings save class");
    fs::write(
        bridge_dir.join("FoTokGeckoFallback.smali"),
        ".class public LFoTokGeckoFallback;\n",
    )
    .expect("write stale Gecko fallback class");
    fs::write(
        secondary_bridge_dir.join("FoTokGeckoFallback.smali"),
        ".class public LFoTokGeckoFallback;\n",
    )
    .expect("write secondary stale Gecko fallback class");

    patch_dir(&dir).expect("patch temp smali dir");

    assert!(bridge_dir.join("FoTokSettingsActivity.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsHook.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsCellState.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsAction.smali").is_file());
    assert!(bridge_dir.join("FoTokSettingsLauncher.smali").is_file());
    assert!(bridge_dir.join("FoTokSupportGroupHook.smali").is_file());
    assert!(FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains("rewriteTitle4582"));
    assert!(FOTOK_SUPPORT_GROUP_HOOK_SMALI.contains("highlightStyle4582"));
    assert!(bridge_dir.join("FoTokActivityFinishClick.smali").is_file());
    assert!(bridge_dir.join("FoTokToastClick.smali").is_file());
    assert!(bridge_dir.join("FoTokToggleClick.smali").is_file());
    assert!(bridge_dir.join("FoTokOfflineLimits.smali").is_file());
    assert!(!bridge_dir.join("FoTokOfflineLimitClick.smali").exists());
    assert!(!bridge_dir.join("FoTokOfflineLimitSaveClick.smali").exists());
    assert!(bridge_dir.join("FoTokUi.smali").is_file());
    assert!(bridge_dir.join("FoTokFooterClick.smali").is_file());
    assert!(bridge_dir.join("FoTokBoolToggle.smali").is_file());
    assert!(bridge_dir.join("FoTokCountOverride.smali").is_file());
    assert!(bridge_dir.join("FoTokCommentFilter.smali").is_file());
    assert!(
        bridge_dir
            .join("FoTokCommentFilterMenuClick.smali")
            .is_file()
    );
    assert!(
        bridge_dir
            .join("FoTokCommentFilterTextWatcher.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokCommentFilterUi.smali").is_file());
    assert!(bridge_dir.join("FoTokCommentTime.smali").is_file());
    assert!(bridge_dir.join("FoTokCommentTimeClick.smali").is_file());
    assert!(
        bridge_dir
            .join("FoTokCommentTimeCustomSaveClick.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokFeedFilter.smali").is_file());
    assert!(bridge_dir.join("FoTokTikTokYouFilter.smali").is_file());
    assert!(bridge_dir.join("FoTokMediaLongPressMenu.smali").is_file());
    assert!(bridge_dir.join("FoTokMediaShareActions.smali").is_file());
    assert!(bridge_dir.join("FoTokGroups.smali").is_file());
    assert!(bridge_dir.join("FoTokRegion.smali").is_file());
    assert!(bridge_dir.join("FoTokRegionTextWatcher.smali").is_file());
    assert!(bridge_dir.join("FoTokStreakAuto.smali").is_file());
    assert!(bridge_dir.join("FoTokStreakStickerId.smali").is_file());
    let streak_auto = fs::read_to_string(bridge_dir.join("FoTokStreakAuto.smali"))
        .expect("read streak auto bridge");
    let tiktok_api = fs::read_to_string(bridge_dir.join("FoTokTikTokApi.smali"))
        .expect("read TikTok API bridge");
    assert!(streak_auto.contains("FoTokTikTokApi;->loadStreak("));
    assert!(streak_auto.contains("FoTokTikTokApi;->getStreakStatus("));
    assert!(tiktok_api.contains("IStreakService;->I(Ljava/lang/String;Z)"));
    assert!(tiktok_api.contains(
        "IStreakService;->F(Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;)LX/0IXR;"
    ));
    assert!(streak_auto.contains("LX/0IXR;->SECONDARY_ACTIVE:LX/0IXR;"));
    assert!(!streak_auto.contains("IStreakService;->LJJJ(Ljava/lang/String;Z)Z"));
    assert!(tiktok_api.contains("LX/0Bhz;->LIZ()"));
    assert!(
        bridge_dir
            .join("FoTokStreakAutoSendRunnable.smali")
            .is_file()
    );
    let streak_sender = fs::read_to_string(bridge_dir.join("FoTokStreakAutoSendRunnable.smali"))
        .expect("read streak sender bridge");
    assert!(streak_sender.contains("FoTokTikTokApi;->sendStreakSticker("));
    assert!(tiktok_api.contains("LX/1Hpg;->LIZ()LX/1DR1;"));
    assert!(tiktok_api.contains("LX/1DR1;->LIZ()V"));
    assert!(bridge_dir.join("FoTokStreakScanRunnable.smali").is_file());
    assert!(bridge_dir.join("FoTokStreakScheduler.smali").is_file());
    assert!(bridge_dir.join("FoTokRssPrefs.smali").is_file());
    assert!(bridge_dir.join("FoTokRssFeed.smali").is_file());
    assert!(bridge_dir.join("FoTokRssPerson.smali").is_file());
    assert!(bridge_dir.join("FoTokRssUiClick.smali").is_file());
    assert!(bridge_dir.join("FoTokRssSaveClick.smali").is_file());
    assert!(bridge_dir.join("FoTokRssCheckClick.smali").is_file());
    assert!(bridge_dir.join("FoTokRssScheduler.smali").is_file());
    assert!(bridge_dir.join("FoTokRssPollRunnable.smali").is_file());
    assert!(bridge_dir.join("FoTokRssFetcher.smali").is_file());
    assert!(
        bridge_dir
            .join("FoTokRssConversationBridge.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokRssInboxBridge.smali").is_file());
    assert!(bridge_dir.join("FoTokRssInboxUiBridge.smali").is_file());
    assert!(bridge_dir.join("FoTokRssInboxView.smali").is_file());
    assert!(bridge_dir.join("FoTokRssUnreadState.smali").is_file());
    assert!(bridge_dir.join("FoTokRssFakeMsgProtocol.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartClick.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartRunClick.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartDispatcher.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartDispatcher$1.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartDispatcher$2.smali").is_file());
    assert!(bridge_dir.join("FoTokCopyUidAction.smali").is_file());
    assert!(bridge_dir.join("FoTokCopyUidType.smali").is_file());
    assert!(bridge_dir.join("FoTokCopyUidClick.smali").is_file());
    assert!(bridge_dir.join("FoTokVersionText.smali").is_file());
    assert!(bridge_dir.join("FoTokViewInspector.smali").is_file());
    assert!(bridge_dir.join("FoTokViewInspectorTouch.smali").is_file());
    assert!(
        bridge_dir
            .join("FoTokViewInspectorCallbacks.smali")
            .is_file()
    );
    assert!(
        bridge_dir
            .join("FoTokViewInspectorWindowCallback.smali")
            .is_file()
    );
    assert!(
        bridge_dir
            .join("FoTokViewInspectorInstallRunnable.smali")
            .is_file()
    );
    assert!(bridge_dir.join("FoTokAvatarDownload.smali").is_file());
    assert!(bridge_dir.join("FoTokAvatarAttachRunnable.smali").is_file());
    assert!(bridge_dir.join("FoTokAvatarDownloadClick.smali").is_file());
    assert!(!bridge_dir.join("FoTokStats.smali").exists());
    assert!(!bridge_dir.join("FoTokStatsClick.smali").exists());
    assert!(!bridge_dir.join("FoTokSettingsSaveClick.smali").exists());
    assert!(!bridge_dir.join("FoTokGeckoFallback.smali").exists());
    assert!(!secondary_bridge_dir.join("FoTokStatsClick.smali").exists());
    assert!(!secondary_bridge_dir.join("FoTokVersionText.smali").exists());
    assert!(
        !secondary_bridge_dir
            .join("FoTokGeckoFallback.smali")
            .exists()
    );

    let settings_hook =
        fs::read_to_string(bridge_dir.join("FoTokSettingsHook.smali")).expect("read hook");
    assert!(
        settings_hook.contains(
            "com.ss.android.ugc.aweme.setting.ui.rvmpcompose.group.support.SupportGroupVM"
        )
    );

    let rss_ui_click =
        fs::read_to_string(bridge_dir.join("FoTokRssUiClick.smali")).expect("read RSS UI click");
    assert!(rss_ui_click.contains("fotok.rss.urls"));
    assert!(rss_ui_click.contains("fotok.rss.person.username"));
    assert!(rss_ui_click.contains("FoTokRssSaveClick"));

    let rss_check_click = fs::read_to_string(bridge_dir.join("FoTokRssCheckClick.smali"))
        .expect("read RSS check click");
    assert!(rss_check_click.contains("FoTokRssScheduler;->checkNow"));

    let copy_uid_action = fs::read_to_string(bridge_dir.join("FoTokCopyUidAction.smali"))
        .expect("read copy UID action");
    assert!(copy_uid_action.contains(".super LX/1MlT;"));
    assert!(copy_uid_action.contains("BaseContact;->getUid()Ljava/lang/String;"));
    assert!(copy_uid_action.contains("FoTokTikTokApi;->createCopyUidAction("));
    assert!(tiktok_api.contains("LX/0nk1;-><init>(LX/0nOL;IILjava/lang/String;"));
    assert!(copy_uid_action.contains("FoTokCopyUidClick;-><init>(Ljava/lang/String;)V"));
    assert!(copy_uid_action.contains("middleLabelFor(Ljava/lang/String;)Ljava/lang/String;"));
    assert!(
        copy_uid_action
            .contains("titleFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;")
    );

    let copy_uid_type =
        fs::read_to_string(bridge_dir.join("FoTokCopyUidType.smali")).expect("read copy UID type");
    assert!(copy_uid_type.contains(".implements LX/0nOL;"));

    let copy_uid_click = fs::read_to_string(bridge_dir.join("FoTokCopyUidClick.smali"))
        .expect("read copy UID click");
    assert!(copy_uid_click.contains("instance-of p1, p2, Landroid/content/Context;"));

    let rss_prefs =
        fs::read_to_string(bridge_dir.join("FoTokRssPrefs.smali")).expect("read RSS prefs");
    assert!(rss_prefs.contains("fotok.rss.enabled"));
    assert!(rss_prefs.contains("isEnabled"));
    assert!(rss_prefs.contains("fotok.rss.urls"));
    assert!(rss_prefs.contains("fotok.rss.seen_keys"));
    assert!(rss_prefs.contains("fotok.rss.last_check_ms"));
    assert!(rss_prefs.contains("fotok.rss.pending_unread_count"));
    assert!(rss_prefs.contains("getFeedUrls"));
    assert!(rss_prefs.contains("isSeen"));
    assert!(rss_prefs.contains("markSeen"));
    assert!(rss_prefs.contains("seedSeenIfEmpty"));
    assert!(rss_prefs.contains("writeStatus"));
    assert!(
        rss_prefs.contains("const/4 v3, 0x6"),
        "RSS storage schema must refresh messages saved with incorrect publication dates"
    );

    let rss_feed =
        fs::read_to_string(bridge_dir.join("FoTokRssFeed.smali")).expect("read RSS feed item");
    assert!(rss_feed.contains(".field public final key:Ljava/lang/String;"));
    assert!(rss_feed.contains(".field public final title:Ljava/lang/String;"));
    assert!(rss_feed.contains(".field public final link:Ljava/lang/String;"));
    assert!(rss_feed.contains(".field public final description:Ljava/lang/String;"));
    assert!(rss_feed.contains(".field public final publishedAt:J"));

    let rss_scheduler =
        fs::read_to_string(bridge_dir.join("FoTokRssScheduler.smali")).expect("read RSS scheduler");
    assert!(rss_scheduler.contains("method public static start(Landroid/content/Context;)V"));
    assert!(rss_scheduler.contains("method public static checkNow(Landroid/content/Context;Z)V"));
    assert!(rss_scheduler.contains("0x7530L"));
    assert!(rss_scheduler.contains("0x36ee80L"));
    assert!(
        rss_scheduler
            .contains("method public static ensureBootstrapMessage(Landroid/content/Context;)V"),
        "RSS bootstrap hook should remain callable for compatibility"
    );
    assert!(
        rss_scheduler.contains("RSS: no live items"),
        "RSS must record an empty live fetch without creating fake news"
    );
    assert!(
        !rss_scheduler.contains("fotok-rss-local-bootstrap-v2"),
        "RSS must not create local bootstrap messages"
    );
    assert!(
        !rss_scheduler.contains("\\u041d\\u043e\\u0432\\u043e\\u0441\\u0442\\u0438"),
        "RSS must not show temporary-unavailable text as a chat message"
    );

    let rss_poll = fs::read_to_string(bridge_dir.join("FoTokRssPollRunnable.smali"))
        .expect("read RSS poll runnable");
    assert!(rss_poll.contains("FoTokRssScheduler;->checkNow(Landroid/content/Context;Z)V"));
    assert!(rss_poll.contains("FoTokRssScheduler;->runCheckNow(Landroid/content/Context;)V"));
    assert!(rss_poll.contains("postDelayed(Ljava/lang/Runnable;J)Z"));

    let rss_fetcher =
        fs::read_to_string(bridge_dir.join("FoTokRssFetcher.smali")).expect("read RSS fetcher");
    assert!(
        rss_fetcher
            .contains("method public static fetchAll(Landroid/content/Context;)Ljava/util/List;")
    );
    assert!(
        rss_fetcher.contains(
            "method private static fetchOne(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;"
        )
    );
    assert!(rss_fetcher.contains("HttpURLConnection"));
    assert!(
            rss_fetcher.contains(
                "Ldev/fotok/bridge/FoTokRssFetcher;->openConnection(Landroid/content/Context;Ljava/net/URL;)Ljava/net/URLConnection;"
            )
        );
    assert!(
        !rss_fetcher.contains("Landroid/net/ConnectivityManager;"),
        "RSS fetcher must not pin requests to a specific Android network"
    );
    assert!(
        !rss_fetcher.contains("Landroid/net/NetworkCapabilities;"),
        "RSS fetcher must keep Android DNS resolution on the default network"
    );
    assert!(
            !rss_fetcher.contains(
                "Landroid/net/Network;->openConnection(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;"
            ),
            "RSS fetcher must not use Network.openConnection for DNS-sensitive RSS hosts"
        );
    assert!(
        rss_fetcher
            .contains("Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;")
    );
    assert!(
        rss_fetcher.contains("Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;"),
        "RSS fetcher must bypass Android proxy settings for deterministic RSS fetches"
    );
    assert!(
        !rss_fetcher.contains("Ljava/net/URL;->openConnection()Ljava/net/URLConnection;"),
        "RSS fetcher must not fall back to implicit Android proxy settings"
    );
    assert!(rss_fetcher.contains("XmlPullParserFactory"));
    assert!(rss_fetcher.contains("guid"));
    assert!(rss_fetcher.contains("pubDate"));
    assert!(rss_fetcher.contains("updated"));
    assert!(rss_fetcher.contains("description"));
    assert!(rss_fetcher.contains("EEE, d MMM yyyy HH:mm:ss Z"));
    assert!(rss_fetcher.contains("yyyy-MM-dd'T'HH:mm:ss.SSSXXX"));
    assert!(rss_fetcher.contains("Ljava/text/SimpleDateFormat;"));
    assert!(rss_fetcher.contains("Ljava/util/Locale;->US:Ljava/util/Locale;"));
    assert!(rss_fetcher.contains("Ljava/util/Date;->getTime()J"));
    assert!(rss_fetcher.contains("FoTokRssFetcher;->addByPublishedAt"));
    assert!(rss_fetcher.contains("RSS feed fetch failed for "));
    assert!(rss_fetcher.contains("Ljava/lang/Throwable;->toString()Ljava/lang/String;"));
    assert!(!rss_fetcher.contains("setHostnameVerifier"));

    let rss_scheduler =
        fs::read_to_string(bridge_dir.join("FoTokRssScheduler.smali")).expect("read RSS scheduler");
    assert!(!rss_scheduler.contains("RSS feed is connected"));
    assert!(!rss_scheduler.contains("\\u041d\\u043e\\u0432\\u043e\\u0441\\u0442\\u0438"));
    assert!(rss_scheduler.contains("FoTokRssFetcher;->fetchAll"));
    assert!(rss_scheduler.contains("FoTokRssPrefs;->isEnabled"));
    assert!(
        !rss_scheduler.contains("FoTokRssConversationBridge;->ensureNativePerson"),
        "RSS scheduler must not open the RSS chat while polling in the background"
    );
    assert!(rss_scheduler.contains("FoTokRssConversationBridge;->deliver"));
    assert!(rss_scheduler.contains("FoTokRssPrefs;->markSeen"));
    assert!(rss_scheduler.contains("FoTokRssPrefs;->resetStorageIfNeeded"));
    assert!(rss_scheduler.contains("fotok.rss.synthetic.messages"));
    assert!(
        !rss_scheduler.contains("fotok.rss.native.conversation_id"),
        "RSS bootstrap must not be blocked by a native conversation id without visible fallback state"
    );
    assert!(!rss_scheduler.contains("RSS: bootstrap current item"));
    assert!(rss_scheduler.contains("RSS: current cached item"));
    assert!(
        !rss_scheduler.contains("RSS: seeded current items"),
        "RSS reset must not suppress all visible messages until the next publication"
    );
    assert!(rss_scheduler.contains("RSS scheduler start"));
    assert!(rss_scheduler.contains("RSS: delivered "));

    let rss_person =
        fs::read_to_string(bridge_dir.join("FoTokRssPerson.smali")).expect("read RSS person");
    assert!(rss_person.contains("fotok_news"));
    assert!(rss_person.contains("FoTok news"));
    assert!(rss_person.contains("data:image/jpeg;base64,"));
    assert!(rss_person.contains("fotok.rss.person.username"));
    assert!(rss_person.contains("fotok.rss.person.uid"));
    assert!(rss_person.contains("fotok.rss.person.uuid"));
    assert!(rss_person.contains(
            "method public static buildImUser(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;"
        ));
    let build_im_user_start = rss_person
        .find("method public static buildImUser")
        .expect("RSS person buildImUser exists");
    let build_im_user_end = rss_person[build_im_user_start..]
        .find(".end method")
        .expect("RSS person buildImUser has an end marker");
    let build_im_user = &rss_person[build_im_user_start..build_im_user_start + build_im_user_end];
    assert!(
        build_im_user.contains("return-object v0"),
        "RSS buildImUser must return the synthetic IMUser object"
    );
    assert!(rss_person.contains("BaseContact;->setUid(Ljava/lang/String;)V"));
    assert!(rss_person.contains("IMUser;->setUniqueId(Ljava/lang/String;)V"));
    assert!(rss_person.contains("BaseContact;->setNickName(Ljava/lang/String;)V"));
    assert!(rss_person.contains(
            "method public static avatarModel(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;"
        ));
    assert!(rss_person.contains(
        "method public static applyAvatarToObject(Ljava/lang/Object;Landroid/content/Context;)V"
    ));
    assert!(rss_person.contains("materializedAvatarUrl"));
    assert!(rss_person.contains("fotok_rss_avatar.jpg"));
    assert!(rss_person.contains("\"file://\""));
    assert!(rss_person.contains("Landroid/util/Base64;->decode"));
    assert!(rss_person.contains("Ljava/io/FileOutputStream;->write([B)V"));
    assert!(rss_person.contains("new-instance v1, Lcom/ss/android/ugc/aweme/base/model/UrlModel;"));
    assert!(rss_person.contains("UrlModel;->setUrlList(Ljava/util/List;)V"));
    assert!(rss_person.contains("UrlModel;->setUri(Ljava/lang/String;)V"));
    assert!(rss_person.contains("BaseContact;->setAvatarThumb"));
    assert!(rss_person.contains("IMUser;->setAvatarMedium"));

    let rss_bridge = fs::read_to_string(bridge_dir.join("FoTokRssConversationBridge.smali"))
        .expect("read RSS conversation bridge");
    assert!(rss_bridge.contains(
        "method public static deliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z"
    ));
    assert!(rss_bridge.contains("FakeMsgOperatorService"));
    assert!(rss_bridge.contains("pluggableSpiForReal"));
    assert!(
        !rss_bridge.contains("method public static ensureNativePerson(Landroid/content/Context;)V"),
        "RSS bridge must not bootstrap a native chat by navigating to it"
    );
    assert!(!rss_bridge.contains("EnterChatParams;-><init>("));
    assert!(!rss_bridge.contains("IIMService;->getImChatService"));
    assert!(!rss_bridge.contains("LX/05jq;->LJ"));
    assert!(rss_bridge.contains("fotok.rss.native.conversation_id"));
    assert!(rss_bridge.contains(
            "invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;"
        ));
    assert!(!rss_bridge.contains("LX/05jO;->LIZLLL"));
    assert!(rss_bridge.contains("fallbackDeliver"));
    assert!(rss_bridge.contains(
            "method public static fallbackDeliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z"
        ));
    assert!(rss_bridge.contains(
        "method public static hasRenderableFallbackMessages(Landroid/content/Context;)Z"
    ));
    assert!(rss_bridge.contains("RSS: native message mirrored to fallback"));
    assert!(rss_bridge.contains("RSS: fallback conversation injected"));
    assert!(rss_bridge.contains("fotok.rss.synthetic.messages"));
    assert!(
        rss_bridge.contains("Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z"),
        "RSS message bodies must not duplicate links or title text already present in descriptions"
    );
    assert!(rss_bridge.contains("FoTokRssPrefs;->incrementPendingUnread"));
    assert!(rss_bridge.contains(
        "method public static injectFallbackConversation(Ljava/lang/Object;Ljava/util/List;)V"
    ));
    assert!(
        rss_bridge.contains("new-instance v3, LX/0nzZ;"),
        "RSS native delivery must use the app's real fake-message builder class"
    );
    assert!(
        rss_bridge.contains("iput-object p1, v3, LX/0nzZ;->LJFF:Ljava/lang/Object;"),
        "RSS native delivery must store the feed payload in the builder"
    );
    assert!(rss_bridge.contains("FoTokTikTokApi;->insertLocalRssMessage("));
    assert!(
            tiktok_api.contains(
                "Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/FakeMsgOperatorService;->LIZLLL(Ljava/lang/String;LX/0nzZ;Ljava/lang/String;LX/0o9i;Ljava/lang/Long;)LX/0o9g;"
            ),
            "RSS native delivery must call FakeMsgOperatorService with the verified builder signature"
        );
    assert!(rss_bridge.contains("LX/0Bfh;"));
    assert!(rss_bridge.contains("LX/0BVO;"));
    assert!(!rss_bridge.contains("LX/1Imo;"));
    assert!(!rss_bridge.contains("LX/0fat;"));
    assert!(
        !rss_bridge.contains("LX/0Y69"),
        "RSS native delivery must not reference the stale 0Y69 builder alias"
    );
    assert!(
        !rss_bridge.contains(":check_messages"),
        "fallback conversation should exist before the first fetched RSS item"
    );
    assert!(!rss_bridge.contains("if-nez v3, :build"));
    assert!(
        rss_bridge.contains("method public static clearFallbackUnread(Landroid/content/Context;)V")
    );
    assert!(rss_bridge.contains("removeConversationId(Ljava/util/List;Ljava/lang/String;)V"));
    assert!(rss_bridge.contains("RSS: fallback conversation removed"));
    assert!(
        rss_bridge.contains(
            "fallbackVisibleMessages(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;"
        ),
        "RSS fallback messages must refresh through the visible-message resolver"
    );
    assert!(rss_bridge.contains("fakeUnreadCount"));
    assert!(rss_bridge.contains("unreadCount"));

    let rss_inbox_bridge = fs::read_to_string(bridge_dir.join("FoTokRssInboxBridge.smali"))
        .expect("read RSS inbox bridge");
    assert!(
        !rss_inbox_bridge.contains(":check_messages"),
        "RSS should be inserted into the dialog list even before RSS messages arrive"
    );
    assert!(!rss_inbox_bridge.contains("if-nez v2, :find_template"));
    assert!(
        rss_inbox_bridge.contains("LX/0BcP;->getViewHolderType()I"),
        "RSS must clone a real chat row, not service or request rows"
    );
    assert!(
        !rss_inbox_bridge.contains("const/4 v2, 0x3"),
        "RSS must not clone group/service rows because their visual identity leaks into RSS"
    );
    assert!(
        !rss_bridge.contains("const-string v7, \"fotok-rss-local-bootstrap-v1\""),
        "RSS fallback visible messages must not skip the local bootstrap item"
    );
    assert!(
        rss_inbox_bridge.contains("patchSessionExtra"),
        "RSS row must rewrite nested extra identity, not only visible fields"
    );
    assert!(
        rss_inbox_bridge.contains("clearClonedVisualFields"),
        "RSS row must clear image/avatar fields copied from the template row"
    );
    assert!(
        rss_inbox_bridge
            .contains("FoTokRssScheduler;->ensureBootstrapMessage(Landroid/content/Context;)V"),
        "RSS inbox injection must seed fallback content before opening the chat"
    );
    assert!(
        rss_inbox_bridge.contains("const-string v1, \"LLJJJJJIL\""),
        "RSS inbox row must overwrite the concrete single-chat avatar field"
    );
    assert!(
        rss_inbox_bridge
            .contains("method private static rssAvatarData(Landroid/content/Context;)LX/0Bcb;"),
        "RSS inbox row must wrap the configured avatar UrlModel for the real VO class"
    );
    assert!(
        rss_inbox_bridge.contains("const-string v0, \"LLJJJIL\""),
        "RSS inbox row must overwrite the concrete single-chat name field"
    );
    assert!(
        rss_inbox_bridge.contains("const-string v0, \"LLJJJJ\""),
        "RSS inbox row must overwrite the concrete single-chat content field"
    );
    assert!(
        rss_inbox_bridge.contains("const-string v0, \"LLJJIJIL\""),
        "RSS inbox row must overwrite the concrete single-chat sort field"
    );
    assert!(
        rss_inbox_bridge.contains("const-string v0, \"LLJJIJIIJIL\""),
        "RSS inbox row must replace the concrete single-chat key field"
    );
    assert!(rss_inbox_bridge.contains("\"urlmodel\""));
    assert!(rss_inbox_bridge.contains("\"avatar\""));
    assert!(rss_inbox_bridge.contains("\"image\""));
    assert!(rss_inbox_bridge.contains("Ljava/lang/reflect/Field;->getName()Ljava/lang/String;"));
    assert!(
        rss_inbox_bridge.contains("FoTokRssPerson;->buildImUser"),
        "RSS row must carry the synthetic RSS person, not the template user"
    );
    assert!(
        !rss_inbox_bridge.contains("FoTokRssPerson;->applyAvatarToObject"),
        "RSS inbox row must not mutate cloned avatar fields through broad reflection"
    );
    assert!(rss_inbox_bridge.contains(
        "method public static inboxUsersJson(Landroid/content/Context;)Ljava/lang/String;"
    ));
    assert!(rss_inbox_bridge.contains("fotok.inbox.users.json"));
    assert!(
        rss_inbox_bridge.contains("captureInboxUsers(Landroid/content/Context;Ljava/util/List;)V")
    );
    assert!(
        rss_inbox_bridge.contains("RSS: FoTok inbox user captured"),
        "captured inbox users JSON must include the synthetic RSS user"
    );
    assert!(rss_inbox_bridge.contains("IMUser;->getDisplayName()Ljava/lang/String;"));
    assert!(
        rss_inbox_bridge.contains("const-string v0, \"LLLLII\""),
        "single-chat extras must be patched to the RSS session"
    );
    assert!(
        !rss_inbox_bridge.contains("\"LLJLILLLLZIIL\""),
        "46.2.3 single-chat VO does not nest group extras on the cloned row"
    );
    assert!(
        !rss_inbox_bridge.contains("\"LLJIJIL\""),
        "46.2.3 single-chat VO does not nest request extras on the cloned row"
    );
    assert!(
        !rss_inbox_bridge.contains("patchExtraFields"),
        "RSS must replace the clone's extra object instead of mutating the shared template extra"
    );
    assert!(
        rss_inbox_bridge.contains(
            "method public static filterSyntheticSessions(Ljava/util/List;)Ljava/util/List;"
        ),
        "RSS inbox bridge must remove stale synthetic rows when RSS is disabled"
    );
    assert!(rss_inbox_bridge.contains("RSS: inbox session row removed"));

    let rss_inbox_ui_bridge = fs::read_to_string(bridge_dir.join("FoTokRssInboxUiBridge.smali"))
        .expect("read RSS inbox UI bridge");
    assert!(
        rss_inbox_ui_bridge.contains("removeSyntheticVo(LX/0Bcu;)V"),
        "RSS inbox UI bridge must remove the stale synthetic VO when RSS is disabled"
    );
    assert!(rss_inbox_ui_bridge.contains("RSS: inbox VO row removed"));

    let rss_protocol = fs::read_to_string(bridge_dir.join("FoTokRssFakeMsgProtocol.smali"))
        .expect("read RSS fake message protocol");
    assert!(rss_protocol.contains("fotok-rss"));
    assert!(rss_protocol.contains("method public TG1()I"));
    assert!(rss_protocol.contains("method public j90()I"));
    assert!(rss_protocol.contains("method public Ad0()LX/0o9d;"));
    assert!(rss_protocol.contains("method public Cp1()LX/0o9X;"));
    assert!(rss_protocol.contains("method public vc1()LX/0o9f;"));
    assert!(rss_protocol.contains("method public fu2()LX/0nyO;"));
    assert!(rss_protocol.contains("method public xD()LX/0nzJ;"));
    assert!(rss_protocol.contains(
            ".method public TG1()I\n    .registers 2\n\n    iget v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LL:I"
        ));
    assert!(rss_protocol.contains(
            ".method public j90()I\n    .registers 2\n\n    iget v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILLJJLI:I"
        ));
    assert!(!rss_protocol.contains("FoTokRssFakeMsgProtocol$Meta"));
    assert!(rss_protocol.contains("TextContent"));
    assert!(
            rss_protocol.contains("Lcom/bytedance/ies/im/core/api/model/RichTextInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V"),
            "RSS text payload must build RichTextInfo entries for tappable links"
        );
    assert!(
        rss_protocol.contains("LX/0nfo;->EXTERNAL_LINK:LX/0nfo;"),
        "RSS link metadata must mark feed URLs as EXTERNAL_LINK rich text"
    );
    assert!(
        rss_protocol.contains("LX/0nmE;->PASS:LX/0nmE;"),
        "RSS link metadata must use PASS status so hyperlink rendering stays enabled"
    );
    assert!(
            rss_protocol.contains("TextContent;-><init>(Ljava/lang/String;Ljava/util/List;Lcom/ss/android/ugc/aweme/im/message/content/FeatureAttachmentContent;Lcom/ss/android/ugc/aweme/im/message/content/BaseHeader;)V"),
            "RSS payload must preserve rich_text_infos by constructing TextContent directly"
        );
    assert!(rss_protocol.contains(".field public final LLILLL:LX/0mlj;"));
    assert!(rss_protocol.contains(".field public final LLILZ:LX/0nwF;"));
    assert!(rss_protocol.contains(".field public final LLILZIL:LX/0nwC;"));
    assert!(rss_protocol.contains("LX/1IIz;"));
    assert!(rss_protocol.contains("LX/0BVO;"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_fotok_language_controls() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "language-controls"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let language =
        fs::read_to_string(bridge_dir.join("FoTokLanguage.smali")).expect("read language bridge");
    assert!(language.contains("fotok.ui.language"));
    assert!(language.contains(r#""auto""#));
    assert!(language.contains(r#""ru""#));
    assert!(language.contains(r#""en""#));
    assert!(language.contains(r#""uk""#));
    assert!(language.contains(r#""zh-Hans""#));
    assert!(language.contains(r#""ru-petr1708""#));
    assert!(language.contains(r#"\u0412\u0463\u0441\u0442\u0438 FoTok"#));
    assert!(language.contains(
        r#"\u0418\u0437\u0432\u043e\u043b\u044c\u0442\u0435 \u043f\u043e\u0434\u043f\u0438\u0441\u0430\u0442\u044c\u0441\u044f"#
    ));
    assert!(!language.contains("->preReform("));
    assert!(language.contains(r#"\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430"#));
    assert!(language.contains(r#"\u7b80\u4f53\u4e2d\u6587"#));
    assert!(language.contains("Upload 2K/4K High Quality"));
    assert!(language.contains("Sticker ID"));
    assert!(language.contains("Numeric sticker ID used by auto streak"));
    assert!(language.contains("Thanks for the Auto streak renew and video quality picker ideas."));
    assert!(language.contains("Unable to restart TikTok"));
    assert!(language.contains("Hide TikTok You content"));
    assert!(language.contains("Videos matched by title or description, plus stickers"));
    assert!(language.contains("New TikTok theme*"));
    assert!(language.contains("Navigation, dialogs, profile, comments, and inbox"));
    assert!(language.contains("Hide popular searches"));
    assert!(language.contains("Recommendation block on the search screen"));
    assert!(language.contains("Hide sticker suggestions"));
    assert!(language.contains("While typing in comments and direct messages"));
    assert!(language.contains("Hide video-like notifications"));
    assert!(language.contains("Hide repost-like notifications"));
    assert!(language.contains("Hide comment-like notifications"));
    assert!(language.contains("Hold-and-slide 2\\u00d7 lock"));
    assert!(language.contains("Hold the video, slide down, and release"));
    assert!(language.contains("Adds 3\\u00d7 to the speed menu"));
    assert!(language.contains("Open external links directly"));
    assert!(language.contains("Profile and story links in the system browser"));
    assert!(language.contains(concat!(
        "Thanks for the original patches: disable screen capture detection, ",
        "hold-and-slide 2\\u00d7 lock, remembered playback speed, and opening ",
        "external links directly."
    )));
    for download_label in [
        "Download",
        "Download avatar",
        "Download video",
        "Download sound",
        "Download sticker",
    ] {
        assert!(language.contains(download_label));
    }
    assert!(language.contains(".method public static text(Ljava/lang/String;)Ljava/lang/String;"));
    assert!(language.contains("Filters, streaks, and voice comments"));
    assert!(language.contains("Statuses, views, and deleted messages"));
    assert!(language.contains(
        r#"\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u0430 HDR/HEVC"#
    ));
    assert!(language.contains("Landroid/os/LocaleList;->get(I)Ljava/util/Locale;"));
    assert!(language.contains("Landroid/content/res/Configuration;->locale:Ljava/util/Locale;"));
    assert!(!language.contains("Ljava/util/Locale;->setDefault"));
    assert!(!language.contains("Landroid/content/res/Resources;->updateConfiguration"));
    assert!(!language.contains("Landroid/app/LocaleManager;->setApplicationLocales"));
    assert!(language.contains("Landroid/content/SharedPreferences$Editor;->putString"));

    let init_provider = fs::read_to_string(bridge_dir.join("FoTokInitProvider.smali"))
        .expect("read init provider bridge");
    assert!(init_provider.contains("FoTokLanguage;->init(Landroid/content/Context;)V"));
    assert!(init_provider.contains("FoTokContentControls;->init(Landroid/content/Context;)V"));
    assert!(init_provider.contains("FoTokPlayback;->init(Landroid/content/Context;)V"));
    let theme = init_provider
        .split_once("const-string v1, \"dark_mode\"")
        .unwrap()
        .1
        .split_once(".end method")
        .unwrap()
        .0;
    let (guard, write) = theme.split_once("if-nez v2, :mark_initialized").unwrap();
    assert!(guard.contains("SharedPreferences;->contains(Ljava/lang/String;)Z"));
    let (defaults, marker) = write.split_once(":mark_initialized").unwrap();
    assert!(defaults.contains("->putInt(Ljava/lang/String;I)"));
    assert!(defaults.contains("if-eqz v1, :done"));
    assert!(marker.contains("fotok.stock_theme.system_initialized"));
    assert!(!marker.contains("->putInt("));
    assert!(init_provider.contains("FoTokExternalBrowser;->init(Landroid/content/Context;)V"));

    let language_click = fs::read_to_string(bridge_dir.join("FoTokLanguageClick.smali"))
        .expect("read language click bridge");
    assert!(language_click.contains("Landroid/app/AlertDialog$Builder;->setSingleChoiceItems"));
    assert!(language_click.contains("Landroid/app/Activity;->recreate()V"));

    let ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read active settings UI");
    assert!(ui.contains(
        "FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;"
    ));
    let section_ui =
        fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali")).expect("read section UI smali");
    assert!(
        section_ui.contains("FoTokLanguage;->summary(Landroid/content/Context;)Ljava/lang/String;")
    );
    assert!(section_ui.contains("FoTokLanguageClick;-><init>(Landroid/app/Activity;)V"));
    let region_position = section_ui.find("FoTokUi;->regionRow").expect("region row");
    let language_position = section_ui
        .find("FoTokLanguageClick;-><init>")
        .expect("language row");
    let autostreak_position = section_ui.find("fotok.autostreak").expect("autostreak row");
    let sticker_id_position = section_ui
        .find("FoTokUi;->streakStickerIdRow")
        .expect("auto-streak sticker ID row");
    let voice_comments_position = section_ui
        .find("fotok.quick.voice_comments")
        .expect("voice comments row");
    let sticker_suggestions_position = section_ui
        .find("fotok.composer.hide_sticker_suggestions")
        .expect("sticker suggestions row");
    let video_like_notification_position = section_ui
        .find("fotok.notifications.hide_video_likes")
        .expect("video-like notification row");
    let repost_like_notification_position = section_ui
        .find("fotok.notifications.hide_repost_likes")
        .expect("repost-like notification row");
    let comment_like_notification_position = section_ui
        .find("fotok.notifications.hide_comment_likes")
        .expect("comment-like notification row");
    assert!(section_ui.contains("fotok.search.hide_popular_queries"));
    assert!(section_ui.contains("Скрыть популярные запросы"));
    assert!(region_position < language_position);
    assert!(language_position < autostreak_position);
    assert!(autostreak_position < sticker_id_position);
    assert!(sticker_id_position < sticker_suggestions_position);
    assert!(sticker_suggestions_position < voice_comments_position);
    assert!(voice_comments_position < video_like_notification_position);
    assert!(video_like_notification_position < repost_like_notification_position);
    assert!(repost_like_notification_position < comment_like_notification_position);

    let content_controls = fs::read_to_string(bridge_dir.join("FoTokContentControls.smali"))
        .expect("read content controls bridge");
    assert!(
        content_controls.contains(
            ".field private static volatile applicationContext:Landroid/content/Context;"
        )
    );
    assert!(content_controls.contains(".method public static init(Landroid/content/Context;)V"));
    assert!(content_controls.contains("fotok.search.hide_popular_queries"));
    assert!(content_controls.contains("hidePopularQueries()Z"));
    assert!(content_controls.contains("fotok.composer.hide_sticker_suggestions"));
    assert!(content_controls.contains("hideStickerSuggestions()Z"));
    assert!(content_controls.contains("fotok.notifications.hide_video_likes"));
    assert!(content_controls.contains("hideVideoLikeNotifications()Z"));
    assert!(content_controls.contains("fotok.notifications.hide_repost_likes"));
    assert!(content_controls.contains("hideRepostLikeNotifications()Z"));
    assert!(content_controls.contains("fotok.notifications.hide_comment_likes"));
    assert!(content_controls.contains("hideCommentLikeNotifications()Z"));

    let notification_filter = fs::read_to_string(bridge_dir.join("FoTokNotificationFilter.smali"))
        .expect("read notification filter bridge");
    assert!(notification_filter.contains("BaseNotice;->diggNotice"));
    assert!(notification_filter.contains("DiggNotice;->forwardId"));
    assert!(notification_filter.contains("DiggNotice;->comment"));
    assert!(notification_filter.contains("DiggNotice;->cid"));
    assert!(notification_filter.contains("DiggNotice;->diggType:I"));
    assert!(notification_filter.contains("const/16 v1, 0x1f"));

    for (file_name, minimum_translation_calls) in [
        ("FoTokPrivacyUi.smali", 1),
        ("FoTokStickerFormatClick.smali", 2),
        ("FoTokCreditsClick.smali", 2),
        ("FoTokDeviceInfoClick.smali", 4),
        ("FoTokSmartClick.smali", 3),
        ("FoTokFontCustomClick.smali", 3),
        ("FoTokAbCustomClick.smali", 3),
        ("FoTokRssUiClick.smali", 9),
    ] {
        let dialog =
            fs::read_to_string(bridge_dir.join(file_name)).expect("read localized FoTok dialog");
        assert!(
            dialog.matches("FoTokLanguage;->text").count() >= minimum_translation_calls,
            "{file_name} must translate every settings-dialog label"
        );
    }

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_privacy_controls() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "privacy-controls"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old privacy temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create privacy temp smali dir");

    patch_dir(&dir).expect("write privacy bridge classes");

    for file_name in [
        "FoTokPrivacy.smali",
        "FoTokPrivacyUi.smali",
        "FoTokPrivacyOpenClick.smali",
        "FoTokPrivacyToggleClick.smali",
        "FoTokPrivacyActivitySuccess.smali",
        "FoTokPrivacyReciprocal.smali",
    ] {
        assert!(bridge_dir.join(file_name).is_file(), "missing {file_name}");
    }

    let privacy = fs::read_to_string(bridge_dir.join("FoTokPrivacy.smali"))
        .expect("read privacy state bridge");
    for marker in [
        "fotok.privacy.hide_activity_status",
        "fotok.privacy.hide_profile_views",
        "fotok.privacy.hide_read_receipts",
        "fotok.privacy.hide_story_views",
        "fotok.privacy.hide_typing",
        "hideActivityStatus()Z",
        "hideProfileViews()Z",
        "hideReadReceipts()Z",
        "hideStoryViews()Z",
        "hideTyping()Z",
    ] {
        assert!(privacy.contains(marker), "privacy bridge missing {marker}");
    }

    let privacy_ui = fs::read_to_string(bridge_dir.join("FoTokPrivacyUi.smali"))
        .expect("read privacy page bridge");
    for label in [
        "Скрывать онлайн-статус",
        "Не показывать прочтение",
        "Не показывать набор текста",
        "Скрытно смотреть истории",
        "Скрытно смотреть профили",
        "Сохранять удалённые сообщения",
    ] {
        assert!(privacy_ui.contains(label), "privacy page missing {label}");
    }
    assert!(privacy_ui.contains("fotok.deleted.enabled"));
    let profile_views_position = privacy_ui
        .find("fotok.privacy.hide_profile_views")
        .expect("profile views privacy row");
    let deleted_messages_position = privacy_ui
        .find("fotok.deleted.enabled")
        .expect("deleted messages privacy row");
    assert!(profile_views_position < deleted_messages_position);
    assert!(privacy_ui.contains("Не отправлять свой статус, но видеть статус друзей"));
    assert!(privacy_ui.contains("Не отправлять своё прочтение, но видеть чужие отметки"));

    let toggle = fs::read_to_string(bridge_dir.join("FoTokPrivacyToggleClick.smali"))
        .expect("read privacy toggle bridge");
    assert!(toggle.contains("message_read_status"));
    assert!(toggle.contains("PrivacySettingsFeature;->LJIIIZ("));
    assert!(toggle.contains("IMSaasActiveStatusApi;->LJI()LX/0CI8;"));
    assert!(toggle.contains("LX/0CI8;->LJ("));
    assert!(toggle.contains("LX/0O9f;->PUBLIC:LX/0O9f;"));
    assert!(toggle.contains("LX/0O9f;->FRIENDS:LX/0O9f;"));
    assert!(!toggle.contains("LX/0O9f;->NO_ONE:LX/0O9f;"));
    assert!(!toggle.contains("PrivacySettingsFeature;->LJIJI()Ljava/lang/Boolean;"));
    assert!(!toggle.contains("MarkConversationReadRequestBody"));

    let activity_toggle = toggle
        .split(".method private toggleActivity(Z)V")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("activity privacy toggle body");
    assert!(activity_toggle.contains("FoTokPrivacy;->setHideActivityStatus(Z)Z"));
    assert!(activity_toggle.contains("fotok.privacy.original_activity_status"));

    let read_toggle = toggle
        .split(".method private toggleRead(Z)V")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read-receipt privacy toggle body");
    assert!(read_toggle.contains("FoTokPrivacy;->setHideReadReceipts(Z)Z"));
    assert!(read_toggle.contains(concat!(
        "const-string v2, \"message_read_status\"\n\n",
        "    const/4 v3, 0x1"
    )));
    assert!(!read_toggle.contains("const/4 v3, 0x2"));

    let reciprocal = fs::read_to_string(bridge_dir.join("FoTokPrivacyReciprocal.smali"))
        .expect("read reciprocal privacy migration bridge");
    assert!(reciprocal.contains(".method public static schedule(Landroid/content/Context;)V"));
    assert!(reciprocal.contains("FoTokPrivacy;->hideActivityStatus()Z"));
    assert!(reciprocal.contains("FoTokPrivacy;->hideReadReceipts()Z"));
    assert!(reciprocal.contains("LX/0O9f;->PUBLIC:LX/0O9f;"));
    assert!(reciprocal.contains("LX/0O9f;->FRIENDS:LX/0O9f;"));
    assert!(!reciprocal.contains("LX/0O9f;->NO_ONE:LX/0O9f;"));
    assert!(reciprocal.contains(concat!(
        "const-string v2, \"message_read_status\"\n\n",
        "    const/4 v3, 0x1"
    )));

    let settings = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read settings activity bridge");
    assert!(settings.contains("const-string v1, \"privacy\""));
    assert!(settings.contains("FoTokPrivacyUi;->privacyPage"));

    let main_ui =
        fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali")).expect("read main settings UI");
    assert!(main_ui.contains("Статусы, просмотры и удалённые сообщения"));
    assert!(main_ui.contains("Фильтры, серии и голосовые комментарии"));
    assert!(!main_ui.contains("Фильтры, удалённые сообщения и серии"));
    assert!(main_ui.contains(r#"const-string v11, "privacy""#));

    let init_provider = fs::read_to_string(bridge_dir.join("FoTokInitProvider.smali"))
        .expect("read init provider bridge");
    assert!(init_provider.contains("FoTokPrivacy;->init(Landroid/content/Context;)V"));
    assert!(
        init_provider.contains("FoTokPrivacyReciprocal;->schedule(Landroid/content/Context;)V")
    );

    fs::remove_dir_all(&dir).expect("remove privacy temp smali dir");
}

#[test]
fn patch_dir_writes_polished_fotok_settings_ui() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "polished-ui"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let ui_helpers = fs::read_to_string(bridge_dir.join("FoTokUi.smali")).expect("read UI helpers");
    let active_ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read active settings UI");
    assert!(ui_helpers.contains("applySelectableForeground"));
    assert!(ui_helpers.contains("styleInteractiveRow"));
    assert!(ui_helpers.contains("cardBackground"));
    assert!(ui_helpers.contains("0x101030e"));
    assert!(ui_helpers.contains("setMinimumHeight(I)V"));
    assert!(ui_helpers.contains("setClipToOutline(Z)V"));
    assert!(ui_helpers.contains("setStroke(II)V"));
    assert!(ui_helpers.contains(r#"const-string p1, "\u203a""#));
    assert!(!ui_helpers.contains(r#"const-string p1, ">""#));

    let device_info = fs::read_to_string(bridge_dir.join("FoTokDeviceInfoClick.smali"))
        .expect("read device info click");
    assert!(device_info.contains("Landroid/app/AlertDialog$Builder;"));
    assert!(device_info.contains("setMessage(Ljava/lang/CharSequence;)"));
    assert!(device_info.contains("Копировать"));
    assert!(device_info.contains("Закрыть"));
    assert!(device_info.contains("Landroid/content/ClipboardManager;"));
    assert!(device_info.contains("FoTokSettingsReport;->append"));
    assert!(!device_info.contains(r#"\nGit: "#));
    assert!(!device_info.contains(r#"\nGIT: "#));

    let credits_path = bridge_dir.join("FoTokCreditsClick.smali");
    assert!(credits_path.is_file());
    let credits = fs::read_to_string(credits_path).expect("read credits click");
    assert!(credits.contains("Landroid/app/AlertDialog$Builder;"));
    assert!(credits.contains("Благодарности"));
    assert!(credits.contains("Landroid/widget/ScrollView;"));
    assert_eq!(credits.matches("FoTokUrlClick;-><init>").count(), 5);
    assert_eq!(credits.matches("FoTokUi;->actionRow").count(), 5);
    assert!(credits.contains(r#"const-string v4, "SimpleTikTokMod""#));
    assert!(credits.contains(r#"const-string v4, "icysymmetra / tiktok-patches-for-morphe""#));
    assert!(!credits.contains(r#"const-string v4, "STTM""#));
    assert!(credits.contains("Спасибо за помощь с разработкой, исходный код, массовое скачивание офлайн-видео и сохранение стикеров."));
    assert!(credits.contains(concat!(
        "Спасибо за исходные патчи: отключение обнаружения захвата экрана, ",
        "фиксацию 2× удержанием и сдвигом, запоминание скорости ",
        "воспроизведения и прямое открытие внешних ссылок."
    )));
    assert!(credits.contains("Спасибо за идеи «АвтоОгонька» и выбора качества видео."));
    assert!(credits.contains("Спасибо за логотип FoTok."));
    assert!(credits.contains("Спасибо за иконку FoTok для GitLab."));
    for url in [
        "https://t.me/SimpleTikTokMod",
        "https://github.com/icysymmetra/tiktok-patches-for-morphe",
        "https://t.me/tikyoutok",
        "https://t.me/po1ntov",
        "https://t.me/moloo4ni",
    ] {
        assert!(credits.contains(url));
    }
    assert!(!credits.contains("setMessage(Ljava/lang/CharSequence;)"));

    let url_click_path = bridge_dir.join("FoTokUrlClick.smali");
    assert!(url_click_path.is_file());
    let url_click = fs::read_to_string(url_click_path).expect("read URL click");
    assert!(url_click.contains("android.intent.action.VIEW"));
    assert!(url_click.contains("Landroid/content/Context;->startActivity"));
    assert!(!active_ui.contains("Спасибо STTM за полезные функции"));

    let news_position = active_ui.find("FoTokNewsClick").expect("FoTok news row");
    let logs_position = active_ui.find("FoTokOpenLogsClick").expect("logs row");
    let device_info_position = active_ui
        .find("FoTokDeviceInfoClick")
        .expect("device info row");
    let credits_position = active_ui.find("FoTokCreditsClick").expect("credits row");
    assert!(news_position < logs_position);
    assert!(logs_position < device_info_position);
    assert!(device_info_position < credits_position);
    assert!(active_ui.contains("Подписывайтесь"));
    assert!(!active_ui.contains("@FoTok_vf"));

    let offline_limits = fs::read_to_string(bridge_dir.join("FoTokOfflineLimits.smali"))
        .expect("read offline limits bridge");
    assert!(!active_ui.contains("Скачивание офлайн-видео*"));
    assert!(active_ui.contains("Выбор качества видео"));
    assert!(active_ui.contains("Показывать варианты перед скачиванием"));
    assert!(active_ui.contains("fotok.download.ask_quality"));
    assert!(
        active_ui
            .contains("const-string v4, \"fotok.download.ask_quality\"\n\n    const/4 v5, 0x0")
    );
    assert!(active_ui.contains("Статичные стикеры"));
    assert!(active_ui.contains("Анимированные стикеры"));
    assert_eq!(
        active_ui
            .matches("FoTokStickerFormat;->summary(Landroid/content/Context;Z)")
            .count(),
        2
    );
    assert_eq!(
        active_ui
            .matches("FoTokStickerFormatClick;-><init>(Landroid/app/Activity;Z)")
            .count(),
        2
    );
    assert!(!active_ui.contains("FoTokOfflineLimit"));
    assert!(!offline_limits.contains("fotok.offline.custom_storage_mb"));
    assert!(offline_limits.contains("const/16 v1, 0x3e8"));
    assert!(offline_limits.contains("const/16 v1, 0x2710"));
    assert!(offline_limits.contains("const/16 v1, 0x4e20"));
    assert!(offline_limits.contains("const/16 v1, 0x7530"));
    assert!(offline_limits.contains("const v1, 0x9c40"));
    assert!(offline_limits.contains("const v1, 0xc350"));
    assert!(!offline_limits.contains("customStorageMb"));
    assert!(!offline_limits.contains("customCountForStorageMb"));
    assert!(offline_limits.contains("Ljava/util/Collections;->sort(Ljava/util/List;)V"));
    for text in [&active_ui, &offline_limits] {
        assert!(!text.contains("загруж"));
    }

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_fotok_settings_without_system_title_overlap() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "settings-title-overlap"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let activity = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read activity smali");
    assert!(activity.contains("0x01030129"));
    assert!(activity.contains("requestWindowFeature(I)Z"));
    assert!(activity.contains("setRequestedOrientation(I)V"));
    assert!(!activity.contains("0x01030224"));
    assert!(activity.contains(concat!(
        "and-int/lit16 v1, v1, -0x2011\n\n",
        "    # Dark backgrounds need light icons; light backgrounds need dark icons.\n",
        "    if-nez v0, :apply_system_bar_appearance\n\n",
        "    or-int/lit16 v1, v1, 0x2010\n\n",
        "    :apply_system_bar_appearance\n",
        "    invoke-virtual {v3, v1}, Landroid/view/View;->setSystemUiVisibility(I)V"
    )));
    assert!(!activity.contains("if-eqz v0, :set_view"));

    let ui = fs::read_to_string(bridge_dir.join("FoTokUi.smali")).expect("read UI smali");
    assert!(ui.contains("statusBarHeight(Landroid/content/Context;)I"));
    assert!(ui.contains("toolbar(Landroid/app/Activity;Z)Landroid/view/View;"));
    assert!(ui.contains("FoTokActivityFinishClick;-><init>(Landroid/app/Activity;)V"));
    let toolbar = ui
        .split_once(".method public static toolbar(Landroid/app/Activity;Z)Landroid/view/View;")
        .and_then(|(_, remainder)| remainder.split_once(".end method"))
        .map(|(body, _)| body)
        .expect("toolbar method");
    assert_eq!(
        toolbar
            .matches("Landroid/widget/TextView;->setGravity(I)V")
            .count(),
        2
    );
    assert!(toolbar.contains("Balance the fixed-width back button"));
    assert!(toolbar.contains("Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V"));
    assert!(ui.contains(r#"const-string v3, "\u2039""#));
    assert!(ui.contains("setOnClickListener(Landroid/view/View$OnClickListener;)V"));
    assert!(ui.contains("FoTok"));

    let section_ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read active settings UI smali");
    assert!(section_ui.contains("invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->toolbar"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_comment_filter_controls() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "comment-filter-controls"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let comment_filter = fs::read_to_string(bridge_dir.join("FoTokCommentFilter.smali"))
        .expect("read comment filter smali");
    let blocked_nickname = comment_filter
        .split_once(
            ".method private static hasBlockedNickname(\
Lcom/ss/android/ugc/aweme/comment/model/Comment;\
Landroid/content/SharedPreferences;)Z",
        )
        .and_then(|(_, remainder)| remainder.split_once(".end method"))
        .map(|(body, _)| body)
        .expect("read blocked nickname method");
    let comment_ui = fs::read_to_string(bridge_dir.join("FoTokCommentFilterUi.smali"))
        .expect("read comment filter UI smali");
    let settings_activity = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read settings activity smali");
    let feed_filter = fs::read_to_string(bridge_dir.join("FoTokFeedFilter.smali"))
        .expect("read feed filter smali");
    assert!(comment_filter.contains("fotok.comment_photo"));
    assert!(comment_filter.contains("fotok.comment_sticker"));
    assert!(!comment_filter.contains("fotok.comment_media"));
    assert!(comment_filter.contains("Comment;->imageList:Ljava/util/List;"));
    assert!(comment_filter.contains(
        "Comment;->stickerStruct:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;"
    ));
    assert!(comment_filter.contains("fotok.comment_filter.enabled"));
    assert!(comment_filter.contains("fotok.comment_filter.blocked_words"));
    assert!(comment_filter.contains("fotok.comment_filter.blocked_nicknames"));
    assert!(comment_filter.contains("fotok.comment_filter.min_words"));
    assert!(comment_filter.contains("fotok.comment_filter.max_chars"));
    assert!(comment_filter.contains("fotok.comment_filter.min_likes"));
    assert!(comment_filter.contains("fotok.comment_filter.min_replies"));
    assert!(comment_filter.contains("Comment;->text:Ljava/lang/String;"));
    assert!(
        comment_filter.contains("Comment;->user:Lcom/ss/android/ugc/aweme/profile/model/User;")
    );
    assert!(blocked_nickname.contains("User;->getNickname()Ljava/lang/String;"));
    assert!(!blocked_nickname.contains("User;->getUniqueId()Ljava/lang/String;"));
    assert!(comment_filter.contains("Comment;->diggCount:I"));
    assert!(comment_filter.contains("Comment;->replyCount:I"));
    assert!(comment_filter.contains("Comment;->replyCommentTotal:J"));
    assert!(comment_filter.contains("filterList(Ljava/util/List;)Ljava/util/List;"));
    assert!(comment_ui.contains("FoTokCommentFilterTextWatcher"));
    assert!(comment_ui.contains("fotok.comment_filter.enabled"));
    assert!(comment_ui.contains("fotok.comment_filter.blocked_words"));
    assert!(comment_ui.contains("fotok.comment_filter.blocked_nicknames"));
    assert!(comment_ui.contains("fotok.comment_filter.min_words"));
    assert!(comment_ui.contains("fotok.comment_filter.max_chars"));
    assert!(comment_ui.contains("fotok.comment_filter.min_likes"));
    assert!(comment_ui.contains("fotok.comment_filter.min_replies"));
    assert!(!comment_ui.contains("fotok.comment_photo"));
    assert!(!comment_ui.contains("fotok.comment_sticker"));
    assert!(!comment_ui.contains(r#"\u041c\u0415\u0414\u0418\u0410"#));
    assert!(!comment_ui.contains("@username"));
    assert!(
        comment_ui
            .contains(r#"\u041d\u0438\u043a; \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u0439"#)
    );
    assert!(comment_ui.contains(
            r#"\u0422\u043e\u043b\u044c\u043a\u043e \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u043d\u0438\u0436\u0435; \u0444\u043e\u0442\u043e \u0438 \u0441\u0442\u0438\u043a\u0435\u0440\u044b \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e"#
        ));
    let rules_position = comment_ui
        .find(r#"\u041f\u0420\u0410\u0412\u0418\u041b\u0410"#)
        .expect("rules card");
    let words_position = comment_ui
        .find(r#"\u0421\u041b\u041e\u0412\u0410"#)
        .expect("words card");
    assert!(rules_position < words_position);
    assert!(settings_activity.contains(r#"const-string v1, "comments""#));
    assert!(settings_activity.contains("FoTokCommentFilterUi;->commentFilterPage"));
    assert!(feed_filter.contains("fotok.ads"));
    assert!(feed_filter.contains(".method public static shouldShowAiButton(Z)Z"));
    assert!(
        feed_filter.contains(".method public static filterList(Ljava/util/List;)Ljava/util/List;")
    );
    assert!(feed_filter.contains("fotok.ai_button"));
    assert!(feed_filter.contains("Aweme;->isAd()Z"));
    assert!(feed_filter.contains("Aweme;->getAwemeRawAd()"));
    assert!(feed_filter.contains("fotok.hide_ads"));
    assert!(feed_filter.contains("FoTokTikTokYouFilter;->shouldHideAweme"));
    assert!(bridge_dir.join("FoTokAbOverrides.smali").is_file());

    let tiktok_you_filter = fs::read_to_string(bridge_dir.join("FoTokTikTokYouFilter.smali"))
        .expect("read TikTok You filter smali");
    for sticker_id in [
        "207994796531460",
        "223513808472580",
        "44782315868429",
        "241100700169220",
        "52494505007366",
        "51291201061638",
    ] {
        assert!(
            tiktok_you_filter.contains(sticker_id),
            "missing blocked TikTok You sticker: {sticker_id}"
        );
    }
    for pattern_fragment in [
        r#"tik[\\s_-]*tok[\\s_-]*you"#,
        r#"tik[\\s_-]*you[\\s_-]*tok"#,
        "ttu",
        r#"тт[\\s_-]*ю"#,
        r#"тик[\\s_-]*ток[\\s_-]*ю"#,
        r#"тт[\\s_-]*йоу"#,
    ] {
        assert!(
            tiktok_you_filter.contains(pattern_fragment),
            "missing TikTok You text pattern: {pattern_fragment}"
        );
    }
    assert!(tiktok_you_filter.contains("fotok.enabled"));
    assert!(tiktok_you_filter.contains("fotok.tiktok_you"));
    assert!(tiktok_you_filter.contains("Aweme;->getDesc()Ljava/lang/String;"));
    assert!(tiktok_you_filter.contains("Aweme;->getTitle()Ljava/lang/String;"));
    assert!(tiktok_you_filter.contains("a:sticker_id"));
    assert!(comment_filter.contains("fotok.tiktok_you"));
    assert!(comment_filter.contains("CommentStickerStruct;->getId()Ljava/lang/String;"));

    let sticker_bypass = fs::read_to_string(bridge_dir.join("FoTokStickerModerationBypass.smali"))
        .expect("read sticker bypass smali");
    assert!(sticker_bypass.contains("FoTokTikTokYouFilter;->shouldHideStickerTemplate"));
    assert!(sticker_bypass.contains("Ljava/util/Collections;->emptyList()Ljava/util/List;"));

    let init_provider = fs::read_to_string(bridge_dir.join("FoTokInitProvider.smali"))
        .expect("read init provider smali");
    assert!(init_provider.contains("FoTokTikTokYouFilter;->init(Landroid/content/Context;)V"));

    let ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read active settings UI");
    assert!(ui.contains(r#"const-string v4, "fotok.ads""#));
    assert!(ui.contains(r#"const-string v4, "fotok.ai_button""#));
    assert!(ui.contains(r#"const-string v4, "fotok.tiktok_you""#));
    let tiktok_you_row = ui
        .split_once(r#"const-string v4, "fotok.tiktok_you""#)
        .and_then(|(_, remainder)| remainder.split_once("invoke-static/range"))
        .map(|(row, _)| row)
        .expect("read TikTok You toggle row");
    assert!(tiktok_you_row.contains("const/4 v5, 0x0"));
    assert!(ui.contains("Скрыть рекламу*"));
    assert!(ui.contains("Реклама в ленте"));
    assert!(ui.contains("Скрыть контент TikTok You"));
    assert!(ui.contains("Видео по названию и описанию, а также стикеры"));
    assert!(ui.contains("Скрыть AI-кнопку*"));
    assert!(ui.contains("Кнопка чата AI в ленте"));
    assert!(ui.contains("Скрыть фото в ленте*"));
    assert!(ui.contains("Фото в ленте"));
    assert!(ui.contains("Фильтрация комментариев"));
    assert!(ui.contains("Медиа отдельно; правила по словам, длине и счётчикам"));
    assert!(ui.contains("FoTokCommentFilterMenuClick"));
    assert_eq!(ui.matches("fotok.comment_photo").count(), 1);
    assert_eq!(ui.matches("fotok.comment_sticker").count(), 1);
    assert!(ui.contains("fotok.quick.voice_comments"));
    assert!(ui.contains("fotok.quick.video_3x_speed"));
    assert!(ui.contains("fotok.playback.hold_slide_2x_lock"));
    assert!(ui.contains("fotok.quick.fyp_auto_scroll"));
    assert!(ui.contains("fotok.quick.background_play"));
    assert!(ui.contains("fotok.quick.auto_translate"));
    assert!(!ui.contains("fotok.http_log.enabled"));
    assert!(ui.contains("FoTokNewsClick"));
    assert!(ui.contains("Подписывайтесь"));
    assert!(!ui.contains("@FoTok_vf"));
    assert!(!ui.contains("fotok.quick.hide_commerce"));
    assert!(!ui.contains("enable_ecommerce_card"));
    assert!(!ui.contains("фото-постов"));
    assert!(!ui.contains("фото-комменты"));
    assert!(!ui.contains("live-постов"));
    assert!(ui.contains("Автоматически продлевает серии"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_count_override_control() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "count-override-control"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let count_override = fs::read_to_string(bridge_dir.join("FoTokCountOverride.smali"))
        .expect("read count override smali");
    let init_provider = fs::read_to_string(bridge_dir.join("FoTokInitProvider.smali"))
        .expect("read init provider smali");
    let toggle_click = fs::read_to_string(bridge_dir.join("FoTokToggleClick.smali"))
        .expect("read toggle click smali");
    let ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read active settings UI");

    for key in [
        "fotok.hide_count.views",
        "fotok.hide_count.likes",
        "fotok.hide_count.comments",
        "fotok.hide_count.replies",
        "fotok.hide_count.reposts",
        "fotok.hide_count.saves",
    ] {
        assert!(count_override.contains(key));
        assert!(ui.contains(key));
    }
    assert!(!count_override.contains("fotok.counts_666"));
    assert!(!ui.contains("fotok.counts_666"));
    assert!(!ui.contains("Счётчики 666"));
    assert!(count_override.contains("const-wide/16 p0, 0x0"));
    assert!(count_override.contains("const/4 p0, 0x0"));
    assert!(init_provider.contains("FoTokCountOverride;->init(Landroid/content/Context;)V"));
    assert!(toggle_click.contains("FoTokCountOverride;->init(Landroid/content/Context;)V"));
    assert!(ui.contains("Скрыть просмотры"));
    assert!(ui.contains("Скрыть лайки"));
    assert!(ui.contains("Скрыть комментарии"));
    assert!(ui.contains("Скрыть ответы"));
    assert!(ui.contains("Скрыть репосты"));
    assert!(ui.contains("Скрыть сохранения"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_fotok_font_controls() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "font-controls"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    assert!(bridge_dir.join("FoTokFont.smali").is_file());
    assert!(bridge_dir.join("FoTokFontPickClick.smali").is_file());
    assert!(bridge_dir.join("FoTokFontDownloadClick.smali").is_file());
    assert!(bridge_dir.join("FoTokFontDownloadRunnable.smali").is_file());
    assert!(bridge_dir.join("FoTokFontResetClick.smali").is_file());
    assert!(bridge_dir.join("FoTokRestartClick.smali").is_file());
    let restart = fs::read_to_string(bridge_dir.join("FoTokRestartClick.smali"))
        .expect("read restart click smali");
    assert!(restart.contains("getLaunchIntentForPackage(Ljava/lang/String;)"));
    assert!(restart.contains("makeRestartActivityTask(Landroid/content/ComponentName;)"));
    assert!(restart.contains("Landroid/app/PendingIntent;->getActivity"));
    assert!(restart.contains("Landroid/app/AlarmManager;->set(IJ"));
    assert!(restart.contains("Landroid/os/SystemClock;->elapsedRealtime()J"));
    assert!(restart.contains("Landroid/os/Process;->killProcess(I)V"));
    assert!(restart.contains("Не удалось перезапустить TikTok"));
    assert!(!restart.contains("Запусти его снова"));
    assert!(bridge_dir.join("FoTokFontMenuClick.smali").is_file());
    assert!(bridge_dir.join("FoTokFontPreviewRow.smali").is_file());
    assert!(bridge_dir.join("FoTokSystemFontClick.smali").is_file());
    assert!(bridge_dir.join("FoTokFontUi.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartMenuClick.smali").is_file());
    assert!(bridge_dir.join("FoTokSmartUi.smali").is_file());
    assert!(bridge_dir.join("FoTokBetaFlagsClick.smali").is_file());
    assert!(bridge_dir.join("FoTokBetaFlagsUi.smali").is_file());
    assert!(bridge_dir.join("FoTokIconDrawable.smali").is_file());
    assert!(bridge_dir.join("FoTokIconPaths.smali").is_file());
    assert!(bridge_dir.join("FoTokSolarIconPaths.smali").is_file());
    assert!(bridge_dir.join("FoTokIconPackAsset.smali").is_file());
    assert!(bridge_dir.join("FoTokIconPackRuntime.smali").is_file());
    assert!(!bridge_dir.join("FoTokIconPackApplyRunnable.smali").exists());
    assert!(bridge_dir.join("FoTokIconPackClick.smali").is_file());
    assert!(bridge_dir.join("FoTokIconPackOpenClick.smali").is_file());
    assert!(bridge_dir.join("FoTokIconPackUi.smali").is_file());
    assert!(bridge_dir.join("FoTokAbCustomClick.smali").is_file());
    assert!(bridge_dir.join("FoTokAbCustomSaveClick.smali").is_file());
    assert!(bridge_dir.join("FoTokFakeStreakClick.smali").is_file());
    let fake_streak = fs::read_to_string(bridge_dir.join("FoTokFakeStreakClick.smali"))
        .expect("read fake streak bridge");
    assert!(!fake_streak.contains("LX/C1444705l8;"));
    assert!(!fake_streak.contains("LX/C21427418tN;"));

    let ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read active settings UI");
    assert!(ui.contains("Шрифты"));
    assert!(!ui.contains("fotok.rss.enabled"));
    assert!(!ui.contains("fotok.view_inspector"));
    assert!(ui.contains("Цвета интерфейса и лайков"));
    assert!(ui.contains("FoTokColorMenuClick;-><init>(Landroid/content/Context;)V"));
    assert!(ui.contains("Beta и отладка"));
    assert!(!ui.contains("fotok.beta"));
    assert!(!ui.contains("Включить бета функции"));
    assert!(ui.contains(r#"const-string v11, "smart""#));
    assert!(ui.contains("Перезапустить TikTok"));
    assert!(!ui.contains("CARD: ПЕРЕЗАПУСК"));
    assert!(ui.contains("Инфо об устройстве"));
    assert!(ui.contains("Устройство, версии и настройки FoTok"));
    assert_eq!(ui.matches("Beta").count(), 1);
    assert!(!ui.contains("Хуки JSON"));
    assert!(ui.contains("FoTokFontMenuClick;-><init>(Landroid/content/Context;)V"));
    assert!(ui.contains("FoTokRestartClick;-><init>(Landroid/content/Context;)V"));
    let news_position = ui.find("FoTokNewsClick").expect("FoTok news row");
    let logs_position = ui.find("FoTokOpenLogsClick").expect("logs row");
    let device_info_position = ui.find("FoTokDeviceInfoClick").expect("device info row");
    let credits_position = ui.find("FoTokCreditsClick").expect("credits row");
    assert!(news_position < logs_position);
    assert!(logs_position < device_info_position);
    assert!(device_info_position < credits_position);

    let activity = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read settings activity smali");
    assert!(
        activity.contains("FoTokSmartUi;->smartPage(Landroid/app/Activity;)Landroid/view/View;")
    );
    assert!(activity.contains("ab_flags"));
    assert!(activity.contains(r#"const-string v1, "icons""#));
    assert!(
        activity.contains("FoTokIconPackUi;->iconPage(Landroid/app/Activity;)Landroid/view/View;")
    );
    assert!(
        activity.contains(
            "FoTokBetaFlagsUi;->betaFlagsPage(Landroid/app/Activity;)Landroid/view/View;"
        )
    );

    let smart_ui =
        fs::read_to_string(bridge_dir.join("FoTokSmartUi.smali")).expect("read smart UI smali");
    assert!(smart_ui.contains("Beta"));
    assert!(smart_ui.contains("A/B flags"));
    assert!(smart_ui.contains("FoTokBetaFlagsClick;-><init>(Landroid/content/Context;)V"));
    assert!(!smart_ui.contains("TEST GROUP"));
    assert!(!smart_ui.contains("fotok.groups.enabled"));
    assert!(!smart_ui.contains("Beta: moderated stickers"));
    assert!(!smart_ui.contains("fotok.beta.show_moderated_stickers"));
    assert!(smart_ui.contains(r#"JSON-\u0445\u0443\u043a\u0438"#));
    assert!(smart_ui.contains("FoTokSmartClick;-><init>(Landroid/content/Context;)V"));
    assert!(!smart_ui.contains("FoTokIconPackOpenClick"));
    assert!(!smart_ui.contains("FoTokAppIconUi;->iconCard"));
    assert!(!smart_ui.contains("fotok.deleted.enabled"));
    let ab_flags_position = smart_ui.find("FoTokBetaFlagsClick").expect("A/B flags row");
    let json_hooks_position = smart_ui.find("FoTokSmartClick").expect("JSON hooks row");
    assert!(ab_flags_position < json_hooks_position);
    assert!(!smart_ui.contains("FoTokTheme"));
    assert!(smart_ui.contains(r#"UI \u0438\u043d\u0441\u043f\u0435\u043a\u0442\u043e\u0440"#));
    assert!(smart_ui.contains("fotok.view_inspector"));
    assert!(smart_ui.contains("HTTP/WS logcat"));
    assert!(smart_ui.contains("fotok.http_log.enabled"));
    assert!(smart_ui.contains("fotok.rss.enabled"));
    assert!(smart_ui.contains(r#"\u0418\u0441\u0442\u043e\u0447\u043d\u0438\u043a\u0438 RSS"#));
    assert!(smart_ui.contains(
            r#"\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043d\u043e\u0432\u043e\u0441\u0442\u0438"#
        ));
    assert!(smart_ui.contains("FoTok news"));
    assert!(smart_ui.contains("FoTokRssUiClick;-><init>(Landroid/content/Context;I)V"));
    assert!(smart_ui.contains("FoTokRssCheckClick;-><init>(Landroid/content/Context;)V"));

    let beta_flags_ui = fs::read_to_string(bridge_dir.join("FoTokBetaFlagsUi.smali"))
        .expect("read beta flags UI smali");
    assert!(!beta_flags_ui.contains("HTTP/WS logcat"));
    assert!(!beta_flags_ui.contains("fotok.http_log.enabled"));
    assert!(beta_flags_ui.contains("fotok.ab."));
    assert!(beta_flags_ui.contains("FoTok presets"));
    assert!(beta_flags_ui.contains("addNewThemeToggle"));
    assert!(beta_flags_ui.contains("fotok.quick.new_theme"));
    assert!(beta_flags_ui.contains("Новая тема TikTok*"));
    assert!(beta_flags_ui.contains("Навигация, диалоги, профиль, комментарии и входящие"));
    assert!(!beta_flags_ui.contains("fotok.quick.voice_comments"));
    assert!(!beta_flags_ui.contains("fotok.quick.video_3x_speed"));
    assert!(!beta_flags_ui.contains("fotok.quick.fyp_auto_scroll"));
    assert!(!beta_flags_ui.contains("fotok.quick.background_play"));
    assert!(!beta_flags_ui.contains("fotok.quick.auto_translate"));
    assert!(beta_flags_ui.contains("fotok.quick.upload_quality"));
    assert!(beta_flags_ui.contains("Upload 2K/4K High Quality"));
    assert!(beta_flags_ui.contains("TikTok may still re-encode"));
    assert!(beta_flags_ui.contains("Custom boolean flags"));
    assert!(beta_flags_ui.contains("FoTokAbCustomClick"));
    assert!(beta_flags_ui.contains("enable_high_quality_video"));
    assert!(beta_flags_ui.contains("studio_editor_pro_add_magic_tab_in_pugc"));
    assert!(beta_flags_ui.contains("ec_sv_ai_dubbing_enable"));
    assert!(beta_flags_ui.contains("enable_t_im_chat_everyone"));
    assert!(beta_flags_ui.contains("mini_drama_innerfeed_video_play_enable"));
    assert!(!beta_flags_ui.contains("FoTokIconPackOpenClick"));
    assert!(!beta_flags_ui.contains("Material Symbols, Simple Icons"));
    assert!(!beta_flags_ui.contains("Solar Icons"));
    let new_theme_row = beta_flags_ui
        .split_once(".method private static addNewThemeToggle")
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find new-theme toggle row");
    assert!(new_theme_row.contains("const/4 v4, 0x1"));
    let new_theme_position = beta_flags_ui
        .find("FoTokBetaFlagsUi;->addNewThemeToggle")
        .expect("new-theme preset row");
    let custom_overrides_position = beta_flags_ui
        .find(r#"const-string v6, "Custom overrides""#)
        .expect("custom overrides card");
    assert!(new_theme_position < custom_overrides_position);

    let news_click =
        fs::read_to_string(bridge_dir.join("FoTokNewsClick.smali")).expect("read FoTok news click");
    assert!(news_click.contains("https://t.me/FoTok_vf"));
    assert!(news_click.contains("android.intent.action.VIEW"));

    let http_connection = fs::read_to_string(bridge_dir.join("FoTokHttpConnection.smali"))
        .expect("read HTTP connection smali");
    assert!(http_connection.contains(
            ".method public constructor <init>(Ljava/net/HttpURLConnection;Ljava/lang/String;)V\n    .registers 4"
        ));
    assert!(http_connection.contains(".method public setRequestPriority(I)V"));
    assert!(http_connection.contains(".method public setRequestFlag(I)V"));
    assert!(http_connection.contains(".method public enableFixCancelRequestReport()V"));
    assert!(http_connection.contains(".method public logRequestBytes([B)V"));
    assert!(http_connection.contains("array-length v0, p1"));
    let log_request_bytes = http_connection
        .split(".method public logRequestBytes([B)V")
        .nth(1)
        .and_then(|content| content.split(".end method").next())
        .expect("find logRequestBytes body");
    assert!(!log_request_bytes.contains("requestLogged:Z"));
    let http_output_stream = fs::read_to_string(bridge_dir.join("FoTokHttpOutputStream.smali"))
        .expect("read HTTP output stream smali");
    assert!(http_output_stream.contains(
            ".method public constructor <init>(Ljava/io/OutputStream;Ldev/fotok/bridge/FoTokHttpConnection;)V\n    .registers 4"
        ));
    assert!(http_output_stream.contains("FoTokHttpConnection;->logRequestBytes([B)V"));
    let ws_logger =
        fs::read_to_string(bridge_dir.join("FoTokWsLogger.smali")).expect("read WS logger");
    assert!(ws_logger.contains("[WS] send channel_id="));
    assert!(ws_logger.contains("payload_b64="));
    let ab_overrides = fs::read_to_string(bridge_dir.join("FoTokAbOverrides.smali"))
        .expect("read AB overrides smali");
    assert!(ab_overrides.contains("fotok.ab.custom.boolean"));
    assert!(ab_overrides.contains("enable_ecommerce_card"));
    assert!(ab_overrides.contains("ec_fyp_register_no_limit"));
    assert!(ab_overrides.contains("dm_customize_message_bubble"));
    assert!(ab_overrides.contains("studio_publish_hashtag_max_limit"));
    assert!(ab_overrides.contains("fotok.quick.upload_quality"));
    assert!(ab_overrides.contains("isUploadQualityBooleanKey"));
    assert!(ab_overrides.contains("isUploadQualityIntegerKey"));
    assert!(ab_overrides.contains("uploadQualityBooleanValue(Z)Z"));
    assert!(ab_overrides.contains("uploadQualityIntegerValue(I)I"));
    let boolean_value_method = ab_overrides
        .split_once(".method public static booleanValue(Ljava/lang/String;Z)Z")
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find boolean override entry point");
    for translation_key in [
        "comment_auto_translation_btn_avoid_like_btn",
        "comment_auto_translation_display_button_under_dnt",
        "comment_auto_translation_enabled",
        "comment_auto_translation_not_translate_by_default",
    ] {
        assert!(
            boolean_value_method.contains(translation_key),
            "auto-translation preset must handle {translation_key}"
        );
    }
    let manual_translation_branch = boolean_value_method
        .split_once(r#"const-string v0, "comment_auto_translation_not_translate_by_default""#)
        .and_then(|(_, content)| content.split_once("\n    :translation_enable_flags\n"))
        .map(|(branch, _)| branch)
        .expect("find manual comment-translation branch");
    assert!(manual_translation_branch.contains("fotok.quick.auto_translate"));
    assert!(manual_translation_branch.contains("xor-int/lit8 p1, v0, 0x1"));
    assert_eq!(
        boolean_value_method
            .matches("comment_auto_translation_not_translate_by_default")
            .count(),
        1
    );
    let new_theme_method = ab_overrides
        .split_once(
            ".method private static newThemeIntegerValue(Ljava/lang/String;)Ljava/lang/Integer;",
        )
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find new-theme integer override method");
    let default_integer_method = ab_overrides
        .split_once(
            ".method private static defaultIntegerValue(Ljava/lang/String;)Ljava/lang/Integer;",
        )
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find default integer override method");
    let new_theme_integer_flags = [
        ("new_bottom_tab_icon2", ":value_two"),
        ("tux_dialog_style_upgrade", ":value_one"),
        ("tux_profile_icon_update", ":value_one"),
        ("long_press_profile_aweme_gesture_exp", ":value_three"),
        ("enable_favorite_long_click", ":value_two"),
        ("dm_customize_message_bubble", ":value_one"),
        ("photo_comment_new_anim", ":value_one"),
        ("comment_sort_opt_style", ":value_one"),
        ("auchor_with_new_sort", ":value_one"),
        ("anchor_with_new_sort", ":value_one"),
        ("comment_hate_opt", ":value_one"),
        ("tt_comment_hate_animation_opt", ":value_two"),
        ("inbox_request_filter_icon_exp", ":value_one"),
        ("enable_inbox_activity_classification", ":value_one"),
        ("inbox_filter_unread_count_opt", ":value_one"),
        ("inbox_bb_archive_enable", ":value_one"),
        ("creator_inbox_follower_activity_merge", ":value_one"),
        ("creator_inbox_dm_tab", ":value_one"),
        ("creator_inbox_dm_tab_name", ":value_one"),
        ("creator_inbox_experiment", ":value_one"),
        ("professional_creator_inbox", ":value_one"),
        ("add_comments_to_favorites", ":value_three"),
        ("audio_comment_publish", ":value_one"),
        ("comment_auto_translation_consumer_style", ":value_one"),
    ];
    assert_eq!(
        new_theme_method.matches("const-string v1,").count(),
        new_theme_integer_flags.len()
    );
    for (flag, expected_value_label) in new_theme_integer_flags {
        let quoted_flag = format!(r#""{flag}""#);
        assert_eq!(
            new_theme_method.matches(&quoted_flag).count(),
            1,
            "new-theme preset must list {flag} exactly once"
        );
        let flag_position = new_theme_method
            .find(&quoted_flag)
            .expect("new-theme flag mapping");
        let mapping_tail = &new_theme_method[flag_position..];
        let next_flag_position = mapping_tail
            .find("\n    const-string v1,")
            .unwrap_or(mapping_tail.len());
        assert!(
            mapping_tail[..next_flag_position].contains(expected_value_label),
            "new-theme preset must map {flag} through {expected_value_label}"
        );
        assert!(
            !default_integer_method.contains(&quoted_flag),
            "{flag} must not remain in unconditional integer defaults"
        );
    }
    let int_value_method = ab_overrides
        .split_once(".method public static intValue(Ljava/lang/String;I)I")
        .and_then(|(_, content)| content.split_once(".end method"))
        .map(|(method, _)| method)
        .expect("find integer override entry point");
    assert!(int_value_method.contains(".registers 5"));
    assert!(int_value_method.contains("fotok.quick.new_theme"));
    assert!(int_value_method.contains("const/4 v2, 0x1"));
    let new_theme_override_position = int_value_method
        .find("newThemeIntegerValue")
        .expect("new-theme override call");
    let upload_quality_position = int_value_method
        .find("isUploadQualityIntegerKey")
        .expect("upload-quality override call");
    assert!(new_theme_override_position < upload_quality_position);
    for quality_key in [
        "enable_high_quality_video",
        "enable_4k_import",
        "enable_4k_import_benchmark",
        "studio_2k_4k_remus_video_res_enable",
        "studio_2k_4k_remus_video_res_value",
        "studio_enable_HDR_full_link",
        "studio_enable_hdr_full_link",
        "studio_is_enable_record_hdr",
        "ve_enable_record_hevc",
    ] {
        assert!(
            ab_overrides.contains(quality_key),
            "upload-quality preset must override {quality_key}"
        );
    }

    let smart_dispatcher = fs::read_to_string(bridge_dir.join("FoTokSmartDispatcher.smali"))
        .expect("read smart dispatcher smali");
    assert!(smart_dispatcher.contains("createObject"));
    assert!(smart_dispatcher.contains("executeRequest"));
    assert!(smart_dispatcher.contains("steps"));
    assert!(smart_dispatcher.contains("getField"));
    assert!(smart_dispatcher.contains("setField"));
    assert!(smart_dispatcher.contains("showResult"));
    assert!(smart_dispatcher.contains("classForName"));

    let smart_click =
        fs::read_to_string(bridge_dir.join("FoTokSmartClick.smali")).expect("read smart click");
    assert!(smart_click.contains(r#"const-string v2, "reflect.invoke""#));
    assert!(smart_click.contains("JSON payload"));
    assert!(!smart_click.contains("fotok.smart.name"));
    assert!(!smart_click.contains("reflect.invoke или class#method"));
    assert!(!smart_click.contains("setSingleLine(Z)V"));
    assert!(smart_click.contains(
        "FoTokSmartRunClick;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V"
    ));

    let smart_run_click = fs::read_to_string(bridge_dir.join("FoTokSmartRunClick.smali"))
        .expect("read smart run click");
    assert!(smart_run_click.contains(r#"const-string p2, "reflect.invoke""#));
    assert!(smart_run_click.contains("fotok.smart.payload"));
    assert!(!smart_run_click.contains("fotok.smart.name"));
    assert!(!smart_run_click.contains("nameInput"));
    assert!(!smart_run_click.contains(
            "method public constructor <init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V"
        ));

    let font_ui =
        fs::read_to_string(bridge_dir.join("FoTokFontUi.smali")).expect("read Font UI smali");
    assert!(font_ui.contains("Загрузить свой шрифт"));
    assert!(font_ui.contains("Сбросить шрифт"));
    assert!(font_ui.contains("Свои шрифты"));
    assert!(font_ui.contains("Системные шрифты"));
    assert!(!font_ui.contains("Montserrat"));
    assert!(!font_ui.contains("Noto Sans"));
    assert!(!font_ui.contains("Poppins"));
    assert!(!font_ui.contains("JetBrains Mono"));
    assert!(font_ui.contains("FoTokFontPickClick;-><init>(Landroid/app/Activity;)V"));
    assert!(font_ui.contains("FoTokFontResetClick;-><init>(Landroid/content/Context;)V"));
    assert!(font_ui.contains("if-nez v6, :load_list"));
    assert!(font_ui.contains("FoTokUi;->statusBarHeight(Landroid/content/Context;)I"));
    assert!(
        font_ui.contains("FoTokUi;->toolbarDivider(Landroid/content/Context;Z)Landroid/view/View;")
    );
    assert!(font_ui.contains("FoTokFontPreviewRow;->create("));
    assert!(
        font_ui.contains(
            "FoTokSystemFontClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V"
        )
    );

    let activity = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read settings activity smali");
    assert!(activity.contains("if-nez v1, :show_fonts"));
    assert!(activity.contains("if-nez v1, :show_colors"));
    assert!(activity.contains("if-nez v0, :show_ab_flags"));
    assert!(activity.contains("onActivityResult(IILandroid/content/Intent;)V"));
    assert!(
        activity.contains("FoTokFontUi;->fontsPage(Landroid/app/Activity;)Landroid/view/View;")
    );
    assert!(
        activity.contains(
            "FoTokFont;->saveFromResult(Landroid/app/Activity;ILandroid/content/Intent;)Z"
        )
    );

    let version_text = fs::read_to_string(bridge_dir.join("FoTokVersionText.smali"))
        .expect("read version text smali");
    assert!(version_text.contains("FoTokFont;->apply(Landroid/widget/TextView;)V"));

    let font =
        fs::read_to_string(bridge_dir.join("FoTokFont.smali")).expect("read font bridge smali");
    assert!(font.contains("fotok.font_path"));
    assert!(font.contains("createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;"));

    let ui = fs::read_to_string(bridge_dir.join("FoTokUi.smali")).expect("read UI smali");
    assert!(ui.contains("FoTokFont;->apply(Landroid/widget/TextView;)V"));

    let custom_click = fs::read_to_string(bridge_dir.join("FoTokFontCustomClick.smali"))
        .expect("read custom click smali");
    assert!(custom_click.contains(
        "method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V"
    ));
    assert!(custom_click.contains("method public onLongClick(Landroid/view/View;)Z"));
    assert!(
        custom_click.contains("FoTokFont;->savePath(Landroid/content/Context;Ljava/lang/String;)V")
    );
    assert!(
        custom_click.contains(
            "FoTokFontDeleteClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V"
        )
    );

    let system_click = fs::read_to_string(bridge_dir.join("FoTokSystemFontClick.smali"))
        .expect("read system click smali");
    assert!(
        system_click.contains("FoTokFont;->savePath(Landroid/content/Context;Ljava/lang/String;)V")
    );

    let delete_click = fs::read_to_string(bridge_dir.join("FoTokFontDeleteClick.smali"))
        .expect("read delete click smali");
    assert!(delete_click.contains(
        "method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V"
    ));
    assert!(delete_click.contains("Шрифт удален"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_deleted_direct_message_archive() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "deleted-direct-messages"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let archive_class_files = [
        "FoTokDeletedMessages.smali",
        "FoTokDeletedMessages$1.smali",
        "FoTokDeletedMessages$DownloadedMedia.smali",
        "FoTokDeletedMessages$MediaTask.smali",
        "FoTokDeletedMessages$MessageIdentity.smali",
        "FoTokDeletedMessages$OpenSpan.smali",
        "FoTokDeletedMessages$PlayerCleanup.smali",
        "FoTokDeletedMessages$Snapshot.smali",
        "FoTokDeletedMessages$StickerBinding.smali",
        "FoTokDeletedMessages$ToastTask.smali",
        "FoTokDeletedMessages$WorkerTask.smali",
        "FoTokArchiveTask.smali",
    ];
    for file_name in &archive_class_files {
        assert!(bridge_dir.join(file_name).is_file(), "{file_name}");
    }

    let archive = fs::read_to_string(bridge_dir.join("FoTokDeletedMessages.smali"))
        .expect("read deleted-message archive bridge");
    for file_name in archive_class_files.iter().skip(1) {
        let inner_class = fs::read_to_string(bridge_dir.join(file_name))
            .unwrap_or_else(|error| panic!("read {file_name}: {error}"));
        for line in inner_class.lines() {
            let Some((_, accessor_signature)) = line.split_once("FoTokDeletedMessages;->access$")
            else {
                continue;
            };
            let method_signature = format!("access${}", accessor_signature.trim());
            assert!(
                archive.contains(&format!(".method static synthetic {method_signature}")),
                "{file_name} calls missing {method_signature}"
            );
        }
    }
    assert!(archive.contains("fotok.deleted.enabled"));
    let identity =
        fs::read_to_string(bridge_dir.join("FoTokDeletedMessages$MessageIdentity.smali"))
            .expect("read message identity");
    assert!(identity.contains("getConversationType"));
    assert!(archive.contains("CREATE TABLE IF NOT EXISTS message_snapshots"));
    assert!(archive.contains("idx_fotok_deleted_recalled_at"));
    assert!(archive.contains("idx_fotok_deleted_staging"));
    assert!(archive.contains("idx_fotok_deleted_local_media"));
    assert!(archive.contains("SQLiteDatabase;->openDatabase"));
    assert!(archive.contains("Deleted-message database opened with WAL"));
    assert!(!archive.contains("SQLiteDatabase;->openOrCreateDatabase"));
    assert!(!archive.contains("SQLiteDatabase;->enableWriteAheadLogging"));
    assert!(!archive.contains("PRAGMA busy_timeout"));
    assert!(archive.contains("live_url"));
    assert!(archive.contains("stream_url"));
    assert!(archive.contains("X.0AUo"));
    assert!(archive.contains("com.ss.android.ugc.aweme.framework.services.ServiceManager"));
    assert!(!archive.contains("X.0hiv"));
    assert!(archive.contains(".field private static final RECALL_MESSAGE_TYPE:I = 0xc365"));
    assert!(archive.contains("collectBinaryUrls"));
    assert!(archive.contains("collectUrlsFromText"));
    assert!(archive.contains("readVarint"));
    assert!(archive.contains("stickerPreviewDrawable"));
    assert!(archive.contains("applyStickerPreview"));
    assert!(archive.contains("Landroid/widget/TextView;->setCompoundDrawablesRelative"));
    assert!(!archive.contains("Landroid/text/style/ImageSpan;"));
    assert!(archive.contains("reserveStickerPreviewSpace"));
    assert!(archive.contains("Landroid/widget/TextView;->setMinHeight(I)V"));
    assert!(!archive.contains("Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V"));
    assert!(archive.contains("preferredVideoRemoteUrl"));
    assert!(archive.contains("isVideoNavigationUri"));
    assert!(archive.contains("itemIdFromText"));
    assert!(archive.contains("binaryStickerUrl"));
    assert!(archive.contains("wireStickerUrls"));
    assert!(archive.contains("X.1I3c"));
    assert!(archive.contains("sticker_card"));
    assert!(archive.contains("url_list"));
    assert!(archive.contains("findProtoString"));
    assert!(archive.contains("https://www.tiktok.com/@_/video/"));
    assert!(archive.contains("enrichRecalledSticker"));
    assert!(archive.contains("discardInvalidStickerMedia"));
    assert!(archive.contains("scheduleMediaCache"));
    assert!(archive.contains("persistMediaMetadata"));
    assert!(archive.contains(concat!(
        "collectUrlsFromText(Ljava/lang/String;",
        "Ljava/util/List;)V"
    )));
    assert!(archive.contains("Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent"));

    let video_url_method = archive
        .split(concat!(
            ".method private static preferredVideoRemoteUrl(",
            "Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;",
            "Ljava/util/List;)Ljava/lang/String;"
        ))
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-video URL selection");
    assert!(video_url_method.contains("isVideoNavigationUri"));
    assert!(video_url_method.contains("itemIdFromText"));
    assert!(!video_url_method.contains("preferredRemoteUrl"));

    let media_type_method = archive
        .split(".method private static mediaKindForMessageType(I)Ljava/lang/String;")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-message media type mapping");
    for message_type in [
        "0x2", "0x3", "0x4", "0x5", "0x70b", "0x70d", "0x711", "0x715", "0x2712", "0x2713",
        "0x2714", "0x2716", "0x271b",
    ] {
        assert!(media_type_method.contains(message_type), "{message_type}");
    }
    for media_kind in ["sticker", "voice", "image", "video"] {
        assert!(media_type_method.contains(media_kind), "{media_kind}");
    }

    let preview_method = archive
        .split(
            ".method private static preview(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;",
        )
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-message preview formatter");
    assert!(
        preview_method.find("sticker").expect("sticker preview")
            < preview_method.find("findText").expect("text preview")
    );

    let observe_method = archive
        .split(".method private static observeInternal(Ljava/lang/Object;)V")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-message observer");
    assert!(observe_method.contains("FoTokMessageJson;->submitArchive("));
    assert!(!observe_method.contains("->capture("));
    assert!(!observe_method.contains("->invoke("));
    let task = fs::read_to_string(bridge_dir.join("FoTokArchiveTask.smali")).unwrap();
    assert!(task.contains("FoTokMessageJson;->copyForArchive("));
    assert!(task.contains("FoTokDeletedMessages;->processOnWorker("));
    let worker = archive
        .split(".method static processOnWorker(")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .unwrap();
    assert!(worker.find("->capture(").unwrap() < worker.find("->persistRecall(").unwrap());
    assert!(worker.contains("0xc365"));

    let capture_method = archive
        .split(".method private static capture(Ljava/lang/Object;")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-message capture");
    assert!(capture_method.contains("FoTokDeletedMessages;->persist("));
    assert!(!capture_method.contains("->execute("));
    assert!(!capture_method.contains("FoTokDeletedMessages$Snapshot;->recalled:Z"));
    assert!(!capture_method.contains("FoTokDeletedMessages$Snapshot;->deleted:Z"));
    assert!(!capture_method.contains("ConcurrentHashMap;->containsKey"));

    let media_task = fs::read_to_string(bridge_dir.join("FoTokDeletedMessages$MediaTask.smali"))
        .expect("read deleted-message media task");
    assert!(media_task.contains("0x4000000"));
    assert!(media_task.contains("0x800000"));
    assert!(!media_task.contains("video/mp2t"));
    assert!(!media_task.contains("video/webm"));
    assert!(media_task.contains("taskKey:Ljava/lang/String;"));
    assert!(media_task.contains("Ljava/util/concurrent/ConcurrentHashMap;->remove"));

    let snapshot = fs::read_to_string(bridge_dir.join("FoTokDeletedMessages$Snapshot.smali"))
        .expect("read deleted-message snapshot");
    assert!(snapshot.contains(concat!(
        "FoTokDeletedMessages;->detectMediaKind(",
        "Lorg/json/JSONObject;Lorg/json/JSONObject;I)Ljava/lang/String;"
    )));
    assert!(snapshot.contains("getContentPB"));
    assert!(snapshot.contains(concat!(
        "FoTokDeletedMessages;->binaryStickerUrl(",
        "Ljava/lang/Object;)Ljava/lang/String;"
    )));
    assert!(snapshot.contains(concat!(
        "FoTokDeletedMessages;->collectUrls(",
        "Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/util/List;"
    )));
    assert!(snapshot.contains(concat!(
        "FoTokDeletedMessages;->preferredVideoRemoteUrl(",
        "Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;",
        "Ljava/util/List;)Ljava/lang/String;"
    )));
    assert!(snapshot.contains("withRemoteMedia"));
    assert!(snapshot.contains(concat!(
        "FoTokDeletedMessages;->mediaKindForMessageType(I)",
        "Ljava/lang/String;"
    )));
    let snapshot_from_method = snapshot
        .split(concat!(
            ".method static from(Ljava/lang/Object;",
            "Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)",
            "Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;"
        ))
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-message snapshot capture");
    assert!(
        snapshot_from_method
            .find("mediaKindForMessageType")
            .expect("message-type media mapping")
            < snapshot_from_method
                .find("wireStickerUrls")
                .expect("sticker URL decoding")
    );
    let sticker_binding =
        fs::read_to_string(bridge_dir.join("FoTokDeletedMessages$StickerBinding.smali"))
            .expect("read deleted-message sticker binding");
    assert!(sticker_binding.contains("Ljava/lang/ref/WeakReference;"));
    assert!(sticker_binding.contains("Landroid/widget/TextView;->getText()"));
    let media_cache_method = snapshot
        .split(".method shouldCacheMedia(Landroid/content/Context;)Z")
        .nth(1)
        .and_then(|tail| tail.split(".end method").next())
        .expect("read deleted-message media-cache policy");
    assert!(media_cache_method.contains(r#"const-string v0, "sticker""#));
    assert!(media_cache_method.contains(r#"const-string v0, "voice""#));
    assert!(!media_cache_method.contains(r#"const-string v0, "video""#));
    assert!(!media_cache_method.contains(r#"const-string v0, "live""#));

    let message_json = fs::read_to_string(bridge_dir.join("FoTokMessageJson.smali"))
        .expect("read message JSON bridge");
    assert!(message_json.contains("FoTokDeletedMessages;->observe(Ljava/lang/Object;)V"));
    assert!(message_json.contains("FoTokArchiveTask;->submit("));
    assert!(message_json.contains("LX/0BVO;->clone()LX/0BVO;"));
    assert!(message_json.contains("LX/0BVO;->getConversationType()I"));
    assert!(message_json.contains(concat!(
        "const/4 v1, 0x1\n\n",
        "    if-ne v0, v1, :remember_only"
    )));

    let init_provider = fs::read_to_string(bridge_dir.join("FoTokInitProvider.smali"))
        .expect("read init provider bridge");
    assert!(init_provider.contains("FoTokDeletedMessages;->init(Landroid/content/Context;)V"));

    let section_ui =
        fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali")).expect("read section UI smali");
    assert!(!section_ui.contains("fotok.deleted.enabled"));
    assert!(section_ui.contains("FoTokCommentFilterMenuClick"));
    let privacy_ui = fs::read_to_string(bridge_dir.join("FoTokPrivacyUi.smali"))
        .expect("read privacy settings UI smali");
    assert!(privacy_ui.contains("fotok.deleted.enabled"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_writes_fotok_color_controls() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "color-controls"
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    assert!(bridge_dir.join("FoTokAccent.smali").is_file());
    assert!(bridge_dir.join("FoTokAccentView.smali").is_file());
    assert!(bridge_dir.join("FoTokColorMenuClick.smali").is_file());
    assert!(bridge_dir.join("FoTokColorApplyClick.smali").is_file());
    assert!(bridge_dir.join("FoTokColorPresetClick.smali").is_file());
    assert!(bridge_dir.join("FoTokColorScopeClick.smali").is_file());
    assert!(bridge_dir.join("FoTokColorResetClick.smali").is_file());
    assert!(bridge_dir.join("FoTokColorUi.smali").is_file());

    let ui_helpers = fs::read_to_string(bridge_dir.join("FoTokUi.smali")).expect("read UI helpers");
    assert!(ui_helpers.contains("FoTokAccent;->resolveInterface(Landroid/content/Context;)I"));

    let section_ui = fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali"))
        .expect("read appearance UI smali");
    assert!(section_ui.contains("Цвета интерфейса и лайков"));
    assert!(section_ui.contains("FoTokColorMenuClick;-><init>(Landroid/content/Context;)V"));
    assert!(section_ui.contains("FoTokIconPackOpenClick"));
    assert!(!section_ui.contains("FoTokTheme"));

    let activity = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read settings activity smali");
    assert!(activity.contains(r#"const-string v1, "colors""#));
    assert!(
        activity.contains("FoTokColorUi;->colorPage(Landroid/app/Activity;)Landroid/view/View;")
    );
    assert!(!activity.contains("0x10df"));
    assert!(!activity.contains("0x10e0"));
    assert!(!activity.contains("0x10e1"));
    assert!(!activity.contains("FoTokTheme"));
    assert!(activity.contains("FoTokIconPackUi;->iconPage"));
    assert!(
        activity.contains("FoTokSmartUi;->smartPage(Landroid/app/Activity;)Landroid/view/View;")
    );

    let accent =
        fs::read_to_string(bridge_dir.join("FoTokAccent.smali")).expect("read accent smali");
    assert!(accent.contains("fotok.accent.color"));
    assert!(accent.contains("fotok.accent.scope"));
    assert!(!accent.contains("FoTokTheme"));
    assert!(accent.contains("parseColor"));
    assert!(accent.contains("resolveInterface"));
    assert!(accent.contains("resolveLikes"));
    assert!(accent.contains("likes_comments"));
    assert!(accent.contains("resolveActions"));
    assert!(accent.contains("resolveComments"));
    assert!(accent.contains("resolveNavigation"));
    assert!(accent.contains("resolveProfile"));
    assert!(accent.contains("resolveMessages"));
    assert!(accent.contains("resolveLive"));
    assert!(accent.contains("resolveCreation"));

    let color_ui =
        fs::read_to_string(bridge_dir.join("FoTokColorUi.smali")).expect("read color UI smali");
    assert!(color_ui.contains("\\u0426\\u0432\\u0435\\u0442\\u0430"));
    assert!(color_ui.contains("HEX \\u0446\\u0432\\u0435\\u0442"));
    assert!(color_ui.contains("#FF2D55"));
    assert!(color_ui.contains("#FF9500"));
    assert!(color_ui.contains("#34C759"));
    assert!(color_ui.contains("#8E8E93"));
    assert!(color_ui.contains("#FF6F61"));
    assert!(color_ui.contains("#C2185B"));
    assert!(color_ui.contains("#B388FF"));
    assert!(color_ui.contains("#FFD700"));
    assert!(color_ui.contains("#80DEEA"));
    assert!(color_ui.contains("#AEEA00"));
    assert!(
        !color_ui
            .contains("\\u0418\\u043c\\u043f\\u043e\\u0440\\u0442 \\u0442\\u0435\\u043c\\u044b")
    );
    assert!(!color_ui.contains("FoTokThemePickClick;-><init>(Landroid/app/Activity;)V"));
    assert_eq!(color_ui.matches("# CARD 2: preset colors.").count(), 1);

    assert!(!color_ui.contains("goto/32 :fotok_color_reset_card"));
    for key in [
        "fotok.accent.likes",
        "fotok.accent.inbox",
        "fotok.accent.follow",
    ] {
        assert!(color_ui.contains(key));
        assert!(accent.contains(key));
    }
    assert!(color_ui.contains(
        "FoTokColorApplyClick;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V"
    ));

    let apply_click = fs::read_to_string(bridge_dir.join("FoTokColorApplyClick.smali"))
        .expect("read color apply click smali");
    assert!(apply_click.contains("FoTokAccent;->parseColor(Ljava/lang/String;)I"));
    assert!(apply_click.contains("FoTokAccent;->saveColor(Landroid/content/Context;I)V"));

    let accent_view = fs::read_to_string(bridge_dir.join("FoTokAccentView.smali"))
        .expect("read accent view smali");
    for method in [
        "applyLikeDrawablePairAfterStock",
        "beginLikeFrame",
        "endLikeFrame",
        "doubleTapLikeColor",
        "applyDoubleTapLikeDrawable",
        "applyInboxBadge",
        "applyFollowBadge",
        "applyMainCommentLikeChild",
        "applyCompactCommentLikeChild",
        "applyPhotoCommentLikeChild",
        "applyPhotoCommentLikeChildV2",
    ] {
        assert!(accent_view.contains(method));
    }
    assert!(accent_view.contains("setBackgroundTintList"));
    assert!(accent_view.contains("Canvas;->saveLayer("));
    assert!(accent_view.contains("Canvas;->restoreToCount("));
    assert!(!accent_view.contains("isSelected()"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}
