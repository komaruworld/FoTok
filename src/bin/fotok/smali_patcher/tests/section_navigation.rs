use super::*;

fn smali_method<'a>(source: &'a str, signature: &str) -> &'a str {
    source
        .split_once(signature)
        .and_then(|(_, remainder)| remainder.split_once(".end method"))
        .map(|(method, _)| method)
        .unwrap_or_else(|| panic!("missing smali method: {signature}"))
}

#[test]
fn patch_dir_writes_section_navigation_and_grouped_settings() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-section-navigation",
        std::process::id()
    ));
    let smali_dir = dir.join("smali");
    let bridge_dir = smali_dir.join("dev").join("fotok").join("bridge");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(&smali_dir).expect("create smali dir");

    patch_dir(&dir).expect("patch temp smali dir");

    let section_click = fs::read_to_string(bridge_dir.join("FoTokSectionClick.smali"))
        .expect("read section click smali");
    let section_ui =
        fs::read_to_string(bridge_dir.join("FoTokSectionUi.smali")).expect("read section UI smali");
    let comment_filter_ui = fs::read_to_string(bridge_dir.join("FoTokCommentFilterUi.smali"))
        .expect("read comment-filter UI smali");
    let privacy_ui =
        fs::read_to_string(bridge_dir.join("FoTokPrivacyUi.smali")).expect("read privacy UI smali");
    let activity = fs::read_to_string(bridge_dir.join("FoTokSettingsActivity.smali"))
        .expect("read settings activity smali");

    assert!(section_click.contains("fotok.screen"));
    assert!(section_click.contains("FoTokSettingsActivity"));
    assert!(section_click.contains("FoTokLanguage;->text"));

    for (screen, method) in [
        ("general", "generalPage"),
        ("feed", "feedPage"),
        ("messages", "messagesPage"),
        ("downloads", "downloadsPage"),
        ("appearance", "appearancePage"),
    ] {
        assert!(activity.contains(&format!("const-string v1, \"{screen}\"")));
        assert!(activity.contains(&format!("FoTokSectionUi;->{method}")));
        assert!(section_ui.contains(&format!(".method public static {method}")));
    }
    assert!(activity.contains("FoTokSectionUi;->mainPage"));
    assert!(!activity.contains("FoTokUi;->settingsPage"));
    assert_eq!(
        section_ui
            .matches("new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;")
            .count(),
        7
    );

    let main_page = smali_method(&section_ui, ".method public static mainPage");
    let mut previous_index = 0;
    for title in [
        "Общие",
        "Лента и видео",
        "Комментарии и сообщения",
        "Приватность",
        "Скачивание",
        "Оформление",
        "Beta и отладка",
        "Новости FoTok",
        "Логи приложения",
        "Инфо об устройстве",
        "Благодарности",
    ] {
        let index = main_page
            .find(&format!("const-string v2, \"{title}\""))
            .unwrap_or_else(|| panic!("missing root title: {title}"));
        assert!(index >= previous_index, "root title order changed: {title}");
        previous_index = index;
    }

    let feed_page = smali_method(&section_ui, ".method public static feedPage");
    for preference_key in [
        "fotok.ads",
        "fotok.tiktok_you",
        "fotok.ai_button",
        "fotok.photo",
        "fotok.video",
        "fotok.stream",
        "fotok.quick.auto_translate",
        "fotok.quick.fyp_auto_scroll",
        "fotok.quick.video_3x_speed",
        "fotok.playback.hold_slide_2x_lock",
        "fotok.quick.background_play",
        "fotok.playback.clear_display_lock",
        "fotok.hide_count.views",
        "fotok.hide_count.likes",
        "fotok.hide_count.comments",
        "fotok.hide_count.replies",
        "fotok.hide_count.reposts",
        "fotok.hide_count.saves",
    ] {
        assert!(
            feed_page.contains(preference_key),
            "missing feed setting: {preference_key}"
        );
        assert_eq!(section_ui.matches(preference_key).count(), 1);
    }

    let lock_setting = feed_page
        .split_once("\"fotok.playback.clear_display_lock\"")
        .unwrap()
        .1;
    assert!(lock_setting.trim_start().starts_with("const/4 v5, 0x0"));
    let playback = fs::read_to_string(bridge_dir.join("FoTokPlayback.smali")).unwrap();
    let enabled = smali_method(
        &playback,
        ".method public static clearDisplayLockEnabled()Z",
    );
    assert!(enabled.contains("const-string v0, \"fotok.playback.clear_display_lock\""));
    assert!(enabled.contains("const/4 v1, 0x0"));
    assert!(
        enabled
            .contains("invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPlayback;->featureEnabled")
    );
    let lock = smali_method(
        &playback,
        ".method public static keepClearDisplayOnSwipe(Z)Z",
    );
    assert!(lock.contains("if-nez p0, :done"));
    assert!(lock.contains("FoTokPlayback;->clearDisplayLockEnabled()Z"));
    assert!(lock.contains(":done\n    return p0"));

    let messages_page = smali_method(&section_ui, ".method public static messagesPage");
    for preference_key in [
        "fotok.comment_photo",
        "fotok.comment_sticker",
        "fotok.autostreak",
        "fotok.quick.voice_comments",
    ] {
        assert!(
            messages_page.contains(preference_key),
            "missing message setting: {preference_key}"
        );
        assert_eq!(section_ui.matches(preference_key).count(), 1);
    }
    let autostreak_position = messages_page
        .find("fotok.autostreak")
        .expect("auto-streak setting");
    let sticker_id_position = messages_page
        .find("FoTokUi;->streakStickerIdRow")
        .expect("auto-streak sticker ID setting");
    let voice_comments_position = messages_page
        .find("fotok.quick.voice_comments")
        .expect("voice comments setting");
    assert!(autostreak_position < sticker_id_position);
    assert!(sticker_id_position < voice_comments_position);
    assert!(!messages_page.contains("fotok.deleted.enabled"));
    assert_eq!(privacy_ui.matches("fotok.deleted.enabled").count(), 1);
    assert!(!comment_filter_ui.contains("fotok.comment_photo"));
    assert!(!comment_filter_ui.contains("fotok.comment_sticker"));

    let downloads_page = smali_method(&section_ui, ".method public static downloadsPage");
    let (folders, _) = downloads_page
        .split_once("fotok.download.ask_quality")
        .unwrap();
    assert_eq!(folders.matches("FoTokFolderPicker;->row(").count(), 2);
    let result = smali_method(&activity, ".method protected onActivityResult");
    assert!(result.contains("FoTokFolderPicker;->onResult("));
    assert!(result.contains("FoTokFont;->saveFromResult("));
    assert_eq!(section_ui.matches("fotok.download.ask_quality").count(), 1);

    let general_page = smali_method(&section_ui, ".method public static generalPage");
    assert!(general_page.contains("fotok.links.open_external_directly"));
    assert_eq!(
        section_ui
            .matches("fotok.links.open_external_directly")
            .count(),
        1
    );
    for listener in ["FoTokLanguageClick", "FoTokRestartClick"] {
        assert!(
            general_page.contains(listener),
            "missing general listener: {listener}"
        );
    }
    assert!(messages_page.contains("FoTokCommentFilterMenuClick"));
    assert!(downloads_page.contains("FoTokStickerFormatClick"));

    let appearance_page = smali_method(&section_ui, ".method public static appearancePage");
    for listener in [
        "FoTokIconPackOpenClick",
        "FoTokColorMenuClick",
        "FoTokFontMenuClick",
    ] {
        assert!(
            appearance_page.contains(listener),
            "missing appearance listener: {listener}"
        );
    }
    for listener in [
        "FoTokNewsClick",
        "FoTokOpenLogsClick",
        "FoTokDeviceInfoClick",
        "FoTokCreditsClick",
    ] {
        assert!(
            main_page.contains(listener),
            "missing root listener: {listener}"
        );
    }

    assert!(appearance_page.contains("FoTokAppIconUi;->iconCard"));
    assert!(!section_ui.contains("FoTokOfflineLimit"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}
