use super::*;

#[test]
fn download_folders_follow_the_source_instead_of_the_file_format() {
    let downloads = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloadTask.smali"
    );
    let photos = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloader.smali"
    );
    let stickers = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadTask.smali"
    );
    let (before_save, after_save) = downloads
        .split_once("FoTokDownloadFolder;->saveMedia(")
        .unwrap();
    let audio_check = before_save.rsplit_once("->audio:Z").unwrap().1;
    assert!(audio_check.contains(", :default_destination"));
    assert!(after_save.contains(":default_destination\n    invoke-direct"));
    assert!(after_save.contains("->insertDestination("));

    let method = |signature: &str| {
        photos
            .split_once(signature)
            .unwrap()
            .1
            .split_once(".end method")
            .unwrap()
            .0
    };
    let posts = method(".method static downloadPost(");
    let attachments = method(".method static download(Landroid/content/Context;");
    let media_key = "fotok.download.media_folder";
    let sticker_key = "fotok.download.sticker_folder";
    assert!(posts.contains(media_key));
    assert!(!posts.contains(sticker_key));
    assert!(attachments.contains(sticker_key));
    assert!(!attachments.contains(media_key));
    let (source_check, _) = attachments.split_once(sticker_key).unwrap();
    assert!(
        source_check
            .rsplit_once("->commentPhotos(")
            .unwrap()
            .1
            .contains("if-eqz p2,")
    );
    assert!(stickers.contains(sticker_key));
    assert!(!stickers.contains(media_key));
    for source in [photos, stickers] {
        assert!(source.contains("FoTokDownloadFolder;->save("));
        assert!(source.contains("->publishWithMediaStore("));
        assert!(source.contains("->publishLegacy("));
        assert!(source.contains("FoTokDownloadFolder;->showError("));
    }
}

#[test]
fn avatar_activities_attach_download_without_application_callbacks() {
    for name in ["EnlargeAvatarActivity", "EnlargeAvatarOptActivity"] {
        let smali = format!(
            r#".class public final Lcom/ss/android/ugc/profile/business/ur/enlarge/{name};
.super Lcom/bytedance/ies/foundation/activity/BaseActivity;

.method public final onResume()V
    .registers 1

    invoke-super {{p0}}, Lcom/bytedance/ies/foundation/activity/BaseActivity;->onResume()V
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .registers 2

    invoke-super {{p0, p1}}, Lcom/bytedance/ies/foundation/activity/BaseActivity;->onWindowFocusChanged(Z)V
    return-void
.end method
"#
        );
        let outcome = PatchPipeline::standard()
            .apply(&smali)
            .expect("patch avatar lifecycle");
        assert_eq!(
            outcome
                .content
                .matches("FoTokAvatarDownload;->attach(")
                .count(),
            2
        );
        assert!(
            outcome
                .content
                .contains("if-eqz p1, :fotok_avatar_focus_done")
        );
        let super_call = outcome.content.find("->onResume()V").unwrap();
        let attachment = outcome
            .content
            .find("FoTokAvatarDownload;->attach(")
            .unwrap();
        assert!(super_call < attachment);
        let repeated = PatchPipeline::standard()
            .apply(&outcome.content)
            .expect("repatch avatar");
        assert_eq!(repeated.content, outcome.content);
        assert_eq!(repeated.replacements, 0);
        let unrelated = smali.replace(name, "OtherActivity");
        assert_eq!(
            patch_fotok_avatar_activity(&unrelated).unwrap(),
            (unrelated.as_str().into(), 0)
        );
    }
}

#[test]
fn profile_navigation_repairs_data_before_native_components_are_created() {
    let smali = r#".class public final LX/0OSs;
.super LX/02nj;

.method public constructor <init>(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Lcom/ss/android/ugc/profile/platform/business/navbar/assemble/ProfileNavBarRootComponent;)V
    .registers 4

    iput-object p1, p0, LX/0OSs;->LL:Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;
    iput-object p2, p0, LX/0OSs;->LLJJIJI:Lcom/ss/android/ugc/profile/platform/business/navbar/assemble/ProfileNavBarRootComponent;
    const/4 v0, 0x1
    invoke-direct {p0, v0}, LX/02nj;-><init>(I)V
    return-void
.end method
"#;
    let outcome = PatchPipeline::standard()
        .apply(smali)
        .expect("patch navbar callback");
    let hook = outcome
        .content
        .find("FoTokProfileNavigation;->restoreEditor")
        .expect("editor hook");
    assert!(outcome.content.find("LX/02nj;-><init>").unwrap() < hook);
    assert!(outcome.content.find("return-void").unwrap() > hook);
    assert!(outcome.content.contains("iget-boolean v0, p2,"));
    let repeated = PatchPipeline::standard()
        .apply(&outcome.content)
        .expect("repatch navbar callback");
    assert_eq!(repeated.content, outcome.content);
    assert_eq!(repeated.replacements, 0);
    assert!(
        patch_fotok_profile_navigation(&smali.replace(".registers 4", ".registers 3")).is_err()
    );
    let other = smali.replace("LX/0OSs;", "LX/Other;");
    assert_eq!(
        patch_fotok_profile_navigation(&other).unwrap(),
        (other.as_str().into(), 0)
    );
}

#[test]
fn fotok_auto_translation_boolean_keys_are_patchable() {
    for key in [
        "comment_auto_translation_btn_avoid_like_btn",
        "comment_auto_translation_display_button_under_dnt",
        "comment_auto_translation_enabled",
        "comment_auto_translation_not_translate_by_default",
    ] {
        let smali = format!(r#"const-string v0, "{key}""#);
        assert!(
            contains_fotok_ab_key(&smali),
            "A/B transform must recognize auto-translation flag {key}"
        );
    }
}

#[test]
fn fotok_new_theme_integer_keys_are_patchable() {
    for key in [
        "new_bottom_tab_icon2",
        "tux_dialog_style_upgrade",
        "tux_profile_icon_update",
        "long_press_profile_aweme_gesture_exp",
        "enable_favorite_long_click",
        "dm_customize_message_bubble",
        "photo_comment_new_anim",
        "comment_sort_opt_style",
        "auchor_with_new_sort",
        "anchor_with_new_sort",
        "comment_hate_opt",
        "tt_comment_hate_animation_opt",
        "inbox_request_filter_icon_exp",
        "enable_inbox_activity_classification",
        "inbox_filter_unread_count_opt",
        "inbox_bb_archive_enable",
        "creator_inbox_follower_activity_merge",
        "creator_inbox_dm_tab",
        "creator_inbox_dm_tab_name",
        "creator_inbox_experiment",
        "professional_creator_inbox",
        "add_comments_to_favorites",
        "audio_comment_publish",
        "comment_auto_translation_consumer_style",
    ] {
        let smali = format!(r#"const-string v0, "{key}""#);
        assert!(
            contains_fotok_ab_key(&smali),
            "A/B transform must recognize new-theme flag {key}"
        );
    }
}

#[test]
fn profile_presets_hook_tiktok_4713_profile_flags() {
    // TikTok 47.1.3 X/0Cnx: the result overwrites the key register.
    let left_align = r#".class public final LX/0Cnx;
.super Ljava/lang/Object;

.method public static constructor <clinit>()V
    .registers 5

    invoke-static {}, LX/032E;->LJIIIZ()LX/032E;

    move-result-object v4

    const/16 v3, 0x7c00

    const/4 v2, 0x0

    const-string v0, "profile_left_align"

    const/4 v1, 0x1

    invoke-virtual {v4, v3, v2, v0, v1}, LX/032E;->LJIIJJI(IILjava/lang/String;Z)I

    move-result v0

    return-void
.end method
"#;
    let (patched, replacements) =
        patch_fotok_ab_overrides(left_align).expect("patch profile_left_align");
    assert_eq!(replacements, 1);
    assert!(patched.contains(concat!(
        "invoke-static {v0}, Ldev/fotok/bridge/FoTokAbOverrides;->",
        "profileLeftAlignValue(I)I"
    )));

    // TikTok 47.1.3 X/0ORd: boolean style option read into another register.
    let avatar_opt = r#".class public final LX/0ORd;
.super Ljava/lang/Object;

.method public final invoke()Ljava/lang/Object;
    .registers 5

    invoke-static {}, LX/032E;->LJIIIZ()LX/032E;

    move-result-object v4

    const-string v3, "profile_left_align_avatar_opt"

    const/4 v2, 0x1

    const/16 v1, 0x7c00

    const/4 v0, 0x0

    invoke-virtual {v4, v1, v3, v2, v0}, LX/032E;->LIZJ(ILjava/lang/String;ZZ)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
"#;
    let (patched, replacements) =
        patch_fotok_ab_overrides(avatar_opt).expect("patch profile avatar option");
    assert_eq!(replacements, 1);
    assert!(patched.contains(concat!(
        "invoke-static {v3, v0}, Ldev/fotok/bridge/FoTokAbOverrides;->",
        "booleanValue(Ljava/lang/String;Z)Z"
    )));

    for key in [
        "profile_left_align_ab_group",
        "profile_bg_in_allow_list",
        "profile_bg_enable_consumption_group",
        "profile_left_align_avatar_at_right_opt",
        "profile_left_align_cta_style_opt",
    ] {
        let smali = format!(r#"const-string v0, "{key}""#);
        assert!(contains_fotok_ab_key(&smali), "missing profile flag {key}");
    }

    let overrides = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/experiments/FoTokAbOverrides.smali"
    );
    assert!(overrides.contains("const-string v0, \"fotok.quick.new_profile\""));
    assert!(overrides.contains("const-string v0, \"fotok.quick.profile_banner\""));
    assert!(overrides.contains(".method public static profileLeftAlignValue(I)I"));
    assert!(overrides.contains(".method public static profileBannerConsumptionGroupValue(I)I"));

    let beta_flags_ui = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/experiments/FoTokBetaFlagsUi.smali"
    );
    for (method, preference) in [
        ("addNewProfileToggle", "fotok.quick.new_profile"),
        ("addProfileBannerToggle", "fotok.quick.profile_banner"),
    ] {
        let toggle = beta_flags_ui
            .split_once(&format!(".method private static {method}"))
            .and_then(|(_, tail)| tail.split_once(".end method"))
            .map(|(body, _)| body)
            .expect("profile preset toggle");
        assert!(toggle.contains(&format!("const-string v3, \"{preference}\"")));
        assert!(toggle.contains("const/4 v4, 0x1"));
        assert!(beta_flags_ui.contains(&format!("FoTokBetaFlagsUi;->{method}")));
    }
}

#[test]
fn profile_preset_hooks_merged_header_before_tiktok_caches_it() {
    // TikTok 47.1.3 X/0OWf selects the container with user_info_manage_edit_profile.
    let smali = r#".class public final LX/0OWf;
.super Ljava/lang/Object;

.field public static final LIZ:Z

.method public static constructor <clinit>()V
    .registers 5

    new-instance v0, LX/0OWf;

    invoke-static {}, LX/032E;->LJIIIZ()LX/032E;

    move-result-object v4

    const/16 v3, 0x7c00

    const/4 v2, 0x0

    const-string v0, "profile_left_align_avatar_and_info_merge"

    const/4 v1, 0x1

    invoke-virtual {v4, v3, v2, v0, v1}, LX/032E;->LJIIJJI(IILjava/lang/String;Z)I

    move-result v0

    if-ne v0, v1, :stock_profile_header

    const/4 v2, 0x1

    :stock_profile_header
    sput-boolean v2, LX/0OWf;->LIZ:Z

    return-void
.end method
"#;
    let outcome = PatchPipeline::standard()
        .apply(smali)
        .expect("patch merged profile header");
    let bridge = concat!(
        "invoke-static {v0}, Ldev/fotok/bridge/FoTokAbOverrides;->",
        "profileAvatarAndInfoMergeValue(I)I"
    );
    let hook_offset = outcome.content.find(bridge).expect("merged-header hook");
    let selection_offset = outcome
        .content
        .find("if-ne v0, v1")
        .expect("header selection");
    assert!(hook_offset < selection_offset);
    assert_eq!(outcome.content.matches(bridge).count(), 1);
    assert!(outcome.content.contains(".registers 5"));
    let repatched = PatchPipeline::standard()
        .apply(&outcome.content)
        .expect("repatch merged profile header");
    assert_eq!(repatched.content, outcome.content);
    assert_eq!(repatched.replacements, 0);

    let overrides = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/experiments/FoTokAbOverrides.smali"
    );
    let merged_header = overrides
        .split_once("const-string v1, \"profile_left_align_avatar_and_info_merge\"")
        .and_then(|(_, tail)| tail.split_once("const-string v1, \"profile_left_align_ab_group\""))
        .map(|(body, _)| body)
        .expect("merged header follows the new-profile preset");
    assert!(merged_header.contains("if-nez v1, :new_profile_on"));
}

#[test]
fn media_download_actions_use_native_rows_and_real_quality_bridge() {
    let action = include_str!("../../../../../tests/fixtures/media_download/action.smali");
    let (patched_action, action_replacements) =
        patch_fotok_media_download_actions(action).expect("patch media action");
    assert_eq!(action_replacements, 6);
    assert!(patched_action.contains(".field public fotokMode:I"));
    assert!(patched_action.contains("Скачать видео"));
    assert!(patched_action.contains("Скачать фото"));
    assert!(patched_action.contains("FoTokMediaDownloader;->isPhotoPost(Ljava/lang/Object;)Z"));
    assert!(patched_action.contains("Скачать звук"));
    assert!(patched_action.contains("Скачать"));
    assert!(patched_action.contains("FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;"));
    assert!(patched_action.contains("FoTokMediaDownloader;->showVideo"));
    assert!(patched_action.contains("FoTokMediaDownloader;->downloadAudio"));
    assert!(patched_action.contains("FoTokMediaDownloader;->downloadStory"));
    assert!(patched_action.contains("fotok_download_video"));
    assert!(patched_action.contains("fotok_download_audio"));
    assert!(patched_action.contains("fotok_download_story"));
    let press = patched_action
        .split(".method public final LJIILJJIL(")
        .nth(1)
        .unwrap()
        .split(".end method")
        .next()
        .unwrap();
    assert!(press.contains("    .registers 5\n"));
    assert!(press.contains("iget v0, p0, LX/0IIu;->fotokMode:I"));
    assert!(patched_action.contains("const v0, 0x7f0101c9"));
    assert_eq!(patched_action.matches("const v0, 0x7f0101c8").count(), 1);
    assert_eq!(patched_action.matches("const v1, 0x7f0101c8").count(), 2);
    assert_eq!(
        patched_action
            .matches("const-string v0, \"icon_mic_music\"")
            .count(),
        2
    );
    assert!(!patched_action.contains("0x7f0101c6"));

    let (idempotent_action, idempotent_replacements) =
        patch_fotok_media_download_actions(&patched_action).expect("repatch media action");
    assert_eq!(idempotent_replacements, 0);
    assert_eq!(idempotent_action, patched_action);

    let icon_whitelist =
        include_str!("../../../../../tests/fixtures/media_download/icon_whitelist.smali");
    let (patched_whitelist, whitelist_replacements) =
        patch_fotok_media_download_actions(icon_whitelist).expect("patch media icon whitelist");
    assert_eq!(whitelist_replacements, 3);
    assert!(patched_whitelist.contains(".registers 161"));
    assert!(patched_whitelist.contains("fotokMediaIconWhitelist"));
    assert!(patched_whitelist.contains("fotok_download_video"));
    assert!(patched_whitelist.contains("fotok_download_audio"));
    assert!(patched_whitelist.contains("fotok_download_story"));
    assert!(patched_whitelist.contains("filled-new-array/range {v0 .. v160}, [Ljava/lang/String;"));

    let (idempotent_whitelist, idempotent_whitelist_replacements) =
        patch_fotok_media_download_actions(&patched_whitelist)
            .expect("repatch media icon whitelist");
    assert_eq!(idempotent_whitelist_replacements, 0);
    assert_eq!(idempotent_whitelist, patched_whitelist);

    let partial_whitelist = patched_whitelist.replace(
        "    const-string/jumbo v160, \"fotok_download_story\"\n\n",
        "",
    );
    assert!(patch_fotok_media_download_actions(&partial_whitelist).is_err());

    let unrelated_same_descriptor = icon_whitelist.replace("\"live_watch_later\"", "\"other\"");
    let (unrelated, unrelated_replacements) =
        patch_fotok_media_download_actions(&unrelated_same_descriptor)
            .expect("ignore unrelated obfuscated class");
    assert_eq!(unrelated_replacements, 0);
    assert_eq!(unrelated, unrelated_same_descriptor);

    let share_builder =
        include_str!("../../../../../tests/fixtures/media_download/share_builder.smali");
    let (patched_share_builder, share_replacements) =
        patch_fotok_media_download_actions(share_builder).expect("patch share builder");
    assert_eq!(share_replacements, 4);
    assert_eq!(
        patched_share_builder
            .matches("new-instance v2, LX/0IIu;")
            .count(),
        3
    );
    assert!(patched_share_builder.contains("const/4 v0, 0x1"));
    assert!(patched_share_builder.contains("const/4 v0, 0x2"));
    assert!(patched_share_builder.contains("const/4 v0, 0x3"));
    assert!(!patched_share_builder.contains("panel_download_bar"));
    assert!(patched_share_builder.contains("Aweme;->getVideo()"));
    assert!(patched_share_builder.contains("Aweme;->getIsTikTokStory()Z"));
    assert!(
        patched_share_builder
            .contains("LX/08Cc;->LJJIL(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z")
    );
    assert!(
        patched_share_builder.contains("Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z")
    );
    assert!(patched_share_builder.contains("const-string v4, \"mute_their_posts\""));
    assert!(patched_share_builder.contains("fotokBuildStockActions"));
    let stock_actions = patched_share_builder
        .find("LX/0IDD;->fotokBuildStockActions()V")
        .expect("stock share actions");
    let custom_actions = patched_share_builder
        .rfind("LX/0IDD;->LJJ()V")
        .expect("FoTok share actions");
    assert!(stock_actions < custom_actions);
    assert_eq!(patched_share_builder.matches("LX/0IDD;->LJJ()V").count(), 1);
    assert!(
        patched_share_builder
            .contains("invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V")
    );
    assert!(
        patched_share_builder
            .contains("invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z")
    );

    let (idempotent_share, idempotent_share_replacements) =
        patch_fotok_media_download_actions(&patched_share_builder).expect("repatch share builder");
    assert_eq!(idempotent_share_replacements, 0);
    assert_eq!(idempotent_share, patched_share_builder);

    let share_model =
        include_str!("../../../../../tests/fixtures/media_download/share_model.smali");
    let (patched_share_model, share_model_replacements) =
        patch_fotok_media_download_actions(share_model).expect("patch share model");
    assert_eq!(share_model_replacements, 1);
    assert!(patched_share_model.contains(MEDIA_SHARE_MODEL_RESTORE_CALL));
    assert_eq!(
        patched_share_model
            .matches(MEDIA_SHARE_MODEL_RESTORE_CALL)
            .count(),
        1
    );

    let (idempotent_share_model, idempotent_share_model_replacements) =
        patch_fotok_media_download_actions(&patched_share_model).expect("repatch share model");
    assert_eq!(idempotent_share_model_replacements, 0);
    assert_eq!(idempotent_share_model, patched_share_model);

    let long_press_builder =
        include_str!("../../../../../tests/fixtures/media_download/long_press_builder.smali");
    let (patched_long_press, long_press_replacements) =
        patch_fotok_media_download_actions(long_press_builder).expect("patch long press builder");
    assert_eq!(long_press_replacements, 2);
    assert!(patched_long_press.contains(MEDIA_LONG_PRESS_MENU_CALL));
    assert_eq!(
        patched_long_press
            .matches(MEDIA_LONG_PRESS_MENU_CALL)
            .count(),
        1
    );
    let menu_call = patched_long_press
        .find(MEDIA_LONG_PRESS_MENU_CALL)
        .expect("long-press menu call");
    let early_return = patched_long_press
        .find(":early_return")
        .expect("fixture early return");
    assert!(menu_call < early_return);
    assert!(patched_long_press.contains(":fotok_keep_stock_media_action"));

    let (idempotent_long_press, idempotent_long_press_replacements) =
        patch_fotok_media_download_actions(&patched_long_press)
            .expect("repatch long-press builder");
    assert_eq!(idempotent_long_press_replacements, 0);
    assert_eq!(idempotent_long_press, patched_long_press);

    let shifted_long_press = long_press_builder.replace(":goto_2d0", ":goto_2cc");
    let (patched_shifted_long_press, shifted_replacements) =
        patch_fotok_media_download_actions(&shifted_long_press)
            .expect("patch shifted media long-press builder");
    assert_eq!(shifted_replacements, 2);
    assert!(
        patched_shifted_long_press
            .contains(":goto_2cc\n    # FOTOK_MEDIA_ACTIONS: suppress stock download for video")
    );

    let long_press_menu = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokMediaLongPressMenu.smali"
    );
    assert!(long_press_menu.contains("Скачать видео"));
    assert!(long_press_menu.contains("Скачать фото"));
    assert!(long_press_menu.contains("FoTokMediaDownloader;->isPhotoPost(Ljava/lang/Object;)Z"));
    assert!(long_press_menu.contains("Скачать звук"));
    assert_eq!(
        long_press_menu
            .matches("FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;")
            .count(),
        2
    );
    assert!(long_press_menu.contains("FoTokMediaLongPressAction;-><init>"));
    assert_eq!(
        long_press_menu
            .matches("Ljava/util/List;->add(ILjava/lang/Object;)V")
            .count(),
        2
    );

    let share_actions = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokMediaShareActions.smali"
    );
    assert!(share_actions.contains("restoreFilteredActions"));
    assert!(share_actions.contains("fotok_download_"));
    assert!(share_actions.contains("LX/0IKP;->LJFF:Ljava/util/List;"));
    assert!(share_actions.contains("LX/0ICw;->LJFF:Ljava/util/List;"));
}

#[test]
fn media_download_bridge_rejects_dash_and_uses_media_store() {
    let downloader = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloader.smali"
    );
    for method_name in [
        "isDash",
        "getBitRate",
        "getPlayAddr",
        "getPlayAddrH264",
        "getPlayAddrBytevc1",
        "getDownloadNoWatermarkAddr",
        "getPlayUrl",
        "getReuseAudioPlayUrl",
    ] {
        assert!(downloader.contains(&format!("\"{method_name}\"")));
    }
    assert!(downloader.contains("new-instance v2, LX/0qco;"));
    assert!(downloader.contains("new-array v1, v0, [LX/0qcq;"));
    assert!(downloader.contains("TuxActionSheet;->LLJZ:Ljava/lang/CharSequence;"));
    let show_video = downloader
        .split_once(".method public static showVideo")
        .expect("showVideo method")
        .1
        .split_once(".end method")
        .expect("showVideo method end")
        .0;
    let fragment_manager_resolver = concat!(
        "Ldev/fotok/bridge/FoTokTikTokApi;->getFragmentManager(Landroid/content/Context;Z)",
        "Landroidx/fragment/app/FragmentManager;"
    );
    let quality_preference = downloader
        .split_once(".method private static shouldAskVideoQuality")
        .expect("quality preference method")
        .1
        .split_once(".end method")
        .expect("quality preference method end")
        .0;
    assert!(quality_preference.contains("\"fotok\""));
    assert!(quality_preference.contains("\"fotok.download.ask_quality\""));
    assert!(quality_preference.contains("const/4 v1, 0x0"));
    assert!(
        show_video
            .contains("FoTokMediaDownloader;->shouldAskVideoQuality(Landroid/content/Context;)Z")
    );
    assert!(show_video.contains("if-nez v0, :show_quality_picker"));
    assert!(show_video.contains(concat!(
        "const/4 v0, 0x0\n\n",
        "    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;"
    )));
    assert!(show_video.contains(
        "FoTokMediaDownloader;->startVideo(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V"
    ));
    assert!(show_video.contains(fragment_manager_resolver));
    assert!(
        show_video.find(":try_start").expect("try start")
            < show_video
                .find(fragment_manager_resolver)
                .expect("fragment manager resolver")
    );
    assert!(
        show_video
            .find("FoTokMediaDownloader;->shouldAskVideoQuality")
            .expect("quality preference call")
            < show_video
                .find(fragment_manager_resolver)
                .expect("fragment manager resolver")
    );
    assert!(
        show_video
            .find(fragment_manager_resolver)
            .expect("fragment manager resolver")
            < show_video.find(":try_end").expect("try end")
    );
    assert!(!downloader.contains("Landroidx/fragment/app/FragmentActivity;"));
    assert!(!downloader.contains("Landroid/app/AlertDialog$Builder;"));
    assert!(!downloader.contains("const/4 v6, 0x1\n\n    move-object v2, p0"));

    let task = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloadTask.smali"
    );
    assert!(task.contains("Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI"));
    assert!(task.contains("Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI"));
    assert!(task.contains("Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI"));
    assert!(task.contains("Pictures/FoTok"));
    assert!(task.contains("image/jpeg"));
    assert!(task.contains("relative_path"));
    assert!(task.contains("is_pending"));
    assert!(task.contains("Ljava/net/HttpURLConnection;->getResponseCode()I"));
    assert!(task.contains("rejectedContentType"));
    assert!(task.contains("Media response is empty"));
    assert!(downloader.contains("downloadStory"));
    let story_download = downloader
        .split_once(".method public static downloadStory")
        .expect("downloadStory method")
        .1
        .split_once(".end method")
        .expect("downloadStory method end")
        .0;
    assert!(story_download.contains("downloadBestStoryVideo"));
    assert!(!story_download.contains("->showVideo"));
    let best_story_video = downloader
        .split_once(".method private static downloadBestStoryVideo")
        .expect("downloadBestStoryVideo method")
        .1
        .split_once(".end method")
        .expect("downloadBestStoryVideo method end")
        .0;
    assert!(best_story_video.contains("collectVideoVariants"));
    assert!(best_story_video.contains("const/4 v0, 0x0"));
    assert!(best_story_video.contains("Ljava/util/List;->get(I)Ljava/lang/Object;"));
    assert!(best_story_video.contains("->startVideo"));
    assert!(!best_story_video.contains("shouldAskVideoQuality"));
    assert!(!best_story_video.contains("TuxActionSheet"));
    assert!(downloader.contains("resolveStoryImage"));
    assert!(downloader.contains("displayImageNoWatermark"));
    assert!(downloader.contains("getImageInfos"));
    assert!(downloader.contains("FoTokStoryDownload"));

    let avatar_download = downloader
        .split_once(".method public static downloadAvatar")
        .expect("downloadAvatar method")
        .1
        .split_once(".end method")
        .expect("downloadAvatar method end")
        .0;
    let avatar_sources = [
        "getAvatarLarger",
        "getAvatar300",
        "getAvatarMedium",
        "getAvatarThumb",
    ];
    for source in avatar_sources {
        assert!(avatar_download.contains(source));
    }
    for source_pair in avatar_sources.windows(2) {
        assert!(
            avatar_download
                .find(source_pair[0])
                .expect("higher-quality avatar source")
                < avatar_download
                    .find(source_pair[1])
                    .expect("lower-quality avatar source")
        );
    }
    assert!(avatar_download.contains("FoTok_avatar_"));
    assert!(avatar_download.contains("->startAvatarImage"));
    assert!(!avatar_download.contains("TuxActionSheet"));

    assert!(task.contains(".field private final avatar:Z"));
    assert!(task.contains("Avatar download failed"));
    assert!(task.contains(r#"\u0410\u0432\u0430\u0442\u0430\u0440\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430"#));
    assert!(task.contains(r#"\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0443"#));

    let avatar_ui = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokAvatarDownload.smali"
    );
    assert!(avatar_ui.contains("EnlargeAvatarActivity"));
    assert!(avatar_ui.contains("EnlargeAvatarOptActivity"));
    // Obfuscated resource names change every release, so the close icon is
    // found by layout shape and the button overlays the content frame.
    assert!(!avatar_ui.contains("\"e59\""));
    assert!(avatar_ui.contains("const-string v2, \"com.bytedance.tux.icon.TuxIconView\""));
    assert!(avatar_ui.contains("const v0, 0x1020002"));
    assert!(avatar_ui.contains("Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V"));
    assert!(avatar_ui.contains("const v11, 0x800035"));
    assert!(avatar_ui.contains("Landroid/view/View;->getLocationInWindow([I)V"));
    assert!(avatar_ui.contains("Скачать аватарку"));
    assert!(avatar_ui.contains(
        "FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;"
    ));
    assert!(avatar_ui.contains("new-instance v9, Landroid/widget/ImageView;"));
    assert!(avatar_ui.contains("const-string v0, \"stat_sys_download_done\""));
    assert!(avatar_ui.contains("const-string v0, \"stat_sys_download\""));
    assert!(avatar_ui.contains("Landroid/content/res/Resources;->getDrawable(I)"));
    assert!(avatar_ui.contains("Landroid/graphics/drawable/Drawable;->setTint(I)V"));
    assert!(!avatar_ui.contains("->setImageTintList(Landroid/content/res/ColorStateList;)V"));
    assert!(!avatar_ui.contains("FoTokIconDrawable;-><init>"));
    assert!(!avatar_ui.contains("Landroid/graphics/drawable/shapes/PathShape;"));
    assert!(!avatar_ui.contains("Landroid/widget/ImageButton;"));

    let lifecycle = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokViewInspectorCallbacks.smali"
    );
    assert!(lifecycle.contains("FoTokAvatarDownload;->attach(Landroid/app/Activity;)V"));
}

#[test]
fn patch_dir_restores_comment_media_watermark_fallbacks() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "comment-media-watermarks"
    ));
    let comment_image_path = dir
        .join("smali_classes14")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("comment")
        .join("model")
        .join("CommentImageStruct.smali");
    let feed_video_path = dir
        .join("smali_classes21")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("feed")
        .join("model")
        .join("Video.smali");
    let rich_video_path = dir
        .join("smali_classes21")
        .join("com")
        .join("bytedance")
        .join("ies")
        .join("ugc")
        .join("aweme")
        .join("rich")
        .join("model")
        .join("feed")
        .join("model")
        .join("Video.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(comment_image_path.parent().expect("comment parent"))
        .expect("create comment image dir");
    fs::create_dir_all(feed_video_path.parent().expect("feed video parent"))
        .expect("create feed video dir");
    fs::create_dir_all(rich_video_path.parent().expect("rich video parent"))
        .expect("create rich video dir");
    fs::write(
            &comment_image_path,
            concat!(
                ".class public final Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public final getCropUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    .locals 1\n",
                "\n",
                "    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->cropUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "\n",
                "    return-object v0\n",
                ".end method\n",
            ),
        )
        .expect("write comment image smali");
    fs::write(
            &feed_video_path,
            concat!(
                ".class public Lcom/ss/android/ugc/aweme/feed/model/Video;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public getDownloadAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    .registers 2\n",
                "\n",
                "    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "\n",
                "    return-object v0\n",
                ".end method\n",
            ),
        )
        .expect("write feed video smali");
    fs::write(
            &rich_video_path,
            concat!(
                ".class public Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public getDownloadAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    .registers 2\n",
                "\n",
                "    iget-object v0, p0, Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "\n",
                "    return-object v0\n",
                ".end method\n",
            ),
        )
        .expect("write rich video smali");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
    )
    .expect("patch temp smali dir");

    let comment_image = fs::read_to_string(&comment_image_path).expect("read comment image");
    assert!(comment_image.contains("->originUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;"));
    assert!(comment_image.contains("if-eqz v0, :cond_fotok_comment_crop_url"));

    let feed_video = fs::read_to_string(&feed_video_path).expect("read feed video");
    assert!(
        feed_video.contains("Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadNoWatermarkAddr")
    );

    let rich_video = fs::read_to_string(&rich_video_path).expect("read rich video");
    assert!(rich_video.contains(
        "Lcom/bytedance/ies/ugc/aweme/rich/model/feed/model/Video;->downloadNoWatermarkAddr"
    ));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_routes_photo_watermark_field_reads_to_clean_source() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "photo-field-watermarks"
    ));
    let photo_download_path = dir.join("smali_classes24").join("X").join("0oU3.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    fs::create_dir_all(photo_download_path.parent().expect("photo parent"))
        .expect("create photo smali dir");
    fs::write(
            &photo_download_path,
            concat!(
                ".class public LX/0op3;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public final LIZ(Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    .registers 2\n",
                "\n",
                "    iget-object v0, p1, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->ownerWatermarkImage:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "\n",
                "    return-object v0\n",
                ".end method\n",
                "\n",
                ".method public final LIZIZ(Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    .registers 2\n",
                "\n",
                "    iget-object v0, p1, Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageUrlModel;->userWatermarkImage:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "\n",
                "    return-object v0\n",
                ".end method\n",
            ),
        )
        .expect("write photo download smali");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
    )
    .expect("patch temp smali dir");

    let photo_download =
        fs::read_to_string(&photo_download_path).expect("read photo download smali");
    assert_eq!(
        photo_download.matches("->displayImageNoWatermark:").count(),
        2
    );
    assert!(!photo_download.contains("->ownerWatermarkImage:"));
    assert!(!photo_download.contains("->userWatermarkImage:"));

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_dir_disables_runtime_download_watermark_paths() {
    let dir = std::env::temp_dir().join(format!(
        "fotok-smali-patcher-{}-{}",
        std::process::id(),
        "runtime-download-watermarks"
    ));
    let av_publish_path = dir
        .join("smali_classes22")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("services")
        .join("AVPublishServiceImpl.smali");
    let water_builder_path = dir
        .join("smali_classes22")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("services")
        .join("watermark")
        .join("WaterMarkBuilder.smali");
    let comment_struct_path = dir
        .join("smali_classes14")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("comment")
        .join("model")
        .join("CommentImageStruct.smali");
    let comment_model_path = dir
        .join("smali_classes24")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("comment")
        .join("model")
        .join("CommentImageModel.smali");
    let watermark_service_path = dir
        .join("smali_classes22")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("watermark")
        .join("WaterMarkServiceImpl.smali");
    let watermark_impl_path = dir.join("smali_classes22").join("X").join("0WfC.smali");
    let watermark_ability_path = dir.join("smali_classes22").join("X").join("19Pb.smali");
    let feed_video_path = dir
        .join("smali_classes10")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("feed")
        .join("model")
        .join("Video.smali");
    let aweme_video_config_path = dir
        .join("smali_classes24")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("trill")
        .join("download")
        .join("configuration")
        .join("AwemeVideoDownloadConfiguration.smali");
    let source_selector_path = dir.join("smali_classes24").join("X").join("0of6.smali");
    let default_watermark_protocol_path = dir
        .join("smali_classes24")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("aweme")
        .join("share")
        .join("download")
        .join("protocol")
        .join("DefaultWaterMarkAbilityProtocol.smali");
    let aweme_video_watermark_protocol_path = dir
        .join("smali_classes24")
        .join("com")
        .join("ss")
        .join("android")
        .join("ugc")
        .join("trill")
        .join("download")
        .join("protocol")
        .join("watermark")
        .join("AwemeVideoWaterMarkAbilityProtocol.smali");

    if dir.exists() {
        fs::remove_dir_all(&dir).expect("clean old temp dir");
    }
    for path in [
        &av_publish_path,
        &water_builder_path,
        &comment_struct_path,
        &comment_model_path,
        &watermark_service_path,
        &watermark_impl_path,
        &watermark_ability_path,
        &feed_video_path,
        &aweme_video_config_path,
        &source_selector_path,
        &default_watermark_protocol_path,
        &aweme_video_watermark_protocol_path,
    ] {
        fs::create_dir_all(path.parent().expect("smali parent")).expect("create smali dir");
    }
    fs::write(
            &av_publish_path,
            concat!(
                ".class public Lcom/ss/android/ugc/aweme/services/AVPublishServiceImpl;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public addAiChatWatermarkWhenDownload(Lcom/ss/android/ugc/aweme/feed/model/Aweme;I)Z\n",
                "    .registers 3\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
                "\n",
                ".method public addAiLiveWatermarkWhenDownload(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n",
                "    .registers 2\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
                "\n",
                ".method public forceWatermarkWhenDownloadAIGC(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n",
                "    .registers 2\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
            ),
        )
        .expect("write publish service smali");
    fs::write(
            &water_builder_path,
            concat!(
                ".class public Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public setAddInterMark(Z)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n",
                "    .registers 2\n",
                "    iput-boolean p1, p0, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->addInterMark:Z\n",
                "    return-object p0\n",
                ".end method\n",
                "\n",
                ".method public setAddEndMark(Z)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n",
                "    .registers 2\n",
                "    iput-boolean p1, p0, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->addEndMark:Z\n",
                "    return-object p0\n",
                ".end method\n",
                "\n",
                ".method public setAiChatWatermark(Z)Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n",
                "    .registers 2\n",
                "    iput-boolean p1, p0, Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;->isAddAiChatWatermark:Z\n",
                "    return-object p0\n",
                ".end method\n",
            ),
        )
        .expect("write watermark builder smali");
    fs::write(
            &comment_struct_path,
            concat!(
                ".class public final Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public final isAIImageComment()Z\n",
                "    .registers 3\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
                "\n",
                ".method public final getSource()I\n",
                "    .registers 2\n",
                "    iget v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->source:I\n",
                "    return v0\n",
                ".end method\n",
            ),
        )
        .expect("write comment image struct smali");
    fs::write(
            &comment_model_path,
            concat!(
                ".class public final Lcom/ss/android/ugc/aweme/comment/model/CommentImageModel;\n",
                ".super Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "\n",
                ".method public final isAIImage()Z\n",
                "    .registers 3\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
                "\n",
                ".method public final getSource()I\n",
                "    .registers 2\n",
                "    iget v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentImageModel;->source:I\n",
                "    return v0\n",
                ".end method\n",
            ),
        )
        .expect("write comment image model smali");
    fs::write(
            &watermark_service_path,
            concat!(
                ".class public final Lcom/ss/android/ugc/aweme/watermark/WaterMarkServiceImpl;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public final declared-synchronized waterMark(Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;)V\n",
                "    .registers 6\n",
                "    monitor-enter p0\n",
                "    :try_start_1\n",
                "    invoke-static {}, Lcom/ss/android/ugc/aweme/framework/services/ServiceManager;->get()Lcom/ss/android/ugc/aweme/framework/services/ServiceManager;\n",
                "    move-result-object v1\n",
                "    :try_end_18\n",
                "    .catchall {:try_start_1 .. :try_end_18} :catchall_1a\n",
                "    monitor-exit p0\n",
                "    return-void\n",
                "    :catchall_1a\n",
                "    move-exception v0\n",
                "    monitor-exit p0\n",
                "    throw v0\n",
                ".end method\n",
            ),
        )
        .expect("write watermark service smali");
    fs::write(
            &watermark_impl_path,
            concat!(
                ".class public final LX/0WOR;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public final waterMark(Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;)V\n",
                "    .registers 4\n",
                "    iput-object p1, p0, LX/0WOR;->LIZLLL:Lcom/ss/android/ugc/aweme/services/watermark/WaterMarkBuilder;\n",
                "    return-void\n",
                ".end method\n",
            ),
        )
        .expect("write watermark impl smali");
    fs::write(
            &watermark_ability_path,
            concat!(
                ".class public final LX/19Pb;\n",
                ".super Ljava/lang/Object;\n",
                ".field public final LJII:Lcom/ss/android/ugc/aweme/share/base/download/configuration/protocol/WaterMarkAbilityProtocol;\n",
                "\n",
                ".method public final LJFF()Z\n",
                "    .registers 2\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
                "\n",
                ".method public final LJIILIIL()Z\n",
                "    .registers 2\n",
                "    const/4 v0, 0x1\n",
                "    return v0\n",
                ".end method\n",
            ),
        )
        .expect("write watermark ability smali");
    fs::write(
            &feed_video_path,
            concat!(
                ".class public Lcom/ss/android/ugc/aweme/feed/model/Video;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public getDownloadNoWatermarkAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    .registers 2\n",
                "    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadNoWatermarkAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    return-object v0\n",
                ".end method\n",
            ),
        )
        .expect("write feed video smali");
    fs::write(
            &source_selector_path,
            concat!(
                ".class public final LX/1C7G;\n",
                ".super Ljava/lang/Object;\n",
                "\n",
                ".method public final LIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;Z)V\n",
                "    .registers 3\n",
                "    const-string v0, \"tag_no_water\"\n",
                "    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;\n",
                "    move-result-object v0\n",
                "    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getDownloadNoWatermarkAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    move-result-object v0\n",
                "    return-void\n",
                ".end method\n",
                "\n",
                ".method public final LIZIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)V\n",
                "    .registers 4\n",
                "    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;\n",
                "    move-result-object v0\n",
                "    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getMiscDownloadAddrs()Ljava/lang/String;\n",
                "    move-result-object v1\n",
                "    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getDownloadAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;\n",
                "    move-result-object v0\n",
                "    return-void\n",
                ".end method\n",
            ),
        )
        .expect("write source selector smali");
    fs::write(
            &aweme_video_config_path,
            concat!(
                ".class public final Lcom/ss/android/ugc/trill/download/configuration/AwemeVideoDownloadConfiguration;\n",
                ".super Lcom/ss/android/ugc/aweme/share/base/download/configuration/DownloadConfiguration;\n",
                "\n",
                ".method public final LJFF(LX/19PO;)Lcom/ss/android/ugc/aweme/share/base/download/configuration/protocol/WaterMarkAbilityProtocol;\n",
                "    .registers 4\n",
                "    check-cast p1, LX/0of2;\n",
                "    new-instance v1, Lcom/ss/android/ugc/trill/download/protocol/watermark/AwemeVideoWaterMarkAbilityProtocol;\n",
                "    invoke-direct {v1, p1}, Lcom/ss/android/ugc/trill/download/protocol/watermark/AwemeVideoWaterMarkAbilityProtocol;-><init>(LX/0of2;)V\n",
                "    return-object v1\n",
                ".end method\n",
            ),
        )
        .expect("write aweme video config smali");
    fs::write(
            &default_watermark_protocol_path,
            concat!(
                ".class public abstract Lcom/ss/android/ugc/aweme/share/download/protocol/DefaultWaterMarkAbilityProtocol;\n",
                ".super Lcom/ss/android/ugc/aweme/share/base/download/configuration/protocol/WaterMarkAbilityProtocol;\n",
                "\n",
                ".method public final LJIIJJI(JJZLjava/lang/String;Ljava/lang/String;)V\n",
                "    .registers 16\n",
                "    invoke-virtual/range {p0 .. p7}, LX/0oLf;->LJ(JJZLjava/lang/String;Ljava/lang/String;)V\n",
                "    return-void\n",
                ".end method\n",
                "\n",
                ".method public final LJIIJ(LX/0oUY;)V\n",
                "    .registers 3\n",
                "    invoke-virtual {p1}, LX/0oUY;->getClass()Ljava/lang/Class;\n",
                "    return-void\n",
                ".end method\n",
            ),
        )
        .expect("write default watermark protocol smali");
    fs::write(
            &aweme_video_watermark_protocol_path,
            concat!(
                ".class public final Lcom/ss/android/ugc/trill/download/protocol/watermark/AwemeVideoWaterMarkAbilityProtocol;\n",
                ".super Lcom/ss/android/ugc/aweme/share/download/protocol/DefaultWaterMarkAbilityProtocol;\n",
                "\n",
                ".method public final LIZLLL()Landroid/util/Pair;\n",
                "    .registers 2\n",
                "    iget-object v0, p0, Lcom/ss/android/ugc/trill/download/protocol/watermark/AwemeVideoWaterMarkAbilityProtocol;->LLIZ:Landroid/util/Pair;\n",
                "    return-object v0\n",
                ".end method\n",
                "\n",
                ".method public final LJIIIIZZ()Z\n",
                "    .registers 2\n",
                "    iget-boolean v0, p0, Lcom/ss/android/ugc/trill/download/protocol/watermark/AwemeVideoWaterMarkAbilityProtocol;->LLILLL:Z\n",
                "    return v0\n",
                ".end method\n",
            ),
        )
        .expect("write aweme video watermark protocol smali");

    patch_dir_with_options(
        &dir,
        PatchOptions {
            external_bridge_dex: true,
            summary_file: None,
            dynamic_feature: false,
        },
    )
    .expect("patch temp smali dir");

    let av_publish = fs::read_to_string(&av_publish_path).expect("read publish service");
    assert!(av_publish.contains(
            ".method public addAiChatWatermarkWhenDownload(Lcom/ss/android/ugc/aweme/feed/model/Aweme;I)Z\n    .locals 1\n\n    const/4 v0, 0x0"
        ));
    assert!(av_publish.contains(
            ".method public addAiLiveWatermarkWhenDownload(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n    .locals 1\n\n    const/4 v0, 0x0"
        ));
    assert!(av_publish.contains(
            ".method public forceWatermarkWhenDownloadAIGC(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z\n    .locals 1\n\n    const/4 v0, 0x0"
        ));

    let water_builder = fs::read_to_string(&water_builder_path).expect("read watermark builder");
    assert_eq!(water_builder.matches("const/4 p1, 0x0").count(), 3);
    assert!(water_builder.contains("->addInterMark:Z"));
    assert!(water_builder.contains("->addEndMark:Z"));
    assert!(water_builder.contains("->isAddAiChatWatermark:Z"));

    let comment_struct = fs::read_to_string(&comment_struct_path).expect("read comment struct");
    assert!(comment_struct.contains(
        ".method public final isAIImageComment()Z\n    .locals 1\n\n    const/4 v0, 0x0"
    ));
    assert!(
        comment_struct
            .contains(".method public final getSource()I\n    .locals 1\n\n    const/4 v0, 0x0")
    );
    let comment_model = fs::read_to_string(&comment_model_path).expect("read comment model");
    assert!(
        comment_model
            .contains(".method public final isAIImage()Z\n    .locals 1\n\n    const/4 v0, 0x0")
    );
    assert!(
        comment_model
            .contains(".method public final getSource()I\n    .locals 1\n\n    const/4 v0, 0x0")
    );

    let watermark_service =
        fs::read_to_string(&watermark_service_path).expect("read watermark service");
    assert!(watermark_service.contains("WaterMarkListener;->onSuccess(Ljava/lang/String;)V"));
    assert!(watermark_service.contains("VEFileUtils;->copyFile"));

    let watermark_impl = fs::read_to_string(&watermark_impl_path).expect("read watermark impl");
    assert!(watermark_impl.contains("WaterMarkListener;->onSuccess(Ljava/lang/String;)V"));
    assert!(watermark_impl.contains("VEFileUtils;->copyFile"));

    let watermark_ability =
        fs::read_to_string(&watermark_ability_path).expect("read watermark ability");
    assert_eq!(watermark_ability.matches("const/4 v0, 0x0").count(), 2);

    let feed_video = fs::read_to_string(&feed_video_path).expect("read feed video");
    assert!(feed_video.contains(
        ".method public getDownloadNoWatermarkAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;"
    ));
    assert!(feed_video.contains("Video;->getPlayAddrH264()"));
    assert!(feed_video.contains("Video;->getPlayAddr()"));
    assert!(feed_video.contains(
            "Lcom/ss/android/ugc/aweme/feed/model/Video;->downloadAddr:Lcom/ss/android/ugc/aweme/base/model/UrlModel;"
        ));

    let source_selector = fs::read_to_string(&source_selector_path).expect("read source selector");
    assert!(source_selector.contains("const/4 v0, 0x1"));
    assert!(source_selector.contains(
        "invoke-virtual {p0, p1, v0}, LX/1C7G;->LIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;Z)V"
    ));
    assert!(!source_selector.contains("getMiscDownloadAddrs()"));
    assert!(!source_selector.contains("getDownloadAddr()"));

    let aweme_video_config =
        fs::read_to_string(&aweme_video_config_path).expect("read aweme video config");
    assert!(aweme_video_config.contains(
            ".method public final LJFF(LX/19PO;)Lcom/ss/android/ugc/aweme/share/base/download/configuration/protocol/WaterMarkAbilityProtocol;\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return-object v0"
        ));

    let default_watermark_protocol = fs::read_to_string(&default_watermark_protocol_path)
        .expect("read default watermark protocol");
    assert!(default_watermark_protocol.contains(
            ".method public final LJIIJJI(JJZLjava/lang/String;Ljava/lang/String;)V\n    .locals 0\n\n    return-void"
        ));
    assert!(
        default_watermark_protocol
            .contains(".method public final LJIIJ(LX/0oUY;)V\n    .locals 0\n\n    return-void")
    );

    let aweme_video_watermark_protocol = fs::read_to_string(&aweme_video_watermark_protocol_path)
        .expect("read aweme video watermark protocol");
    assert!(aweme_video_watermark_protocol.contains("Ljava/lang/Boolean;->FALSE"));
    assert!(
        aweme_video_watermark_protocol
            .contains(".method public final LJIIIIZZ()Z\n    .locals 1\n\n    const/4 v0, 0x0")
    );

    fs::remove_dir_all(&dir).expect("remove temp smali dir");
}

#[test]
fn patch_fotok_tako_feed_icon_disables_main_trigger() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/feed/assem/tikbot/TakoTrigger;
.super Lcom/ss/android/ugc/feed/platform/dowgrade/BaseDowngradeCellTriggerComponent;

.method public final yr(Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;)Z
    .registers 6

    const/4 v0, 0x1

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_tako_feed_icon(smali).expect("patch Tako trigger smali");

    assert_eq!(replacements, 1);
    assert!(patched.contains("FoTokFeedFilter;->shouldShowAiButton(Z)Z"));
    assert!(patched.contains("move-result v0"));
    assert!(patched.contains("return v0"));

    let (second_patch, second_replacements) =
        patch_fotok_tako_feed_icon(&patched).expect("patch Tako trigger smali twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(second_patch, patched);
}

#[test]
fn patch_fotok_tako_feed_icon_disables_roof_trigger() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/feed/assem/tikbot/TakoTriggerRoof;
.super Lcom/ss/android/ugc/feed/platform/cell/BaseCellTriggerComponent;

.method public final yr(Lcom/ss/android/ugc/aweme/feed/model/VideoItemParams;)Z
    .registers 4

    const/4 v0, 0x1

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_tako_feed_icon(smali).expect("patch Tako roof trigger smali");

    assert_eq!(replacements, 1);
    assert!(patched.contains("FoTokFeedFilter;->shouldShowAiButton(Z)Z"));
    assert!(patched.contains("move-result v0"));
    assert!(patched.contains("return v0"));
}

#[test]
fn patch_fotok_ab_overrides_wraps_boolean_and_int_getters() {
    let smali = r#".class public final LX/AB;
.super Ljava/lang/Object;

.method public final test()V
    .registers 5

    const-string v0, "feed_support_3x_speed"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "comment_auto_translation_btn_avoid_like_btn"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "comment_auto_translation_display_button_under_dnt"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "comment_auto_translation_enabled"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "comment_auto_translation_not_translate_by_default"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "ug_download_remove_play_addr"

    const/4 v1, 0x1

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "studio_2k_4k_remus_video_res_enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v0, "audio_comment_publish"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "enable_4k_import"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "studio_2k_4k_remus_video_res_value"

    const/4 v1, -0x1

    invoke-static {v0, v1}, LX/Settings;->getInt(Ljava/lang/String;I)I

    move-result v3

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_ab_overrides(smali).expect("patch AB getter overrides");

    assert_eq!(replacements, 10);
    assert_eq!(
        patched
            .matches("FoTokAbOverrides;->booleanValue(Ljava/lang/String;Z)Z")
            .count(),
        7
    );
    assert_eq!(
        patched
            .matches("FoTokAbOverrides;->intValue(Ljava/lang/String;I)I")
            .count(),
        3
    );
}

#[test]
fn patch_fotok_aweme_download_source_selector_uses_clean_source() {
    let smali = r#".class public final LX/0qr7;
.super Ljava/lang/Object;

.method public final LIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;Z)V
    .registers 3
    const-string v0, "tag_no_water"
    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;
    move-result-object v0
    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getDownloadNoWatermarkAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    move-result-object v0
    return-void
.end method

.method public final LIZIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)V
    .registers 4
    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;
    move-result-object v0
    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getMiscDownloadAddrs()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/feed/model/Video;->getDownloadAddr()Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    move-result-object v0
    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_aweme_download_source_selector(smali)
        .expect("patch aweme download source selector");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
        "invoke-virtual {p0, p1, v0}, LX/0qr7;->LIZ(Lcom/ss/android/ugc/aweme/feed/model/Aweme;Z)V"
    ));
    assert!(!patched.contains("getMiscDownloadAddrs()"));
    assert!(!patched.contains("getDownloadAddr()"));
}

#[test]
fn patch_fotok_comment_image_crop_url_prefers_origin_url() {
    let smali = r#".class public final Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;
.super Ljava/lang/Object;

.method public final getCropUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .registers 2

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->cropUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_comment_image_crop_url(smali).expect("patch comment image crop getter");

    assert_eq!(replacements, 1);
    let origin_index = patched
        .find("CommentImageStruct;->originUrl")
        .expect("origin URL read");
    let crop_index = patched
        .find("CommentImageStruct;->cropUrl")
        .expect("crop URL fallback");
    assert!(origin_index < crop_index);
    assert!(patched.contains(":cond_fotok_comment_crop_url"));

    let (patched_again, second_replacements) = patch_fotok_comment_image_crop_url(&patched)
        .expect("patch comment image crop getter twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_comment_image_text_bitmap_overlay_skips_readd() {
    let smali = r#".class public final LX/0F70;
.super Ljava/lang/Object;

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 17

    const-string v16, "CommentImageEditCompile@17c0.run$2$1"

    iget-object v7, v5, LX/0F70;->LLILLJJLI:LX/19pX;

    iget-object v2, v7, LX/19pX;->LIZJ:LX/19ln;

    invoke-static {v2}, LX/19pX;->LIZ(LX/19ln;)V

    iget-object v1, v7, LX/19pX;->LIZIZ:Ljava/util/List;

    const-string v1, "COMMENT_IMAGE_EDIT_FLATTEN"

    const-string v0, "TEXT_BITMAP"

    invoke-virtual {v9, v1, v0}, Lcom/bytedance/ies/nle/editor_jni/NLENode;->setExtra(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Lcom/bytedance/ies/nle/editor_jni/NLEModel;->addTrack(Lcom/bytedance/ies/nle/editor_jni/NLETrack;)V

    :cond_331
    invoke-virtual {v2}, LX/19ln;->LIZLLL()LX/0TWr;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_image_text_bitmap_overlay(smali)
        .expect("patch comment text bitmap overlay");

    assert_eq!(replacements, 1);
    assert!(patched.contains("goto/16 :cond_331"));
    assert!(patched.contains("# fotok_skip_comment_text_bitmap"));

    let cleanup_index = patched
        .find("LX/19pX;->LIZ(LX/19ln;)V")
        .expect("cleanup call");
    let jump_index = patched
        .find("goto/16 :cond_331")
        .expect("skip text bitmap jump");
    let add_track_index = patched
        .find("NLEModel;->addTrack")
        .expect("dead add track block");
    assert!(cleanup_index < jump_index);
    assert!(jump_index < add_track_index);

    let (patched_again, second_replacements) =
        patch_fotok_comment_image_text_bitmap_overlay(&patched)
            .expect("patch comment text bitmap overlay twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_comment_image_text_bitmap_overlay_skips_nle_track_on_4593() {
    let smali = r#".class public final LX/0LRL;
.super Ljava/lang/Object;

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    const-string v16, "CommentImageEditCompile@17c0.run$2$1"

    const-string v1, "COMMENT_IMAGE_EDIT_FLATTEN"

    const-string v0, "TEXT_BITMAP"

    invoke-virtual {v9, v1, v0}, Lcom/bytedance/ies/nle/editor_jni/NLENode;->setExtra(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Lcom/bytedance/ies/nle/editor_jni/NLETrack;->addSlot(Lcom/bytedance/ies/nle/editor_jni/NLETrackSlot;)V

    goto/16 :goto_223

    :cond_32d
    invoke-virtual {v2}, LX/19ln;->LIZLLL()LX/0DSc;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched, replacements) = patch_fotok_comment_image_text_bitmap_overlay(smali)
        .expect("patch 45.9.3 comment text bitmap overlay");

    assert_eq!(replacements, 1);
    assert!(patched.contains("goto/16 :cond_32d"));
    let jump_index = patched.find("goto/16 :cond_32d").expect("NLE skip jump");
    let text_bitmap_index = patched.find("TEXT_BITMAP").expect("text bitmap marker");
    assert!(jump_index < text_bitmap_index);
}

#[test]
fn patch_fotok_comment_photo_saver_watermark_skips_draw() {
    let smali_template = r#".class public final CLASS_DESCRIPTOR
.super Ljava/lang/Object;

# interfaces
.implements INTERFACE_DESCRIPTOR

.method public final LIZ(Landroid/graphics/Bitmap;)V
    .registers 16

    const v0, 0x7f116f1a

    invoke-virtual {v10, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v1, "[tiktok_logo]"

    invoke-virtual {v6}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v6, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v0, 0x0

    invoke-virtual {v6, v3, v0, v0, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v6}, Landroid/graphics/Canvas;->restore()V

    const-string v0, ".jpg"

    invoke-static {v0}, Landroid/provider/MediaStore$Images$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    return-void
.end method
"#;

    for (class_descriptor, interface_descriptor) in
        [("LX/0wJj;", "LX/0gB3;"), ("LX/17rr;", "LX/0lBx;")]
    {
        let smali = smali_template
            .replace("CLASS_DESCRIPTOR", class_descriptor)
            .replace("INTERFACE_DESCRIPTOR", interface_descriptor);
        let (patched, replacements) = patch_fotok_comment_photo_saver_watermark(&smali)
            .expect("patch comment photo saver watermark");

        assert_eq!(replacements, 1, "failed to patch {class_descriptor}");
        assert!(patched.contains("# fotok_skip_comment_photo_saver_watermark"));
        assert!(patched.contains("Landroid/graphics/Canvas;->restore()V"));
        assert!(patched.contains("Landroid/provider/MediaStore$Images$Media;->getContentUri"));
        assert!(!patched.contains(
            "Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V"
        ));

        let (patched_again, second_replacements) =
            patch_fotok_comment_photo_saver_watermark(&patched)
                .expect("patch comment photo saver watermark twice");
        assert_eq!(second_replacements, 0);
        assert_eq!(patched_again, patched);
    }
}

#[test]
fn patch_fotok_ab_overrides_leaves_speed_lock_to_dedicated_patch() {
    let smali = r#".class public final LX/ABWrapper;
.super Ljava/lang/Object;

.method public final boolFlag()Ljava/lang/Object;
    .registers 6

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v4

    const-string v3, "feed_support_3x_speed"

    const/4 v2, 0x1

    const/16 v1, 0x7c00

    const/4 v0, 0x0

    invoke-virtual {v4, v1, v3, v2, v0}, LX/0Bel;->LIZJ(ILjava/lang/String;ZZ)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public final intFlag()Ljava/lang/Object;
    .registers 6

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v4

    const-string v3, "long_press_speed_up_lock"

    const/4 v2, 0x1

    const/16 v1, 0x7c00

    const/4 v0, 0x0

    invoke-virtual {v4, v1, v0, v3, v2}, LX/0Bel;->LJIIJJI(IILjava/lang/String;Z)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_ab_overrides(smali).expect("patch 45.8.2 AB wrappers");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static {v3, v0}, Ldev/fotok/bridge/FoTokAbOverrides;->booleanValue(Ljava/lang/String;Z)Z"
        ));
    assert!(!patched.contains(
        "invoke-static {v3, v0}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I"
    ));
}

#[test]
fn patch_fotok_save_local_watermark_flags_disables_boolean_methods() {
    let smali = r#".class public final LX/WatermarkFlags;
.super Ljava/lang/Object;

.method public final imageWatermarkFlag()Z
    .registers 6

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v2

    const/16 v1, 0x7c00

    const-string v0, "studio_save_local_image_with_aiself_watermark"

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v4, v3}, LX/0Bel;->LIZJ(ILjava/lang/String;ZZ)Z

    move-result v0

    return v0
.end method

.method public final livePhotoWatermarkFlag()I
    .registers 6

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v3

    const/16 v2, 0x7c00

    const-string v0, "creation_ai_live_photo_save_local_add_watermark"

    const/4 v1, 0x1

    invoke-virtual {v3, v2, v4, v0, v1}, LX/0Bel;->LJIIJJI(IILjava/lang/String;Z)I

    move-result v0

    return v0
.end method

.method public final creationWatermarkFlag()Z
    .registers 6

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v3

    const/16 v2, 0x7c00

    const-string v0, "creation_ai_live_photo_save_local_add_watermark"

    const/4 v1, 0x1

    invoke-virtual {v3, v2, v4, v0, v1}, LX/0Bel;->LJIIJJI(IILjava/lang/String;Z)I

    move-result v0

    if-ne v0, v1, :cond_done

    const/4 v0, 0x1

    return v0

    :cond_done
    const/4 v0, 0x0

    return v0
.end method

.method public final imageWatermarkTag()Ljava/lang/String;
    .registers 2

    const-string v0, "studio_save_local_image_with_aiself_watermark"

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_save_local_watermark_flags(smali).expect("patch save-local watermark flags");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
            ".method public final imageWatermarkFlag()Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method"
        ));
    assert!(patched.contains(
            ".method public final creationWatermarkFlag()Z\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method"
        ));
    assert!(patched.contains(".method public final livePhotoWatermarkFlag()I"));
    assert!(patched.contains(".method public final imageWatermarkTag()Ljava/lang/String;"));
}

#[test]
fn patch_fotok_ab_overrides_skips_same_key_and_result_register() {
    let smali = r#".class public final LX/ABWrapper;
.super Ljava/lang/Object;

.method public final boolFlag()Z
    .registers 6

    invoke-static {}, LX/0Bel;->LJIIIZ()LX/0Bel;

    move-result-object v2

    const/16 v1, 0x7c00

    const-string v0, "studio_save_local_image_with_aiself_watermark"

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v4, v3}, LX/0Bel;->LIZJ(ILjava/lang/String;ZZ)Z

    move-result v0

    return v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_ab_overrides(smali).expect("patch AB getter overrides");

    assert_eq!(replacements, 0);
    assert!(!patched.contains("FoTokAbOverrides;->booleanValue(Ljava/lang/String;Z)Z"));
}

#[test]
fn patch_fotok_ab_overrides_wraps_same_register_upload_quality_getters() {
    let smali = r#".class public final LX/ABQualityWrapper;
.super Ljava/lang/Object;

.method public final qualityFlags()V
    .registers 5

    const-string v0, "studio_2k_4k_remus_video_res_enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v0, "studio_2k_4k_remus_video_res_value"

    const/4 v1, -0x1

    invoke-static {v0, v1}, LX/Settings;->getInt(Ljava/lang/String;I)I

    move-result v0

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_ab_overrides(smali).expect("patch same-register upload-quality getters");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
        "invoke-static {v0}, Ldev/fotok/bridge/FoTokAbOverrides;->uploadQualityBooleanValue(Z)Z"
    ));
    assert!(patched.contains(
        "invoke-static {v0}, Ldev/fotok/bridge/FoTokAbOverrides;->uploadQualityIntegerValue(I)I"
    ));
}

#[test]
fn patch_fotok_ab_overrides_skips_reassigned_primitive_key_registers() {
    let smali = r#".class public final LX/AB;
.super Ljava/lang/Object;

.method public final test()V
    .registers 5

    const-string v0, "enable_normal_splash_ad"

    const/4 v0, 0x1

    invoke-static {v0, v1}, LX/Settings;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_ab_overrides(smali).expect("patch reassigned AB getter override");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_ab_overrides_wraps_config_map_put_values() {
    let smali = r#".class public final LX/ABMap;
.super Ljava/lang/Object;

.method public final test(Ljava/util/Map;)V
    .registers 5

    const-string v0, "enable_normal_splash_ad"

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "background_play_enable"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_ab_overrides(smali).expect("patch AB map overrides");

    assert_eq!(replacements, 2);
    assert_eq!(
            patched
                .matches("FoTokAbOverrides;->objectValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;")
                .count(),
            2
        );
    assert!(patched.contains("move-result-object v1"));
    assert!(patched.contains("check-cast v1, Ljava/lang/Boolean;"));
    assert!(patched.contains("move-result-object v2"));
    assert!(patched.contains("check-cast v2, Ljava/lang/Integer;"));
}

#[test]
fn patch_fotok_ab_overrides_skips_config_item_map_values() {
    let smali = r#".class public final LX/ABMap;
.super Ljava/lang/Object;

.method public final test(Ljava/util/Map;)V
    .registers 5

    new-instance v2, Lcom/bytedance/ies/abmock/ConfigItem;

    invoke-direct {v2}, Lcom/bytedance/ies/abmock/ConfigItem;-><init>()V

    const-string v1, "audio_comment_publish"

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
"#;

    let (patched, replacements) = patch_fotok_ab_overrides(smali).expect("patch AB map overrides");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_ab_overrides_skips_reassigned_map_key_registers() {
    let smali = r#".class public final LX/ABMap;
.super Ljava/lang/Object;

.method public final test(Ljava/util/Map;)V
    .registers 5

    const-string v0, "splash_show"

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_ab_overrides(smali).expect("patch reassigned AB map override");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn patch_fotok_feed_aweme_lists_filters_getters_and_setters() {
    let smali = r#".class public Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;
.super Ljava/lang/Object;

.field public items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            ">;"
        }
    .end annotation
.end field

.method public getItems()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;

    return-object v0
.end method

.method public setItems(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_feed_aweme_lists(smali).expect("patch feed aweme lists");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
            "invoke-static/range {v0 .. v0}, Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("move-result-object v0\n\n    return-object v0"));
    assert!(patched.contains(
            "invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("move-result-object p1"));
    assert!(patched.contains("iput-object p1"));

    let (patched_again, second_replacements) =
        patch_fotok_feed_aweme_lists(&patched).expect("patch feed aweme lists twice");
    assert_eq!(second_replacements, 0);
    assert_eq!(patched_again, patched);
}

#[test]
fn patch_fotok_feed_aweme_lists_filters_returned_parameters() {
    let smali = r#".class public final LX/FakeAwemeListMapper;
.super Ljava/lang/Object;

.method public final LIZ(Ljava/util/List;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            ">;"
        }
    .end annotation

    return-object p1
.end method
"#;

    let (patched, replacements) =
        patch_fotok_feed_aweme_lists(smali).expect("patch returned aweme list");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static/range {p1 .. p1}, Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("move-result-object p1"));
    assert!(patched.contains("return-object p1"));
}

#[test]
fn patch_fotok_feed_aweme_lists_filters_known_fields_without_signatures() {
    let smali = r#".class public final LX/FakeLiveHandler;
.super Ljava/lang/Object;

.method public final update(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;)V
    .registers 4

    iput-object p2, p1, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;

    iget-object v1, p3, Lcom/ss/android/ugc/aweme/feed/LiveAwemeList;->items:Ljava/util/List;

    iget-object v2, p0, LX/FakeLiveHandler;->labels:Ljava/util/List;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_feed_aweme_lists(smali).expect("patch known aweme list fields");

    assert_eq!(replacements, 2);
    assert!(patched.contains(
            "invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(patched.contains("move-result-object p2"));
    assert!(patched
            .contains("iput-object p2, p1, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;"));
    assert!(patched.contains(
        "iget-object v1, p3, Lcom/ss/android/ugc/aweme/feed/LiveAwemeList;->items:Ljava/util/List;"
    ));
    assert!(patched.contains(
            "invoke-static/range {v1 .. v1}, Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(!patched.contains("invoke-static {v2}"));
}

#[test]
fn patch_fotok_feed_aweme_lists_uses_range_invoke_for_high_registers() {
    let smali = r#".class public final LX/FakeHighRegisterFeed;
.super Ljava/lang/Object;

.method public final getItems(Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;)Ljava/util/List;
    .registers 18

    iget-object v16, p1, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;

    return-object v16
.end method
"#;

    let (patched, replacements) =
        patch_fotok_feed_aweme_lists(smali).expect("patch high register feed list");

    assert_eq!(replacements, 1);
    assert!(patched.contains(
            "invoke-static/range {v16 .. v16}, Ldev/fotok/bridge/FoTokFeedFilter;->filterList(Ljava/util/List;)Ljava/util/List;"
        ));
    assert!(!patched.contains("invoke-static {v16}"));
}

#[test]
fn patch_fotok_feed_aweme_lists_filters_field_copy_once() {
    let smali = r#".class public Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;
.super Ljava/lang/Object;

.method public cloneItems(Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;)V
    .registers 3

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;

    iput-object v0, p1, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;

    return-void
.end method
"#;

    let (patched, replacements) =
        patch_fotok_feed_aweme_lists(smali).expect("patch copied aweme list");

    assert_eq!(replacements, 1);
    assert_eq!(patched.matches(FEED_FILTER_LIST_CALL).count(), 1);
    assert!(patched.contains(
            "iget-object v0, p0, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;"
        ));
    assert!(patched.contains(
            "iput-object v0, p1, Lcom/ss/android/ugc/aweme/feed/model/FeedItemList;->items:Ljava/util/List;"
        ));
}

#[test]
fn patch_fotok_feed_aweme_lists_skips_unrelated_lists() {
    let smali = r#".class public final LX/FakeStringList;
.super Ljava/lang/Object;

.method public final LIZ()Ljava/util/List;
    .registers 2

    iget-object v0, p0, LX/FakeStringList;->items:Ljava/util/List;

    return-object v0
.end method
"#;

    let (patched, replacements) =
        patch_fotok_feed_aweme_lists(smali).expect("patch unrelated list");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

#[test]
fn media_download_saves_photo_post_images_before_video() {
    let downloader = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloader.smali"
    );
    let show_video = downloader
        .split_once(".method public static showVideo")
        .expect("showVideo method")
        .1
        .split_once(".end method")
        .expect("showVideo method end")
        .0;
    let photo_check = show_video
        .find("FoTokPhotoDownloader;->postPhotos(Ljava/lang/Object;)Ljava/util/List;")
        .expect("photo post check");
    let video_lookup = show_video
        .find("const-string v0, \"getVideo\"")
        .expect("video lookup");
    assert!(photo_check < video_lookup);
    let photo_branch = &show_video[photo_check..video_lookup];
    assert!(photo_branch.contains(
        "FoTokPhotoDownloadAction;->startPost(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)V"
    ));
    assert!(!photo_branch.contains("->startImageTask("));
    assert!(photo_branch.contains("return-void"));

    let photos = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloader.smali"
    );
    let post_photos = photos
        .split_once(".method static postPhotos")
        .expect("postPhotos method")
        .1
        .split_once(".end method")
        .expect("postPhotos method end")
        .0;
    assert!(post_photos.contains("\"getPhotoModeImageInfo\""));
    assert!(post_photos.contains("\"getImageList\""));
    let mut candidates = post_photos;
    for field in [
        "displayImageNoWatermark",
        "targetMultiRateImageUrl",
        "dynamicImage",
        "thumbnail",
    ] {
        candidates = candidates
            .split_once(field)
            .expect("ordered photo candidate")
            .1
            .split_once("FoTokPhotoDownloader$Photo;->addUrls(")
            .expect("candidate URLs")
            .1;
    }

    let action = include_str!(
        "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloadAction.smali"
    );
    assert!(action.contains("FoTokPhotoDownloader;->downloadPost("));
    let download_post = photos
        .split_once(".method static downloadPost")
        .expect("downloadPost method")
        .1
        .split_once(".end method")
        .expect("downloadPost method end")
        .0;
    assert!(download_post.contains("\"_photo\""));
    assert!(download_post.contains("FoTokPhotoDownloader;->downloadPhotos("));
    assert!(!download_post.contains("FoTokFont;->toast("));
}
