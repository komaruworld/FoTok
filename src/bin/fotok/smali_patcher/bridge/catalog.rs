const FOTOK_NATIVE_SMALI: &str = r#".class public Ldev/fotok/bridge/FoTokNative;
.super Ljava/lang/Object;

.method static constructor <clinit>()V
    .registers 1
    const-string v0, "fotok"
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    return-void
.end method

.method public static native profileJson()Ljava/lang/String;
.end method

.method public static native value(Ljava/lang/String;)Ljava/lang/String;
.end method
"#;

const FOTOK_MOCK_SMALI: &str = r#".class public Ldev/fotok/bridge/FoTokMock;
.super Ljava/lang/Object;

.method public static getSimCountryIso(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2
    const-string v0, "sim_country_iso"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getNetworkCountryIso(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2
    const-string v0, "network_country_iso"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSimOperator(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2
    const-string v0, "sim_operator"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getNetworkOperator(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2
    const-string v0, "network_operator"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSimOperatorName(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2
    const-string v0, "sim_operator_name"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getNetworkOperatorName(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 2
    const-string v0, "network_operator_name"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getCountry(Ljava/util/Locale;)Ljava/lang/String;
    .registers 2
    const-string v0, "country_iso"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getDefaultLocale()Ljava/util/Locale;
    .registers 3
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v1
    const-string v2, "country_iso"
    invoke-static {v2}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    new-instance v0, Ljava/util/Locale;
    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method

.method public static getAppRegion(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    const-string v0, "country_iso"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getAppRegionStatic()Ljava/lang/String;
    .registers 1
    const-string v0, "country_iso"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSubscriptionCountryIso(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 2
    const-string v0, "sim_country_iso"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSubscriptionMcc(Landroid/telephony/SubscriptionInfo;)I
    .registers 2
    const-string v0, "mcc"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->intValue(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getSubscriptionMnc(Landroid/telephony/SubscriptionInfo;)I
    .registers 2
    const-string v0, "mnc"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->intValue(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static getSubscriptionMccString(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 2
    const-string v0, "mcc"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->intValue(Ljava/lang/String;)I
    move-result v0
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSubscriptionMncString(Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 2
    const-string v0, "mnc"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->intValue(Ljava/lang/String;)I
    move-result v0
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSubscriptionCarrierName(Landroid/telephony/SubscriptionInfo;)Ljava/lang/CharSequence;
    .registers 2
    const-string v0, "sim_operator_name"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSubscriptionDisplayName(Landroid/telephony/SubscriptionInfo;)Ljava/lang/CharSequence;
    .registers 2
    const-string v0, "sim_operator_name"
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->value(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static patchRegionFeature(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    return-object p1
.end method
"#;

const FOTOK_CRASH_HANDLER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokCrashHandler.smali"
));
const FOTOK_RESOURCES_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/startup/FoTokResources.smali"
));
const FOTOK_INIT_PROVIDER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/startup/FoTokInitProvider.smali"
));
const FOTOK_VIEW_INSPECTOR_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokViewInspector.smali"
));
const FOTOK_VIEW_INSPECTOR_TOUCH_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokViewInspectorTouch.smali"
));
const FOTOK_VIEW_INSPECTOR_CALLBACKS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokViewInspectorCallbacks.smali"
));
const FOTOK_VIEW_INSPECTOR_WINDOW_CALLBACK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokViewInspectorWindowCallback.smali"
));
const FOTOK_VIEW_INSPECTOR_INSTALL_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokViewInspectorInstallRunnable.smali"
));
const FOTOK_AVATAR_DOWNLOAD_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokAvatarDownload.smali"
));
const FOTOK_PROFILE_NAVIGATION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/profiles/FoTokProfileNavigation.smali"
));
const FOTOK_AVATAR_ATTACH_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokAvatarAttachRunnable.smali"
));
const FOTOK_AVATAR_DOWNLOAD_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokAvatarDownloadClick.smali"
));
const FOTOK_JSON_MENU_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokJsonMenu.smali"
));
const FOTOK_JSON_MENU_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokJsonMenuClick.smali"
));
const FOTOK_NATIVE_JSON_ACTIONS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokNativeJsonActions.smali"
));
const FOTOK_MESSAGE_JSON_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokMessageJson.smali"
));
const FOTOK_DELETED_MESSAGES_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages.smali"
));
const FOTOK_DELETED_MESSAGES_1_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$1.smali"
));
const FOTOK_DELETED_MESSAGES_DOWNLOADED_MEDIA_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$DownloadedMedia.smali"
));
const FOTOK_DELETED_MESSAGES_MEDIA_TASK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$MediaTask.smali"
));
const FOTOK_DELETED_MESSAGES_IDENTITY_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$MessageIdentity.smali"
));
const FOTOK_DELETED_MESSAGES_OPEN_SPAN_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$OpenSpan.smali"
));
const FOTOK_DELETED_MESSAGES_PLAYER_CLEANUP_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$PlayerCleanup.smali"
));
const FOTOK_DELETED_MESSAGES_SNAPSHOT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$Snapshot.smali"
));
const FOTOK_DELETED_MESSAGES_STICKER_BINDING_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$StickerBinding.smali"
));
const FOTOK_DELETED_MESSAGES_TOAST_TASK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$ToastTask.smali"
));
const FOTOK_DELETED_MESSAGES_WORKER_TASK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokDeletedMessages$WorkerTask.smali"
));
const FOTOK_STICKER_MODERATION_BYPASS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerModerationBypass.smali"
));
const FOTOK_STICKER_DOWNLOAD_ACTION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadAction.smali"
));
const FOTOK_STICKER_DOWNLOAD_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadClick.smali"
));
const FOTOK_STICKER_DOWNLOAD_MENU_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadMenu.smali"
));
const FOTOK_STICKER_DOWNLOAD_POPUP_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadPopup.smali"
));
const FOTOK_STICKER_SHEET_DOWNLOAD_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerSheetDownload.smali"
));
const FOTOK_STICKER_SHEET_DOWNLOAD_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerSheetDownloadClick.smali"
));
const FOTOK_PHOTO_DOWNLOADER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloader.smali"
));
const FOTOK_PHOTO_DOWNLOADER_PHOTO_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloader$Photo.smali"
));
const FOTOK_PHOTO_DOWNLOAD_ACTION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokPhotoDownloadAction.smali"
));
const FOTOK_STICKER_DOWNLOAD_TASK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloadTask.smali"
));
const FOTOK_STICKER_FORMAT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerFormat.smali"
));
const FOTOK_STICKER_FORMAT_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerFormatClick.smali"
));
const FOTOK_STICKER_TRANSCODER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerTranscoder.smali"
));
const FOTOK_STICKER_ANIMATION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerAnimation.smali"
));
const FOTOK_GIF_ENCODER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokGifEncoder.smali"
));
const FOTOK_GIF_ENCODER_BIT_WRITER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokGifEncoder$BitWriter.smali"
));
const FOTOK_GIF_ENCODER_COLOR_BOX_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokGifEncoder$ColorBox.smali"
));
const FOTOK_GIF_ENCODER_COLOR_POINT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokGifEncoder$ColorPoint.smali"
));
const FOTOK_GIF_ENCODER_PALETTE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokGifEncoder$Palette.smali"
));
const FOTOK_VIDEO_ENCODER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokVideoEncoder.smali"
));
const FOTOK_VIDEO_ENCODER_STATE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokVideoEncoder$EncoderState.smali"
));
const FOTOK_STICKER_DOWNLOADER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/stickers/FoTokStickerDownloader.smali"
));
const FOTOK_MEDIA_VARIANT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaVariant.smali"
));
const FOTOK_MEDIA_QUALITY_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaQualityClick.smali"
));
const FOTOK_MEDIA_DOWNLOADER_COMPARATOR_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloader$1.smali"
));
const FOTOK_MEDIA_DOWNLOADER_COMPARE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloader$1$0.smali"
));
const FOTOK_MEDIA_DOWNLOADER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloader.smali"
));
const FOTOK_MEDIA_DOWNLOAD_TASK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaDownloadTask.smali"
));
const FOTOK_MEDIA_LONG_PRESS_ACTION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaLongPressAction.smali"
));
const FOTOK_MEDIA_LONG_PRESS_MENU_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaLongPressMenu.smali"
));
const FOTOK_MEDIA_SHARE_ACTIONS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/downloads/FoTokMediaShareActions.smali"
));
const FOTOK_PRIVACY_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacy.smali"
));
const FOTOK_PRIVACY_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacyUi.smali"
));
const FOTOK_PRIVACY_OPEN_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacyOpenClick.smali"
));
const FOTOK_PRIVACY_TOGGLE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacyToggleClick.smali"
));
const FOTOK_PRIVACY_ACTIVITY_SUCCESS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacyActivitySuccess.smali"
));
const FOTOK_PRIVACY_RECIPROCAL_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokPrivacyReciprocal.smali"
));
const FOTOK_JSON_MENU_SCAN_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokJsonMenuScanRunnable.smali"
));
const FOTOK_CRASH_DIALOG_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokCrashDialogRunnable.smali"
));
const FOTOK_CRASH_OPEN_LOGS_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokCrashOpenLogsClick.smali"
));
const FOTOK_ACTIVITY_FINISH_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokActivityFinishClick.smali"
));
const FOTOK_FOOTER_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokFooterClick.smali"
));
const FOTOK_FONT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFont.smali"
));
const FOTOK_FONT_PICK_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontPickClick.smali"
));
const FOTOK_FONT_DOWNLOAD_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontDownloadClick.smali"
));
const FOTOK_FONT_DOWNLOAD_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontDownloadRunnable.smali"
));
const FOTOK_FONT_RESET_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontResetClick.smali"
));
const FOTOK_RESTART_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokRestartClick.smali"
));
const FOTOK_FONT_TOAST_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontToastRunnable.smali"
));
const FOTOK_BOOL_TOGGLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokBoolToggle.smali"
));
const FOTOK_CLIPBOARD_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokClipboard.smali"
));
const FOTOK_COUNT_OVERRIDE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokCountOverride.smali"
));
const FOTOK_COMMENT_FILTER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentFilter.smali"
));
const FOTOK_COMMENT_FILTER_MENU_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentFilterMenuClick.smali"
));
const FOTOK_COMMENT_FILTER_TEXT_WATCHER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentFilterTextWatcher.smali"
));
const FOTOK_COMMENT_FILTER_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentFilterUi.smali"
));
const FOTOK_COMMENT_TIME_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentTime.smali"
));
const FOTOK_COMMENT_TIME_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentTimeClick.smali"
));
const FOTOK_COMMENT_TIME_CUSTOM_SAVE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/comments/FoTokCommentTimeCustomSaveClick.smali"
));
const FOTOK_FEED_FILTER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokFeedFilter.smali"
));
const FOTOK_CONTENT_CONTROLS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokContentControls.smali"
));
const FOTOK_NOTIFICATION_FILTER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokNotificationFilter.smali"
));
const FOTOK_TIKTOK_YOU_FILTER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokTikTokYouFilter.smali"
));
const FOTOK_MESSAGE_TIME_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokMessageTime.smali"
));
const FOTOK_GROUPS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokGroups.smali"
));
const FOTOK_BUBBLES_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/messages/FoTokBubbles.smali"
));
const FOTOK_AB_OVERRIDES_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/experiments/FoTokAbOverrides.smali"
));
const FOTOK_PLAYBACK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokPlayback.smali"
));
const FOTOK_EXTERNAL_BROWSER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/privacy/FoTokExternalBrowser.smali"
));
const FOTOK_AB_CUSTOM_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/experiments/FoTokAbCustomClick.smali"
));
const FOTOK_AB_CUSTOM_SAVE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/experiments/FoTokAbCustomSaveClick.smali"
));
const FOTOK_REGION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/region/FoTokRegion.smali"
));
const FOTOK_REGION_TEXT_WATCHER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/region/FoTokRegionTextWatcher.smali"
));
const FOTOK_STREAK_AUTO_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokStreakAuto.smali"
));
const FOTOK_STREAK_AUTO_SEND_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokStreakAutoSendRunnable.smali"
));
const FOTOK_STREAK_STICKER_ID_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokStreakStickerId.smali"
));
const FOTOK_STREAK_SCAN_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokStreakScanRunnable.smali"
));
const FOTOK_STREAK_SCHEDULER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokStreakScheduler.smali"
));
const FOTOK_RSS_PREFS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssPrefs.smali"
));
const FOTOK_RSS_FEED_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssFeed.smali"
));
const FOTOK_RSS_PERSON_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssPerson.smali"
));
const FOTOK_RSS_UI_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssUiClick.smali"
));
const FOTOK_RSS_SAVE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssSaveClick.smali"
));
const FOTOK_RSS_CHECK_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssCheckClick.smali"
));
const FOTOK_RSS_SCHEDULER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssScheduler.smali"
));
const FOTOK_RSS_POLL_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssPollRunnable.smali"
));
const FOTOK_RSS_FETCHER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssFetcher.smali"
));
const FOTOK_RSS_CONVERSATION_BRIDGE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssConversationBridge.smali"
));
pub(in crate::smali_patcher) const FOTOK_RSS_INBOX_BRIDGE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssInboxBridge.smali"
));
pub(in crate::smali_patcher) const FOTOK_RSS_INBOX_UI_BRIDGE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssInboxUiBridge.smali"
));
const FOTOK_RSS_INBOX_VIEW_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssInboxView.smali"
));
const FOTOK_RSS_UNREAD_STATE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssUnreadState.smali"
));
const FOTOK_RSS_FAKE_MSG_PROTOCOL_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/rss/FoTokRssFakeMsgProtocol.smali"
));
const FOTOK_SMART_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartClick.smali"
));
const FOTOK_SMART_MENU_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartMenuClick.smali"
));
const FOTOK_SMART_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartUi.smali"
));
const FOTOK_BETA_FLAGS_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/experiments/FoTokBetaFlagsClick.smali"
));
const FOTOK_BETA_FLAGS_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/experiments/FoTokBetaFlagsUi.smali"
));
const FOTOK_APP_ICON_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokAppIcon.smali"
));
const FOTOK_APP_ICON_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokAppIconClick.smali"
));
const FOTOK_APP_ICON_OPEN_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokAppIconOpenClick.smali"
));
const FOTOK_APP_ICON_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokAppIconUi.smali"
));
const FOTOK_ICON_DRAWABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconDrawable.smali"
));
const FOTOK_ICON_PATHS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconPaths.smali"
));
const FOTOK_SOLAR_ICON_PATHS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokSolarIconPaths.smali"
));
const FOTOK_ICON_PACK_ASSET_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconPackAsset.smali"
));
const FOTOK_ICON_PACK_RUNTIME_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconPackRuntime.smali"
));
const FOTOK_ICON_PACK_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconPackClick.smali"
));
const FOTOK_ICON_PACK_OPEN_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconPackOpenClick.smali"
));
const FOTOK_ICON_PACK_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/icons/FoTokIconPackUi.smali"
));
const FOTOK_FAKE_STREAK_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokFakeStreakClick.smali"
));
const FOTOK_FAKE_STREAK_CLICK_1_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokFakeStreakClick$1.smali"
));
const FOTOK_FAKE_STREAK_CLICK_FORM_STATE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokFakeStreakClick$FormState.smali"
));
const FOTOK_FAKE_STREAK_CLICK_OPEN_RUNNABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/streaks/FoTokFakeStreakClick$OpenRunnable.smali"
));
const FOTOK_SMART_RUN_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartRunClick.smali"
));
const FOTOK_SMART_DISPATCHER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartDispatcher.smali"
));
const FOTOK_SMART_DISPATCHER_1_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartDispatcher$1.smali"
));
const FOTOK_SMART_DISPATCHER_2_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSmartDispatcher$2.smali"
));
const FOTOK_HOOK_TOOLS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokHookTools.smali"
));
const FOTOK_CAMERA_60_FPS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokCamera60Fps.smali"
));
const FOTOK_COPY_UID_ACTION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/profiles/FoTokCopyUidAction.smali"
));
const FOTOK_COPY_UID_TYPE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/profiles/FoTokCopyUidType.smali"
));
const FOTOK_COPY_UID_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/profiles/FoTokCopyUidClick.smali"
));
const FOTOK_VERSION_TEXT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokVersionText.smali"
));
const FOTOK_SETTINGS_ACTIVITY_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsActivity.smali"
));
const FOTOK_SECTION_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSectionClick.smali"
));
const FOTOK_SECTION_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSectionUi.smali"
));
const FOTOK_SETTINGS_ACTION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsAction.smali"
));
const FOTOK_SETTINGS_CELL_STATE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsCellState.smali"
));
const FOTOK_SETTINGS_HOOK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsHook.smali"
));
const FOTOK_SETTINGS_LAUNCHER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsLauncher.smali"
));
const FOTOK_LOGO_DRAWABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokLogoDrawable.smali"
));
const FOTOK_SETTINGS_ICON_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsIcon.smali"
));
const FOTOK_SETTINGS_ICON_DRAWABLE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokSettingsIconDrawable.smali"
));
pub(in crate::smali_patcher) const FOTOK_SUPPORT_GROUP_HOOK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokSupportGroupHook.smali"
));
const FOTOK_TOAST_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokToastClick.smali"
));
const FOTOK_TOGGLE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokToggleClick.smali"
));
const FOTOK_DEVICE_INFO_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokDeviceInfoClick.smali"
));
const FOTOK_CREDITS_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokCreditsClick.smali"
));
const FOTOK_URL_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokUrlClick.smali"
));
const FOTOK_OPEN_LOGS_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokOpenLogsClick.smali"
));
const FOTOK_NEWS_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokNewsClick.smali"
));
const FOTOK_OFFLINE_LIMITS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/feed/FoTokOfflineLimits.smali"
));
const FOTOK_HTTP_LOGGER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokHttpLogger.smali"
));
const FOTOK_WS_LOGGER_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokWsLogger.smali"
));
const FOTOK_HTTP_CONNECTION_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokHttpConnection.smali"
));
const FOTOK_HTTP_OUTPUT_STREAM_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/diagnostics/FoTokHttpOutputStream.smali"
));
const FOTOK_FONT_MENU_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontMenuClick.smali"
));
const FOTOK_ACCENT_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokAccent.smali"
));
const FOTOK_ACCENT_VIEW_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokAccentView.smali"
));
const FOTOK_COLOR_MENU_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokColorMenuClick.smali"
));
const FOTOK_COLOR_APPLY_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokColorApplyClick.smali"
));
const FOTOK_COLOR_PRESET_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokColorPresetClick.smali"
));
const FOTOK_COLOR_SCOPE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokColorScopeClick.smali"
));
const FOTOK_COLOR_RESET_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokColorResetClick.smali"
));
const FOTOK_COLOR_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokColorUi.smali"
));
const FOTOK_DYNAMIC_COLORS_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/colors/FoTokDynamicColors.smali"
));
const FOTOK_FONT_PREVIEW_ROW_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontPreviewRow.smali"
));
const FOTOK_FONT_CUSTOM_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontCustomClick.smali"
));
const FOTOK_FONT_DELETE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontDeleteClick.smali"
));
const FOTOK_SYSTEM_FONT_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokSystemFontClick.smali"
));
const FOTOK_FONT_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/appearance/fonts/FoTokFontUi.smali"
));
const FOTOK_UI_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/settings/FoTokUi.smali"
));
const FOTOK_LANGUAGE_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/language/FoTokLanguage.smali"
));
const FOTOK_LANGUAGE_CLICK_SMALI: &str = include_str!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/android/smali/dev/fotok/bridge/language/FoTokLanguageClick.smali"
));

pub(in crate::smali_patcher) const BRIDGE_SMALI_FILES: &[(&str, &str)] = &[
    ("FoTokNative.smali", FOTOK_NATIVE_SMALI),
    ("FoTokMock.smali", FOTOK_MOCK_SMALI),
    ("FoTokCrashHandler.smali", FOTOK_CRASH_HANDLER_SMALI),
    ("FoTokResources.smali", FOTOK_RESOURCES_SMALI),
    ("FoTokInitProvider.smali", FOTOK_INIT_PROVIDER_SMALI),
    (
        "FoTokSettingsSnapshot.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/startup/FoTokSettingsSnapshot.smali"
        ),
    ),
    ("FoTokViewInspector.smali", FOTOK_VIEW_INSPECTOR_SMALI),
    (
        "FoTokViewInspectorTouch.smali",
        FOTOK_VIEW_INSPECTOR_TOUCH_SMALI,
    ),
    (
        "FoTokViewInspectorCallbacks.smali",
        FOTOK_VIEW_INSPECTOR_CALLBACKS_SMALI,
    ),
    (
        "FoTokViewInspectorWindowCallback.smali",
        FOTOK_VIEW_INSPECTOR_WINDOW_CALLBACK_SMALI,
    ),
    (
        "FoTokViewInspectorInstallRunnable.smali",
        FOTOK_VIEW_INSPECTOR_INSTALL_RUNNABLE_SMALI,
    ),
    ("FoTokAvatarDownload.smali", FOTOK_AVATAR_DOWNLOAD_SMALI),
    (
        "FoTokProfileNavigation.smali",
        FOTOK_PROFILE_NAVIGATION_SMALI,
    ),
    (
        "FoTokAvatarAttachRunnable.smali",
        FOTOK_AVATAR_ATTACH_RUNNABLE_SMALI,
    ),
    (
        "FoTokAvatarDownloadClick.smali",
        FOTOK_AVATAR_DOWNLOAD_CLICK_SMALI,
    ),
    ("FoTokJsonMenu.smali", FOTOK_JSON_MENU_SMALI),
    ("FoTokJsonMenuClick.smali", FOTOK_JSON_MENU_CLICK_SMALI),
    (
        "FoTokNativeJsonActions.smali",
        FOTOK_NATIVE_JSON_ACTIONS_SMALI,
    ),
    ("FoTokMessageJson.smali", FOTOK_MESSAGE_JSON_SMALI),
    (
        "FoTokArchiveTask.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/messages/FoTokArchiveTask.smali"
        ),
    ),
    (
        "FoTokJsonText.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokJsonText.smali"
        ),
    ),
    ("FoTokDeletedMessages.smali", FOTOK_DELETED_MESSAGES_SMALI),
    (
        "FoTokDeletedMessages$1.smali",
        FOTOK_DELETED_MESSAGES_1_SMALI,
    ),
    (
        "FoTokDeletedMessages$DownloadedMedia.smali",
        FOTOK_DELETED_MESSAGES_DOWNLOADED_MEDIA_SMALI,
    ),
    (
        "FoTokDeletedMessages$MediaTask.smali",
        FOTOK_DELETED_MESSAGES_MEDIA_TASK_SMALI,
    ),
    (
        "FoTokDeletedMessages$MessageIdentity.smali",
        FOTOK_DELETED_MESSAGES_IDENTITY_SMALI,
    ),
    (
        "FoTokDeletedMessages$OpenSpan.smali",
        FOTOK_DELETED_MESSAGES_OPEN_SPAN_SMALI,
    ),
    (
        "FoTokDeletedMessages$PlayerCleanup.smali",
        FOTOK_DELETED_MESSAGES_PLAYER_CLEANUP_SMALI,
    ),
    (
        "FoTokDeletedMessages$Snapshot.smali",
        FOTOK_DELETED_MESSAGES_SNAPSHOT_SMALI,
    ),
    (
        "FoTokDeletedMessages$StickerBinding.smali",
        FOTOK_DELETED_MESSAGES_STICKER_BINDING_SMALI,
    ),
    (
        "FoTokDeletedMessages$ToastTask.smali",
        FOTOK_DELETED_MESSAGES_TOAST_TASK_SMALI,
    ),
    (
        "FoTokDeletedMessages$WorkerTask.smali",
        FOTOK_DELETED_MESSAGES_WORKER_TASK_SMALI,
    ),
    (
        "FoTokStickerModerationBypass.smali",
        FOTOK_STICKER_MODERATION_BYPASS_SMALI,
    ),
    (
        "FoTokStickerDownloadAction.smali",
        FOTOK_STICKER_DOWNLOAD_ACTION_SMALI,
    ),
    (
        "FoTokStickerDownloadClick.smali",
        FOTOK_STICKER_DOWNLOAD_CLICK_SMALI,
    ),
    (
        "FoTokStickerDownloadMenu.smali",
        FOTOK_STICKER_DOWNLOAD_MENU_SMALI,
    ),
    (
        "FoTokStickerDownloadPopup.smali",
        FOTOK_STICKER_DOWNLOAD_POPUP_SMALI,
    ),
    (
        "FoTokStickerSheetDownload.smali",
        FOTOK_STICKER_SHEET_DOWNLOAD_SMALI,
    ),
    (
        "FoTokStickerSheetDownloadClick.smali",
        FOTOK_STICKER_SHEET_DOWNLOAD_CLICK_SMALI,
    ),
    (
        "FoTokStickerDownloadTask.smali",
        FOTOK_STICKER_DOWNLOAD_TASK_SMALI,
    ),
    (
        "FoTokStickerOriginal.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/stickers/FoTokStickerOriginal.smali"
        ),
    ),
    (
        "FoTokDownloadFolder.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokDownloadFolder.smali"
        ),
    ),
    (
        "FoTokDownloadFolder$Unavailable.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokDownloadFolder$Unavailable.smali"
        ),
    ),
    (
        "FoTokFolderPicker.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokFolderPicker.smali"
        ),
    ),
    (
        "FoTokFolderPicker$1.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokFolderPicker$1.smali"
        ),
    ),
    (
        "FoTokFolderPicker$1$1.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/downloads/FoTokFolderPicker$1$1.smali"
        ),
    ),
    ("FoTokPhotoDownloader.smali", FOTOK_PHOTO_DOWNLOADER_SMALI),
    (
        "FoTokPhotoDownloader$Photo.smali",
        FOTOK_PHOTO_DOWNLOADER_PHOTO_SMALI,
    ),
    (
        "FoTokPhotoDownloadAction.smali",
        FOTOK_PHOTO_DOWNLOAD_ACTION_SMALI,
    ),
    ("FoTokStickerFormat.smali", FOTOK_STICKER_FORMAT_SMALI),
    (
        "FoTokStickerFormatClick.smali",
        FOTOK_STICKER_FORMAT_CLICK_SMALI,
    ),
    (
        "FoTokStickerTranscoder.smali",
        FOTOK_STICKER_TRANSCODER_SMALI,
    ),
    ("FoTokStickerAnimation.smali", FOTOK_STICKER_ANIMATION_SMALI),
    ("FoTokGifEncoder.smali", FOTOK_GIF_ENCODER_SMALI),
    (
        "FoTokGifEncoder$BitWriter.smali",
        FOTOK_GIF_ENCODER_BIT_WRITER_SMALI,
    ),
    (
        "FoTokGifEncoder$ColorBox.smali",
        FOTOK_GIF_ENCODER_COLOR_BOX_SMALI,
    ),
    (
        "FoTokGifEncoder$ColorPoint.smali",
        FOTOK_GIF_ENCODER_COLOR_POINT_SMALI,
    ),
    (
        "FoTokGifEncoder$Palette.smali",
        FOTOK_GIF_ENCODER_PALETTE_SMALI,
    ),
    ("FoTokVideoEncoder.smali", FOTOK_VIDEO_ENCODER_SMALI),
    (
        "FoTokVideoEncoder$EncoderState.smali",
        FOTOK_VIDEO_ENCODER_STATE_SMALI,
    ),
    (
        "FoTokStickerDownloader.smali",
        FOTOK_STICKER_DOWNLOADER_SMALI,
    ),
    ("FoTokMediaVariant.smali", FOTOK_MEDIA_VARIANT_SMALI),
    (
        "FoTokMediaQualityClick.smali",
        FOTOK_MEDIA_QUALITY_CLICK_SMALI,
    ),
    (
        "FoTokMediaDownloader$1.smali",
        FOTOK_MEDIA_DOWNLOADER_COMPARATOR_SMALI,
    ),
    (
        "FoTokMediaDownloader$1$0.smali",
        FOTOK_MEDIA_DOWNLOADER_COMPARE_SMALI,
    ),
    ("FoTokMediaDownloader.smali", FOTOK_MEDIA_DOWNLOADER_SMALI),
    (
        "FoTokMediaDownloadTask.smali",
        FOTOK_MEDIA_DOWNLOAD_TASK_SMALI,
    ),
    (
        "FoTokMediaLongPressAction.smali",
        FOTOK_MEDIA_LONG_PRESS_ACTION_SMALI,
    ),
    (
        "FoTokMediaLongPressMenu.smali",
        FOTOK_MEDIA_LONG_PRESS_MENU_SMALI,
    ),
    (
        "FoTokMediaShareActions.smali",
        FOTOK_MEDIA_SHARE_ACTIONS_SMALI,
    ),
    ("FoTokPrivacy.smali", FOTOK_PRIVACY_SMALI),
    ("FoTokPrivacyUi.smali", FOTOK_PRIVACY_UI_SMALI),
    (
        "FoTokPrivacyOpenClick.smali",
        FOTOK_PRIVACY_OPEN_CLICK_SMALI,
    ),
    (
        "FoTokPrivacyToggleClick.smali",
        FOTOK_PRIVACY_TOGGLE_CLICK_SMALI,
    ),
    (
        "FoTokPrivacyActivitySuccess.smali",
        FOTOK_PRIVACY_ACTIVITY_SUCCESS_SMALI,
    ),
    (
        "FoTokPrivacyReciprocal.smali",
        FOTOK_PRIVACY_RECIPROCAL_SMALI,
    ),
    (
        "FoTokJsonMenuScanRunnable.smali",
        FOTOK_JSON_MENU_SCAN_RUNNABLE_SMALI,
    ),
    (
        "FoTokCrashDialogRunnable.smali",
        FOTOK_CRASH_DIALOG_RUNNABLE_SMALI,
    ),
    (
        "FoTokCrashOpenLogsClick.smali",
        FOTOK_CRASH_OPEN_LOGS_CLICK_SMALI,
    ),
    (
        "FoTokActivityFinishClick.smali",
        FOTOK_ACTIVITY_FINISH_CLICK_SMALI,
    ),
    ("FoTokFooterClick.smali", FOTOK_FOOTER_CLICK_SMALI),
    ("FoTokFont.smali", FOTOK_FONT_SMALI),
    (
        "FoTokBrightness.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/FoTokBrightness.smali"
        ),
    ),
    ("FoTokFontMenuClick.smali", FOTOK_FONT_MENU_CLICK_SMALI),
    ("FoTokFontPreviewRow.smali", FOTOK_FONT_PREVIEW_ROW_SMALI),
    ("FoTokSystemFontClick.smali", FOTOK_SYSTEM_FONT_CLICK_SMALI),
    ("FoTokFontCustomClick.smali", FOTOK_FONT_CUSTOM_CLICK_SMALI),
    ("FoTokFontDeleteClick.smali", FOTOK_FONT_DELETE_CLICK_SMALI),
    ("FoTokFontUi.smali", FOTOK_FONT_UI_SMALI),
    ("FoTokFontPickClick.smali", FOTOK_FONT_PICK_CLICK_SMALI),
    (
        "FoTokFontDownloadClick.smali",
        FOTOK_FONT_DOWNLOAD_CLICK_SMALI,
    ),
    (
        "FoTokFontDownloadRunnable.smali",
        FOTOK_FONT_DOWNLOAD_RUNNABLE_SMALI,
    ),
    ("FoTokFontResetClick.smali", FOTOK_FONT_RESET_CLICK_SMALI),
    ("FoTokRestartClick.smali", FOTOK_RESTART_CLICK_SMALI),
    (
        "FoTokFontToastRunnable.smali",
        FOTOK_FONT_TOAST_RUNNABLE_SMALI,
    ),
    ("FoTokBoolToggle.smali", FOTOK_BOOL_TOGGLE_SMALI),
    ("FoTokClipboard.smali", FOTOK_CLIPBOARD_SMALI),
    ("FoTokCountOverride.smali", FOTOK_COUNT_OVERRIDE_SMALI),
    ("FoTokCommentFilter.smali", FOTOK_COMMENT_FILTER_SMALI),
    (
        "FoTokCommentFilterMenuClick.smali",
        FOTOK_COMMENT_FILTER_MENU_CLICK_SMALI,
    ),
    (
        "FoTokCommentFilterTextWatcher.smali",
        FOTOK_COMMENT_FILTER_TEXT_WATCHER_SMALI,
    ),
    ("FoTokCommentFilterUi.smali", FOTOK_COMMENT_FILTER_UI_SMALI),
    ("FoTokCommentTime.smali", FOTOK_COMMENT_TIME_SMALI),
    (
        "FoTokCommentTimeLayout.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/comments/FoTokCommentTimeLayout.smali"
        ),
    ),
    (
        "FoTokCommentTimeClick.smali",
        FOTOK_COMMENT_TIME_CLICK_SMALI,
    ),
    (
        "FoTokCommentTimeCustomSaveClick.smali",
        FOTOK_COMMENT_TIME_CUSTOM_SAVE_CLICK_SMALI,
    ),
    ("FoTokFeedFilter.smali", FOTOK_FEED_FILTER_SMALI),
    (
        "FoTokFeedDate.smali",
        include_str!("../../../../../android/smali/dev/fotok/bridge/feed/FoTokFeedDate.smali"),
    ),
    ("FoTokContentControls.smali", FOTOK_CONTENT_CONTROLS_SMALI),
    (
        "FoTokNotificationFilter.smali",
        FOTOK_NOTIFICATION_FILTER_SMALI,
    ),
    ("FoTokTikTokYouFilter.smali", FOTOK_TIKTOK_YOU_FILTER_SMALI),
    ("FoTokMessageTime.smali", FOTOK_MESSAGE_TIME_SMALI),
    (
        "FoTokMessageTimeLayout.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/messages/FoTokMessageTimeLayout.smali"
        ),
    ),
    ("FoTokGroups.smali", FOTOK_GROUPS_SMALI),
    ("FoTokBubbles.smali", FOTOK_BUBBLES_SMALI),
    ("FoTokAbOverrides.smali", FOTOK_AB_OVERRIDES_SMALI),
    ("FoTokPlayback.smali", FOTOK_PLAYBACK_SMALI),
    ("FoTokExternalBrowser.smali", FOTOK_EXTERNAL_BROWSER_SMALI),
    (
        "FoTokShareLinks.smali",
        include_str!("../../../../../android/smali/dev/fotok/bridge/privacy/FoTokShareLinks.smali"),
    ),
    ("FoTokAbCustomClick.smali", FOTOK_AB_CUSTOM_CLICK_SMALI),
    (
        "FoTokAbCustomSaveClick.smali",
        FOTOK_AB_CUSTOM_SAVE_CLICK_SMALI,
    ),
    ("FoTokRegion.smali", FOTOK_REGION_SMALI),
    (
        "FoTokRegionTextWatcher.smali",
        FOTOK_REGION_TEXT_WATCHER_SMALI,
    ),
    ("FoTokStreakAuto.smali", FOTOK_STREAK_AUTO_SMALI),
    (
        "FoTokStreakAutoSendRunnable.smali",
        FOTOK_STREAK_AUTO_SEND_RUNNABLE_SMALI,
    ),
    ("FoTokStreakStickerId.smali", FOTOK_STREAK_STICKER_ID_SMALI),
    (
        "FoTokStreakScanRunnable.smali",
        FOTOK_STREAK_SCAN_RUNNABLE_SMALI,
    ),
    ("FoTokStreakScheduler.smali", FOTOK_STREAK_SCHEDULER_SMALI),
    ("FoTokRssPrefs.smali", FOTOK_RSS_PREFS_SMALI),
    ("FoTokRssFeed.smali", FOTOK_RSS_FEED_SMALI),
    ("FoTokRssPerson.smali", FOTOK_RSS_PERSON_SMALI),
    ("FoTokRssUiClick.smali", FOTOK_RSS_UI_CLICK_SMALI),
    ("FoTokRssSaveClick.smali", FOTOK_RSS_SAVE_CLICK_SMALI),
    ("FoTokRssCheckClick.smali", FOTOK_RSS_CHECK_CLICK_SMALI),
    ("FoTokRssScheduler.smali", FOTOK_RSS_SCHEDULER_SMALI),
    ("FoTokRssPollRunnable.smali", FOTOK_RSS_POLL_RUNNABLE_SMALI),
    ("FoTokRssFetcher.smali", FOTOK_RSS_FETCHER_SMALI),
    (
        "FoTokRssConversationBridge.smali",
        FOTOK_RSS_CONVERSATION_BRIDGE_SMALI,
    ),
    ("FoTokRssInboxBridge.smali", FOTOK_RSS_INBOX_BRIDGE_SMALI),
    (
        "FoTokRssInboxUiBridge.smali",
        FOTOK_RSS_INBOX_UI_BRIDGE_SMALI,
    ),
    ("FoTokRssInboxView.smali", FOTOK_RSS_INBOX_VIEW_SMALI),
    ("FoTokRssUnreadState.smali", FOTOK_RSS_UNREAD_STATE_SMALI),
    (
        "FoTokRssFakeMsgProtocol.smali",
        FOTOK_RSS_FAKE_MSG_PROTOCOL_SMALI,
    ),
    ("FoTokSmartClick.smali", FOTOK_SMART_CLICK_SMALI),
    (
        "FoTokSessionExport.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokSessionExport.smali"
        ),
    ),
    (
        "FoTokTokenNotice.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/diagnostics/FoTokTokenNotice.smali"
        ),
    ),
    (
        "FoTokNoticeRules.smali",
        include_str!("../../../../../android/smali/dev/fotok/bridge/feed/FoTokNoticeRules.smali"),
    ),
    ("FoTokSmartMenuClick.smali", FOTOK_SMART_MENU_CLICK_SMALI),
    ("FoTokSmartUi.smali", FOTOK_SMART_UI_SMALI),
    ("FoTokBetaFlagsClick.smali", FOTOK_BETA_FLAGS_CLICK_SMALI),
    ("FoTokBetaFlagsUi.smali", FOTOK_BETA_FLAGS_UI_SMALI),
    ("FoTokAppIcon.smali", FOTOK_APP_ICON_SMALI),
    ("FoTokAppIconClick.smali", FOTOK_APP_ICON_CLICK_SMALI),
    (
        "FoTokAppIconOpenClick.smali",
        FOTOK_APP_ICON_OPEN_CLICK_SMALI,
    ),
    ("FoTokAppIconUi.smali", FOTOK_APP_ICON_UI_SMALI),
    ("FoTokIconDrawable.smali", FOTOK_ICON_DRAWABLE_SMALI),
    ("FoTokIconPaths.smali", FOTOK_ICON_PATHS_SMALI),
    (
        "FoTokInterfaceGlyphs.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/icons/FoTokInterfaceGlyphs.smali"
        ),
    ),
    (
        "FoTokIconRoles.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/icons/FoTokIconRoles.smali"
        ),
    ),
    ("FoTokSolarIconPaths.smali", FOTOK_SOLAR_ICON_PATHS_SMALI),
    ("FoTokIconPackAsset.smali", FOTOK_ICON_PACK_ASSET_SMALI),
    ("FoTokIconPackRuntime.smali", FOTOK_ICON_PACK_RUNTIME_SMALI),
    ("FoTokIconPackClick.smali", FOTOK_ICON_PACK_CLICK_SMALI),
    (
        "FoTokIconPackOpenClick.smali",
        FOTOK_ICON_PACK_OPEN_CLICK_SMALI,
    ),
    ("FoTokIconPackUi.smali", FOTOK_ICON_PACK_UI_SMALI),
    ("FoTokFakeStreakClick.smali", FOTOK_FAKE_STREAK_CLICK_SMALI),
    (
        "FoTokFakeStreakClick$1.smali",
        FOTOK_FAKE_STREAK_CLICK_1_SMALI,
    ),
    (
        "FoTokFakeStreakClick$FormState.smali",
        FOTOK_FAKE_STREAK_CLICK_FORM_STATE_SMALI,
    ),
    (
        "FoTokFakeStreakClick$OpenRunnable.smali",
        FOTOK_FAKE_STREAK_CLICK_OPEN_RUNNABLE_SMALI,
    ),
    ("FoTokSmartRunClick.smali", FOTOK_SMART_RUN_CLICK_SMALI),
    ("FoTokSmartDispatcher.smali", FOTOK_SMART_DISPATCHER_SMALI),
    (
        "FoTokSmartDispatcher$1.smali",
        FOTOK_SMART_DISPATCHER_1_SMALI,
    ),
    (
        "FoTokSmartDispatcher$2.smali",
        FOTOK_SMART_DISPATCHER_2_SMALI,
    ),
    ("FoTokHookTools.smali", FOTOK_HOOK_TOOLS_SMALI),
    ("FoTokCamera60Fps.smali", FOTOK_CAMERA_60_FPS_SMALI),
    (
        "FoTokDirectVideo.smali",
        include_str!("../../../../../android/smali/dev/fotok/bridge/camera/FoTokDirectVideo.smali"),
    ),
    (
        "FoTokNativeCamera.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokNativeCamera.smali"
        ),
    ),
    (
        "FoTokNativeCamera$1.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokNativeCamera$1.smali"
        ),
    ),
    (
        "FoTokRecordingQuality.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/feed/FoTokRecordingQuality.smali"
        ),
    ),
    (
        "FoTokCameraActivity.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokCameraActivity.smali"
        ),
    ),
    (
        "FoTokCameraActivity$1.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokCameraActivity$1.smali"
        ),
    ),
    (
        "FoTokCameraActivity$2.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokCameraActivity$2.smali"
        ),
    ),
    (
        "FoTokCameraActivity$Mode.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokCameraActivity$Mode.smali"
        ),
    ),
    (
        "FoTokCameraActivity$VideoReport.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokCameraActivity$VideoReport.smali"
        ),
    ),
    (
        "FoTokCameraActivity$VideoReport$1.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/camera/FoTokCameraActivity$VideoReport$1.smali"
        ),
    ),
    ("FoTokCopyUidAction.smali", FOTOK_COPY_UID_ACTION_SMALI),
    ("FoTokCopyUidType.smali", FOTOK_COPY_UID_TYPE_SMALI),
    ("FoTokCopyUidClick.smali", FOTOK_COPY_UID_CLICK_SMALI),
    ("FoTokVersionText.smali", FOTOK_VERSION_TEXT_SMALI),
    ("FoTokSettingsActivity.smali", FOTOK_SETTINGS_ACTIVITY_SMALI),
    ("FoTokSectionClick.smali", FOTOK_SECTION_CLICK_SMALI),
    ("FoTokSectionUi.smali", FOTOK_SECTION_UI_SMALI),
    ("FoTokSettingsAction.smali", FOTOK_SETTINGS_ACTION_SMALI),
    (
        "FoTokSettingsCellState.smali",
        FOTOK_SETTINGS_CELL_STATE_SMALI,
    ),
    ("FoTokSettingsHook.smali", FOTOK_SETTINGS_HOOK_SMALI),
    ("FoTokSettingsLauncher.smali", FOTOK_SETTINGS_LAUNCHER_SMALI),
    ("FoTokLogoDrawable.smali", FOTOK_LOGO_DRAWABLE_SMALI),
    ("FoTokSettingsIcon.smali", FOTOK_SETTINGS_ICON_SMALI),
    (
        "FoTokSettingsIconDrawable.smali",
        FOTOK_SETTINGS_ICON_DRAWABLE_SMALI,
    ),
    (
        "FoTokSupportGroupHook.smali",
        FOTOK_SUPPORT_GROUP_HOOK_SMALI,
    ),
    ("FoTokToastClick.smali", FOTOK_TOAST_CLICK_SMALI),
    ("FoTokToggleClick.smali", FOTOK_TOGGLE_CLICK_SMALI),
    ("FoTokDeviceInfoClick.smali", FOTOK_DEVICE_INFO_CLICK_SMALI),
    (
        "FoTokSettingsReport.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/settings/FoTokSettingsReport.smali"
        ),
    ),
    ("FoTokCreditsClick.smali", FOTOK_CREDITS_CLICK_SMALI),
    (
        "FoTokUpdatesClick.smali",
        include_str!(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/android/smali/dev/fotok/bridge/settings/FoTokUpdatesClick.smali"
        )),
    ),
    ("FoTokUrlClick.smali", FOTOK_URL_CLICK_SMALI),
    ("FoTokOpenLogsClick.smali", FOTOK_OPEN_LOGS_CLICK_SMALI),
    ("FoTokNewsClick.smali", FOTOK_NEWS_CLICK_SMALI),
    ("FoTokOfflineLimits.smali", FOTOK_OFFLINE_LIMITS_SMALI),
    ("FoTokHttpLogger.smali", FOTOK_HTTP_LOGGER_SMALI),
    ("FoTokWsLogger.smali", FOTOK_WS_LOGGER_SMALI),
    ("FoTokHttpConnection.smali", FOTOK_HTTP_CONNECTION_SMALI),
    (
        "FoTokHttpOutputStream.smali",
        FOTOK_HTTP_OUTPUT_STREAM_SMALI,
    ),
    ("FoTokAccent.smali", FOTOK_ACCENT_SMALI),
    ("FoTokAccentView.smali", FOTOK_ACCENT_VIEW_SMALI),
    ("FoTokColorMenuClick.smali", FOTOK_COLOR_MENU_CLICK_SMALI),
    ("FoTokColorApplyClick.smali", FOTOK_COLOR_APPLY_CLICK_SMALI),
    (
        "FoTokColorPresetClick.smali",
        FOTOK_COLOR_PRESET_CLICK_SMALI,
    ),
    ("FoTokColorScopeClick.smali", FOTOK_COLOR_SCOPE_CLICK_SMALI),
    ("FoTokColorResetClick.smali", FOTOK_COLOR_RESET_CLICK_SMALI),
    ("FoTokColorUi.smali", FOTOK_COLOR_UI_SMALI),
    ("FoTokDynamicColors.smali", FOTOK_DYNAMIC_COLORS_SMALI),
    (
        "FoTokPaletteStyleClick.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/colors/FoTokPaletteStyleClick.smali"
        ),
    ),
    (
        "FoTokPaletteStyles.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/colors/FoTokPaletteStyles.smali"
        ),
    ),
    (
        "FoTokPaletteTable.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/colors/FoTokPaletteTable.smali"
        ),
    ),
    (
        "FoTokWallpaperTheme.smali",
        include_str!(
            "../../../../../android/smali/dev/fotok/bridge/appearance/colors/FoTokWallpaperTheme.smali"
        ),
    ),
    ("FoTokLanguage.smali", FOTOK_LANGUAGE_SMALI),
    ("FoTokLanguageClick.smali", FOTOK_LANGUAGE_CLICK_SMALI),
    ("FoTokUi.smali", FOTOK_UI_SMALI),
];

pub(in crate::smali_patcher) const OBSOLETE_BRIDGE_SMALI_FILES: &[&str] = &[
    "FoTokProfileStats.smali",
    "FoTokRssFetchCallable.smali",
    "FoTokRssOpenNetHostnameVerifier.smali",
    "FoTokFinishClick.smali",
    "FoTokGeckoFallback.smali",
    "FoTokGameScore.smali",
    "FoTokGameScoreClick.smali",
    "FoTokGameScoreContinuation.smali",
    "FoTokGameScoreRunClick.smali",
    "FoTokGameScoreRunnable.smali",
    "FoTokIconPackApplyRunnable.smali",
    "FoTokIconPackDeleteClick.smali",
    "FoTokMenuIcon.smali",
    "FoTokOfflineLimitClick.smali",
    "FoTokOfflineLimitSaveClick.smali",
    "FoTokStats.smali",
    "FoTokStatsAction.smali",
    "FoTokStatsCellState.smali",
    "FoTokStatsClick.smali",
    "FoTokStatsToggle.smali",
    "FoTokSettingsSaveClick.smali",
    "FoTokSettingsActivity$BoolToggle.smali",
    "FoTokSettingsActivity$SwitchControl.smali",
    "FoTokSvgDrawable.smali",
    "FoTokTheme.smali",
    "FoTokThemeAsset.smali",
    "FoTokThemeDeleteClick.smali",
    "FoTokThemeImports.smali",
    "FoTokThemePickClick.smali",
    "FoTokThemeRuntime.smali",
];
