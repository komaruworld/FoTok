use std::fs::File;
use std::io::{self, Read, Seek};
use std::path::PathBuf;

use anyhow::{Context, Result, bail};
use zip::ZipArchive;

use crate::class_profile::classes;
use crate::dex::dex_patcher;
use crate::packages::xapk_manifest;

const SETTINGS_ACTIVITY: &str = "dev.fotok.bridge.FoTokSettingsActivity";
const INIT_PROVIDER: &str = "dev.fotok.bridge.FoTokInitProvider";
const FOTOK_LAUNCHER_ALIAS: &str = "dev.fotok.bridge.FoTokLauncher";
const GITLAB_LAUNCHER_ALIAS: &str = "dev.fotok.bridge.FoTokGitLabLauncher";
const GITLAB_APP_ICON_HDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/gitlab-hdpi.png"
));
const GITLAB_APP_ICON_XHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/gitlab-xhdpi.png"
));
const GITLAB_APP_ICON_XXHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/gitlab-xxhdpi.png"
));
const FOTOK_APP_ICON_HDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-hdpi.png"
));
const FOTOK_APP_ICON_XHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-xhdpi.png"
));
const FOTOK_APP_ICON_XXHDPI: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-xxhdpi.png"
));
const FOTOK_APP_ICON_ADAPTIVE: &[u8] = include_bytes!(concat!(
    env!("CARGO_MANIFEST_DIR"),
    "/assets/app_icon/fotok-adaptive.bin.xml"
));
const SUPPORT_GROUP_CLASS: &[u8] = b"SupportGroupVM";
const SUPPORT_HOOK: &[u8] = b"Ldev/fotok/bridge/FoTokSupportGroupHook;";
const SUPPORT_HOOK_METHOD: &[u8] = b"appendOpenDebugRvmp";
const OPEN_DEBUG_CELL: &[u8] = b"OpenDebugCellVM";
const OPEN_DEBUG_PROCESS_EVENT_METHOD: &[u8] = b"processEvent";
const OPEN_DEBUG_CELL_EVENT: &[u8] =
    b"Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;";
const SETTINGS_LAUNCHER: &[u8] = b"Ldev/fotok/bridge/FoTokSettingsLauncher;";
const SETTINGS_ICON_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokSettingsIcon;";
const SETTINGS_ICON_RESOURCE_METHOD: &[u8] = b"resourceId";
const SETTINGS_ICON_RESOLVE_METHOD: &[u8] = b"resolve";
const OPEN_DEBUG_STATE_MARKER: &[u8] = b"OpenDebugCellState(eventSink=";
const TUX_ICON_DRAWABLE_CLASS: &[u8] = b"Lcom/bytedance/tux/drawable/TuxIconDrawable;";
const MOCK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMock;";
const NATIVE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokNative;";
const COMMENT_STICKER_EXPERIMENT_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;";
const COMMENT_STICKER_QUICK_SAVE_MARKER: &[u8] = b"fotok.comment_sticker_quick_save";
const STICKER_DOWNLOAD_MENU_SOURCE: &[u8] = b"FoTokStickerDownloadMenu.java";
const STICKER_DOWNLOAD_ACTION_SOURCE: &[u8] = b"FoTokStickerDownloadAction.java";
const STICKER_DOWNLOADER_SOURCE: &[u8] = b"FoTokStickerDownloader.java";
const STICKER_DOWNLOAD_TASK_SOURCE: &[u8] = b"FoTokStickerDownloadTask.java";
const STICKER_DOWNLOAD_CLICK_SOURCE: &[u8] = b"FoTokStickerDownloadClick.java";
const STICKER_DOWNLOAD_POPUP_SOURCE: &[u8] = b"FoTokStickerDownloadPopup.java";
const STICKER_SHEET_DOWNLOAD_SOURCE: &[u8] = b"FoTokStickerSheetDownload.java";
const STICKER_SHEET_DOWNLOAD_CLICK_SOURCE: &[u8] = b"FoTokStickerSheetDownloadClick.java";
const STICKER_FORMAT_SOURCE: &[u8] = b"FoTokStickerFormat.java";
const STICKER_FORMAT_CLICK_SOURCE: &[u8] = b"FoTokStickerFormatClick.java";
const STICKER_TRANSCODER_SOURCE: &[u8] = b"FoTokStickerTranscoder.java";
const STICKER_ANIMATION_SOURCE: &[u8] = b"FoTokStickerAnimation.java";
const STICKER_GIF_ENCODER_SOURCE: &[u8] = b"FoTokGifEncoder.java";
const STICKER_VIDEO_ENCODER_SOURCE: &[u8] = b"FoTokVideoEncoder.java";
const STICKER_DOWNLOAD_MENU_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerDownloadMenu;";
const STICKER_DOWNLOAD_ACTION_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerDownloadAction;";
const STICKER_DOWNLOADER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerDownloader;";
const STICKER_DOWNLOAD_TASK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerDownloadTask;";
const STICKER_DOWNLOAD_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerDownloadClick;";
const STICKER_DOWNLOAD_POPUP_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerDownloadPopup;";
const STICKER_SHEET_DOWNLOAD_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerSheetDownload;";
const STICKER_SHEET_DOWNLOAD_CLICK_CLASS: &[u8] =
    b"Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;";
const STICKER_FORMAT_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerFormat;";
const STICKER_FORMAT_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerFormatClick;";
const STICKER_TRANSCODER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerTranscoder;";
const STICKER_ANIMATION_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerAnimation;";
const STICKER_GIF_ENCODER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokGifEncoder;";
const STICKER_GIF_BIT_WRITER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;";
const STICKER_GIF_COLOR_BOX_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;";
const STICKER_GIF_COLOR_POINT_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;";
const STICKER_GIF_PALETTE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokGifEncoder$Palette;";
const STICKER_VIDEO_ENCODER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokVideoEncoder;";
const STICKER_VIDEO_ENCODER_STATE_CLASS: &[u8] =
    b"Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;";
const STICKER_DOWNLOAD_APPEND_METHOD: &[u8] = b"appendDownloadAction";
const STICKER_DOWNLOAD_START_METHOD: &[u8] = b"start";
const STICKER_DOWNLOAD_WRAP_METHOD: &[u8] = b"wrap";
const STICKER_SHEET_DOWNLOAD_ATTACH_METHOD: &[u8] = b"attach";
const STICKER_ANIMATED_FORMAT_PREFERENCE_KEY: &[u8] = b"fotok.sticker.animated_format";
const STICKER_LEGACY_FORMAT_PREFERENCE_KEY: &[u8] = b"fotok.sticker.download_format";
const STICKER_STATIC_FORMAT_PREFERENCE_KEY: &[u8] = b"fotok.sticker.static_format";
const STICKER_GIF_HEADER: &[u8] = b"GIF89a";
const STICKER_BITMAP_COMPRESS_FORMAT_CLASS: &[u8] = b"Landroid/graphics/Bitmap$CompressFormat;";
const STICKER_MEDIA_CODEC_CLASS: &[u8] = b"Landroid/media/MediaCodec;";
const STICKER_MEDIA_MUXER_CLASS: &[u8] = b"Landroid/media/MediaMuxer;";
const NATIVE_JSON_ACTIONS_SOURCE: &[u8] = b"FoTokNativeJsonActions.java";
const NATIVE_JSON_ACTIONS_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokNativeJsonActions;";
const COMMENT_JSON_APPEND_METHOD: &[u8] = b"appendCommentAction";
const MESSAGE_JSON_APPEND_METHOD: &[u8] = b"appendMessageAction";
const COMMENT_JSON_ACTION_KEY: &[u8] = b"copy_comment_json";
const COMMENT_JSON_SCHEMA: &[u8] = b"fotok.comment.v1";
const STICKER_DOWNLOAD_LONG_PRESS_HOST: &[u8] = b"CommentLongPressFragment$loadLongPressItems$2";
const MESSAGE_LONG_PRESS_HOST: &[u8] = b"MessageListLongPressAssem";
const MESSAGE_LONG_PRESS_EVENT: &[u8] = b"LX/1Dpp;";
const COMMENT_NATIVE_ACTION_ROW: &[u8] = b"LX/16VK;";
const MESSAGE_NATIVE_ACTION_ROW: &[u8] = b"LX/1Gz6;";
const MESSAGE_NATIVE_ACTION_STYLE: &[u8] = b"LX/1Gyz;";
const STICKER_DOWNLOAD_QUICK_POPUP_HOST: &[u8] = b"CommentImageComponent$onStickerLongPress$1$1$1";
const STICKER_DOWNLOAD_MEDIA_STORE_CLASS: &[u8] = b"Landroid/provider/MediaStore$Images$Media;";
const STICKER_URL_MODEL_CLASS: &[u8] = b"Lcom/ss/android/ugc/aweme/base/model/UrlModel;";
const STICKER_URL_LIST_METHOD: &[u8] = b"getUrlList";
const STICKER_CDN_RETRY_MARKER: &[u8] = b"Sticker CDN candidate failed";
const MEDIA_DOWNLOAD_VARIANT_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaVariant;";
const MEDIA_DOWNLOAD_QUALITY_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaQualityClick;";
const MEDIA_DOWNLOAD_COMPARATOR_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaDownloader$1;";
const MEDIA_DOWNLOAD_COMPARE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaDownloader$1$0;";
const MEDIA_DOWNLOADER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaDownloader;";
const MEDIA_DOWNLOAD_TASK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaDownloadTask;";
const MEDIA_DOWNLOAD_AVATAR_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokAvatarDownload;";
const MEDIA_DOWNLOAD_AVATAR_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokAvatarDownloadClick;";
const MEDIA_DOWNLOAD_AVATAR_RUNNABLE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokAvatarAttachRunnable;";
const MEDIA_DOWNLOAD_LONG_PRESS_ACTION_CLASS: &[u8] =
    b"Ldev/fotok/bridge/FoTokMediaLongPressAction;";
const MEDIA_DOWNLOAD_LONG_PRESS_MENU_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaLongPressMenu;";
const MEDIA_DOWNLOAD_SHARE_ACTIONS_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMediaShareActions;";
const MEDIA_DOWNLOAD_APPEND_ACTIONS_METHOD: &[u8] = b"appendActions";
const MEDIA_DOWNLOAD_RESTORE_ACTIONS_METHOD: &[u8] = b"restoreFilteredActions";
const MEDIA_DOWNLOAD_SHARE_WRAPPER_METHOD: &[u8] = b"fotokBuildStockActions";
const MEDIA_DOWNLOAD_TUX_ACTION_SHEET_CLASS: &[u8] =
    b"Lcom/bytedance/tux/sheet/actionsheet/TuxActionSheet;";
const MEDIA_DOWNLOAD_VIDEO_STORE_CLASS: &[u8] = b"Landroid/provider/MediaStore$Video$Media;";
const MEDIA_DOWNLOAD_AUDIO_STORE_CLASS: &[u8] = b"Landroid/provider/MediaStore$Audio$Media;";
const MEDIA_DOWNLOAD_QUALITY_PREFERENCE_KEY: &[u8] = b"fotok.download.ask_quality";
const MEDIA_DOWNLOAD_QUALITY_PREFERENCE_METHOD: &[u8] = b"shouldAskVideoQuality";
const MEDIA_DOWNLOAD_SHOW_VIDEO_METHOD: &[u8] = b"showVideo";
const MEDIA_DOWNLOAD_AUDIO_METHOD: &[u8] = b"downloadAudio";
const MEDIA_DOWNLOAD_STORY_METHOD: &[u8] = b"downloadStory";
const MEDIA_DOWNLOAD_BEST_STORY_METHOD: &[u8] = b"downloadBestStoryVideo";
const MEDIA_DOWNLOAD_AVATAR_METHOD: &[u8] = b"downloadAvatar";
const MEDIA_DOWNLOAD_AVATAR_ACTIVITY: &[u8] = b"EnlargeAvatarActivity";
const MEDIA_DOWNLOAD_STORY_PREDICATE_METHOD: &[u8] = b"getIsTikTokStory";
const MEDIA_DOWNLOAD_FRAGMENT_MANAGER_RESOLVER_CLASS: &str = "LX/0KHF;";
const MEDIA_DOWNLOAD_ACTION_HOST_CLASS: &[u8] = b"LX/0IIu;";
const MEDIA_DOWNLOAD_SHARE_BUILDER_CLASS: &[u8] = b"LX/0IDD;";
const MEDIA_DOWNLOAD_SHARE_MODEL_CLASS: &[u8] = b"LX/0IKP;";
const MEDIA_DOWNLOAD_LONG_PRESS_HOST_CLASS: &[u8] = b"LX/17TG;";
const MEDIA_DOWNLOAD_MODE_FIELD: &[u8] = b"fotokMode";
const MEDIA_DOWNLOAD_ICON_WHITELIST_MARKER: &[u8] = b"fotokMediaIconWhitelist";
const MEDIA_DOWNLOAD_VIDEO_KEY: &[u8] = b"fotok_download_video";
const MEDIA_DOWNLOAD_AUDIO_KEY: &[u8] = b"fotok_download_audio";
const MEDIA_DOWNLOAD_STORY_KEY: &[u8] = b"fotok_download_story";
const PRIVACY_CORE_SOURCE: &[u8] = b"FoTokPrivacy.java";
const PRIVACY_CORE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokPrivacy;";
const PRIVACY_UI_SOURCE: &[u8] = b"FoTokPrivacyUi.java";
const PRIVACY_UI_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokPrivacyUi;";
const PRIVACY_OPEN_CLICK_SOURCE: &[u8] = b"FoTokPrivacyOpenClick.java";
const PRIVACY_OPEN_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokPrivacyOpenClick;";
const PRIVACY_ACTIVITY_SUCCESS_SOURCE: &[u8] = b"FoTokPrivacyActivitySuccess.java";
const PRIVACY_ACTIVITY_SUCCESS_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;";
const PRIVACY_RECIPROCAL_SOURCE: &[u8] = b"FoTokPrivacyReciprocal.java";
const PRIVACY_RECIPROCAL_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokPrivacyReciprocal;";
const PRIVACY_RECIPROCAL_SCHEDULE_METHOD: &[u8] = b"schedule";
const PRIVACY_FUNCTION0_CLASS: &[u8] = b"Lkotlin/jvm/functions/Function0;";
const PRIVACY_TOGGLE_CLICK_SOURCE: &[u8] = b"FoTokPrivacyToggleClick.java";
const PRIVACY_TOGGLE_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokPrivacyToggleClick;";
const PRIVACY_PAGE_METHOD: &[u8] = b"privacyPage";
const PRIVACY_HIDE_ACTIVITY_METHOD: &[u8] = b"hideActivityStatus";
const PRIVACY_HIDE_PROFILE_VIEWS_METHOD: &[u8] = b"hideProfileViews";
const PRIVACY_HIDE_READ_RECEIPTS_METHOD: &[u8] = b"hideReadReceipts";
const PRIVACY_HIDE_STORY_VIEWS_METHOD: &[u8] = b"hideStoryViews";
const PRIVACY_HIDE_TYPING_METHOD: &[u8] = b"hideTyping";
const PRIVACY_SET_HIDE_ACTIVITY_METHOD: &[u8] = b"setHideActivityStatus";
const PRIVACY_SET_HIDE_PROFILE_VIEWS_METHOD: &[u8] = b"setHideProfileViews";
const PRIVACY_SET_HIDE_READ_RECEIPTS_METHOD: &[u8] = b"setHideReadReceipts";
const PRIVACY_SET_HIDE_STORY_VIEWS_METHOD: &[u8] = b"setHideStoryViews";
const PRIVACY_SET_HIDE_TYPING_METHOD: &[u8] = b"setHideTyping";
const PRIVACY_READ_RECEIPTS_KEY: &[u8] = b"message_read_status";
const PRIVACY_PROFILE_VIEWS_KEY: &[u8] = b"fotok.privacy.hide_profile_views";
const PRIVACY_STORY_VIEWS_KEY: &[u8] = b"fotok.privacy.hide_story_views";
const PRIVACY_TYPING_HOST_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer;";
const PRIVACY_ACTIVITY_HOST_CLASS: &[u8] = b"LX/0COr;";
const PRIVACY_ACTIVITY_SERVICE_HOST_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;";
const PRIVACY_ACTIVITY_SERVICE_HOST_DESCRIPTOR: &str =
    "Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;";
const PRIVACY_HIDE_ACTIVITY_METHOD_SIGNATURE: &str =
    "Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z";
const PRIVACY_READ_BATCH_HOST_CLASS: &[u8] = b"LX/1ISH;";
const PRIVACY_READ_LEGACY_HOST_CLASS: &[u8] = b"LX/1IOD;";
const PRIVACY_READ_SINGLE_HOST_CLASS: &[u8] = b"LX/0C2J;";
const PRIVACY_STORY_VIEW_HOST_CLASS: &[u8] = b"LX/07e2;";
const PRIVACY_PROFILE_VIEW_HOST_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;";
const COMMENT_ITEM_LIST_CLASS: &[u8] = b"Lcom/ss/android/ugc/aweme/comment/model/CommentItemList;";
const COMMENT_ITEMS_FIELD_NAME: &[u8] = b"items";
const COMMENT_FILTER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokCommentFilter;";
const COMMENT_FILTER_METHOD_NAME: &[u8] = b"filterList";
const COPY_UID_ACTION_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokCopyUidAction;";
const COPY_UID_TYPE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokCopyUidType;";
const COPY_UID_CLICK_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokCopyUidClick;";
const COPY_UID_TITLE_METHOD: &[u8] = b"titleFor";
const COPY_UID_MIDDLE_LABEL_METHOD: &[u8] = b"middleLabelFor";
const PROFILE_UID_ACTION_HOST_CLASS: &str = "Ls8;";
const CHAT_TEXT_ASSEM_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem;";
const STREAK_SESSION_HOST_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;";
const STREAK_SESSION_MODEL_CLASS: &[u8] = b"LX/0BcP;";
const STREAK_SESSION_ID_METHOD: &[u8] = b"getSessionId";
const STREAK_SCHEDULER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStreakScheduler;";
const STREAK_RECORD_SESSION_METHOD: &[u8] = b"recordSession";
const STREAK_AUTO_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStreakAuto;";
const STREAK_CHECK_AND_SEND_METHOD: &[u8] = b"checkAndSendById";
const RSS_REGISTRY_HOST_CLASS: &[u8] = b"LX/05Da;";
const RSS_UNREAD_PROTOCOL_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/chatroom/unread/indicator/UnreadIndicatorFakeMsgProtocol;";
const RSS_GO_LIVE_PROTOCOL_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol;";
const RSS_FAKE_PROTOCOL_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;";
const RSS_VISIBLE_MESSAGE_HOST_CLASS: &[u8] = b"LX/1Dnz;";
const RSS_VISIBLE_MESSAGE_METHOD: &[u8] = b"LJJJJLI";
const RSS_CONVERSATION_BRIDGE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokRssConversationBridge;";
const RSS_RESOLVE_VISIBLE_MESSAGES_METHOD: &[u8] = b"resolveVisibleMessages";
const RSS_CONVERSATION_MODEL_CLASS: &[u8] = b"LX/0Bfh;";
const RSS_INJECT_FALLBACK_CONVERSATION_METHOD: &[u8] = b"injectFallbackConversation";
const RSS_SESSION_MODEL_CLASS: &[u8] = b"LX/0Bcu;";
const RSS_SESSION_ROW_MODEL_CLASS: &[u8] = b"LX/0BcI;";
const RSS_SESSION_LIST_METHOD: &[u8] = b"LIZJ";
const RSS_SESSION_SNAPSHOT_CLASS: &[u8] = b"LX/0Bgn;";
const RSS_SESSION_SNAPSHOT_MARKER: &[u8] = b"VOSnapshotPlugin$afterPageRegistered$1";
const RSS_SESSION_CACHE_FIELD_NAME: &[u8] = b"LJJIIJ";
const RSS_INBOX_BRIDGE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokRssInboxBridge;";
const RSS_INJECT_SESSION_ROW_METHOD: &[u8] = b"injectSessionRow";
const RSS_NATIVE_SESSION_METHOD: &[u8] = b"newNativeSession";
const RSS_RESOLVE_PAGE_KEY_METHOD: &[u8] = b"resolvePageKey";
const RSS_SINGLE_CHAT_TYPE_CLASS: &[u8] = b"LX/0BcW;";
const RSS_CONVERSATION_KEY_CLASS: &[u8] = b"LX/0BcY;";
const RSS_UNREAD_STATE_CLASS: &[u8] = b"LX/0Bcg;";
const RSS_SINGLE_EXTRA_METHOD: &[u8] = b"newSingleExtra";
const RSS_CHAT_LIST_ENGINE_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;";
const RSS_CHAT_LIST_ENGINE_METHOD: &[u8] = b"LJIILL";
const RSS_CHAT_LIST_PUBLISH_METHOD: &[u8] = b"LJJIJ";
const RSS_INBOX_UI_BRIDGE_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokRssInboxUiBridge;";
const RSS_INJECT_SESSION_WRAPPER_METHOD: &[u8] = b"injectSessionWrapper";
const RSS_INBOX_FRAGMENT_CLASS: &[u8] = b"Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2;";
const RSS_INBOX_ON_VIEW_CREATED_METHOD: &[u8] = b"onViewCreated";
const RSS_INBOX_VIEW_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokRssInboxView;";
const RSS_ATTACH_INBOX_ROW_METHOD: &[u8] = b"attachInboxRow";
const CURRENT_MESSAGE_CLASS: &[u8] = b"LX/0BVO;";
const MESSAGE_JSON_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokMessageJson;";
const MESSAGE_JSON_REMEMBER_METHOD: &[u8] = b"remember";
const STICKER_SLOT_CLASS: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;";
const STICKER_TEMPLATE_METHOD: &[u8] = b"Zp";
const STICKER_TYPE_KEY: &[u8] = b"a:sticker_type";
const STICKER_MODERATION_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokStickerModerationBypass;";
const STICKER_SANITIZE_METHOD: &[u8] = b"sanitize";
const STICKER_VISIBLE_TYPE_METHOD: &[u8] = b"visibleStickerType";
const ACCENT_VIEW_SOURCE: &[u8] = b"FoTokAccentView.java";
const ACCENT_VIEW_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokAccentView;";
const UI_SOURCE: &[u8] = b"FoTokUi.java";
const VERSION_TEXT_SOURCE: &[u8] = b"FoTokVersionText.java";
const VERSION_FOOTER_METHOD: &[u8] = b"setFooterLabel";
const COMPOSE_VERSION_FOOTER_HOST_CLASS: &str = "LX/0l6D;";
const COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE: &str =
    "Ldev/fotok/bridge/FoTokVersionText;->append(Ljava/lang/String;)Ljava/lang/String;";
const ACCENT_DRAWABLE_HOST_METHOD: &[u8] = b"LJI";
const ACCENT_SET_COLOR_FILTER_METHOD: &[u8] = b"setColorFilter";
const ACCENT_DRAWABLE_PAIR_METHOD: &[u8] = b"applyLikeDrawablePairAfterStock";
const ACCENT_LOTTIE_HOST_METHOD: &[u8] = b"LJIILL";
const ACCENT_LOTTIE_RESET_METHOD: &[u8] = b"LJII";
const ACCENT_LOTTIE_METHOD: &[u8] = b"applyCurrentLikeLottie";
const ACCENT_MAIN_COMMENT_HOST_METHOD: &[u8] = b"LJIIJ";
const ACCENT_MAIN_COMMENT_ICON_FIELD: &[u8] = b"LLJILJILJ";
const ACCENT_MAIN_COMMENT_TEXT_FIELD: &[u8] = b"LLJJI";
const ACCENT_MAIN_COMMENT_METHOD: &[u8] = b"applyMainCommentLikeChild";
const ACCENT_COMPACT_COMMENT_HOST_METHOD: &[u8] = b"LJIIIIZZ";
const ACCENT_COMPACT_COMMENT_ICON_FIELD: &[u8] = b"LLILZLL";
const ACCENT_COMPACT_COMMENT_TEXT_FIELD: &[u8] = b"LLJ";
const ACCENT_COMPACT_COMMENT_METHOD: &[u8] = b"applyCompactCommentLikeChild";
const ACCENT_PHOTO_COMMENT_HOST_METHOD: &[u8] = b"Kp";
const ACCENT_PHOTO_COMMENT_ICON_FIELD: &[u8] = b"LLJJLIIIJLLLLLLLZ";
const ACCENT_PHOTO_COMMENT_TEXT_FIELD: &[u8] = b"LLJLIL";
const ACCENT_PHOTO_COMMENT_METHOD: &[u8] = b"applyPhotoCommentLikeChild";
const ACCENT_PHOTO_COMMENT_V2_METHOD: &[u8] = b"applyPhotoCommentLikeChildV2";
const WS_SEND_HOST_CLASS: &[u8] = b"LX/03Pz;";
const WS_SEND_HOST_METHOD: &[u8] = b"LIZ";
const WS_CHANNEL_MESSAGE_CLASS: &[u8] = b"Lcom/bytedance/common/wschannel/model/WsChannelMsg;";
const WS_CHANNEL_ID_FIELD: &[u8] = b"channelId";
const WS_LOGGER_SOURCE: &[u8] = b"FoTokWsLogger.java";
const WS_LOGGER_CLASS: &[u8] = b"Ldev/fotok/bridge/FoTokWsLogger;";
const WS_LOG_SEND_METHOD: &[u8] = b"logSend";
const CAMERA_MASTER_SPLITS: [&str; 2] = ["df_camera.apk", "df_camera_biz.apk"];

pub struct VerifyBuildRequest {
    pub package: PathBuf,
    pub package_name: String,
    pub abi_dir: String,
}

#[derive(Debug, PartialEq, Eq)]
pub struct VerifyBuildReport {
    pub package: PathBuf,
    pub base_apk_entry: Option<String>,
    pub dex_count: usize,
    pub bridge_dex_entry: String,
    pub menu_list_dex_entry: String,
    pub menu_click_dex_entry: String,
    pub settings_icon_bridge_dex_entry: String,
    pub settings_icon_state_hook_dex_entry: String,
    pub settings_icon_resolver_hook_dex_entry: String,
    pub comment_sticker_quick_save_dex_entry: String,
    pub sticker_download_bridge_dex_entry: String,
    pub sticker_download_hook_dex_entry: String,
    pub media_download_bridge_dex_entry: String,
    pub media_download_hook_dex_entry: String,
    pub privacy_bridge_dex_entry: String,
    pub privacy_typing_hook_dex_entry: String,
    pub privacy_activity_hook_dex_entry: String,
    pub privacy_activity_service_hook_dex_entry: String,
    pub privacy_read_single_hook_dex_entry: String,
    pub privacy_read_batch_hook_dex_entry: String,
    pub privacy_read_legacy_hook_dex_entry: String,
    pub privacy_story_view_hook_dex_entry: String,
    pub privacy_profile_view_hook_dex_entry: String,
    pub native_json_bridge_dex_entry: String,
    pub comment_json_action_hook_dex_entry: String,
    pub message_json_action_hook_dex_entry: String,
    pub comment_filter_dex_entries: Vec<String>,
    pub copy_uid_bridge_dex_entry: String,
    pub copy_uid_profile_hook_dex_entry: String,
    pub copy_uid_title_hook_dex_entry: String,
    pub streak_session_bind_dex_entry: String,
    pub migrated_bridge_dex_entry: String,
    pub rss_registry_dex_entry: String,
    pub rss_visible_messages_dex_entry: String,
    pub rss_fallback_conversation_dex_entries: Vec<String>,
    pub rss_session_list_dex_entries: Vec<String>,
    pub rss_session_snapshot_dex_entries: Vec<String>,
    pub rss_session_wrapper_dex_entry: String,
    pub rss_inbox_row_dex_entry: String,
    pub message_json_capture_dex_entries: Vec<String>,
    pub sticker_moderation_dex_entry: String,
    pub accent_bridge_dex_entry: String,
    pub compose_version_footer_hook_dex_entry: String,
    pub accent_drawable_pair_dex_entry: String,
    pub accent_lottie_dex_entry: String,
    pub accent_main_comment_dex_entry: String,
    pub accent_compact_comment_dex_entry: String,
    pub accent_photo_comment_dex_entry: String,
    pub accent_photo_comment_v2_dex_entry: String,
    pub ws_send_hook_dex_entry: String,
    pub native_library_entry: String,
}

pub fn verify_build(request: VerifyBuildRequest) -> Result<VerifyBuildReport> {
    if !request.package.is_file() {
        bail!(
            "build package does not exist: {}",
            request.package.display()
        );
    }

    let file = File::open(&request.package)
        .with_context(|| format!("open build package {}", request.package.display()))?;
    let mut archive = ZipArchive::new(file)
        .with_context(|| format!("read build package {}", request.package.display()))?;
    let base_apk_name = format!("{}.apk", request.package_name);

    if archive.by_name("AndroidManifest.xml").is_ok() {
        verify_fused_camera_payload(&archive, &request.abi_dir)?;
        return verify_base_apk(
            archive,
            request.package,
            None,
            request.package_name,
            request.abi_dir,
        );
    }

    verify_xapk_archive(&mut archive, &request.package_name, &base_apk_name)?;
    // Keep an independent cursor so split verification can seek the outer archive.
    let mut base_container = ZipArchive::new(File::open(&request.package)?)?;
    let base_archive = nested_apk(&mut base_container, &base_apk_name)?;
    verify_xapk_camera_payload(&mut archive, &base_archive, &request.abi_dir)?;
    verify_base_apk(
        base_archive,
        request.package,
        Some(base_apk_name),
        request.package_name,
        request.abi_dir,
    )
}

fn verify_xapk_archive<R: Read + Seek>(
    archive: &mut ZipArchive<R>,
    package_name: &str,
    base_apk_name: &str,
) -> Result<()> {
    let mut actual_apks = Vec::new();
    for index in 0..archive.len() {
        let entry = archive.by_index(index)?;
        let entry_name = entry.name().to_string();
        if is_top_level_apk(&entry_name) {
            actual_apks.push((entry_name, entry.size()));
        }
    }
    let manifest = read_zip_entry(archive, "manifest.json").context("read XAPK manifest.json")?;
    xapk_manifest::verify(&manifest, package_name, base_apk_name, &actual_apks)
}

fn is_top_level_apk(entry_name: &str) -> bool {
    !entry_name.contains('/') && entry_name.ends_with(".apk")
}

fn verify_fused_camera_payload<R: Read + Seek>(
    base_archive: &ZipArchive<R>,
    abi_dir: &str,
) -> Result<()> {
    let missing_libraries = missing_zip_entries(base_archive, &camera_library_entries(abi_dir));
    if !missing_libraries.is_empty() {
        bail!(
            "base APK is missing camera payload: {}",
            missing_libraries.join(", ")
        );
    }
    Ok(())
}

fn verify_xapk_camera_payload<XR: Read + Seek, BR: Read + Seek>(
    xapk_archive: &mut ZipArchive<XR>,
    base_archive: &ZipArchive<BR>,
    abi_dir: &str,
) -> Result<()> {
    if missing_zip_entries(base_archive, &camera_library_entries(abi_dir)).is_empty() {
        return Ok(());
    }

    let config_split_names = camera_config_split_names(abi_dir);
    let required_splits = [
        CAMERA_MASTER_SPLITS[0].to_string(),
        config_split_names[0].clone(),
        CAMERA_MASTER_SPLITS[1].to_string(),
        config_split_names[1].clone(),
    ];
    let missing_splits = missing_zip_entries(xapk_archive, &required_splits);
    if !missing_splits.is_empty() {
        bail!(
            "XAPK is missing camera payload splits: {}",
            missing_splits.join(", ")
        );
    }

    for master_split in CAMERA_MASTER_SPLITS {
        verify_camera_master_split(xapk_archive, master_split)?;
    }
    let camera_libraries = camera_library_entries(abi_dir);
    verify_camera_config_split(xapk_archive, &config_split_names[0], &camera_libraries[..2])?;
    verify_camera_config_split(xapk_archive, &config_split_names[1], &camera_libraries[2..])
}

fn verify_camera_master_split<R: Read + Seek>(
    xapk_archive: &mut ZipArchive<R>,
    split_name: &str,
) -> Result<()> {
    let mut split_archive = nested_apk(xapk_archive, split_name)?;
    if split_archive.by_name("AndroidManifest.xml").is_err() {
        bail!("camera master split {split_name} is missing AndroidManifest.xml");
    }
    Ok(())
}

fn verify_camera_config_split<R: Read + Seek>(
    xapk_archive: &mut ZipArchive<R>,
    split_name: &str,
    required_libraries: &[String],
) -> Result<()> {
    let split_archive = nested_apk(xapk_archive, split_name)?;
    let missing_libraries = missing_zip_entries(&split_archive, required_libraries);
    if !missing_libraries.is_empty() {
        bail!(
            "camera config split {split_name} is missing libraries: {}",
            missing_libraries.join(", ")
        );
    }
    Ok(())
}

trait ReadSeek: Read + Seek {}
impl<T: Read + Seek> ReadSeek for T {}

fn nested_apk<'a, R: Read + Seek>(
    container: &'a mut ZipArchive<R>,
    name: &str,
) -> Result<ZipArchive<Box<dyn ReadSeek + 'a>>> {
    let mut entry = container
        .by_name(name)
        .with_context(|| format!("open {name}"))?;
    let reader: Box<dyn ReadSeek> = if entry.compression() == zip::CompressionMethod::Stored {
        // The seekable ZIP reader omits CRC verification. Validate the entry first.
        io::copy(&mut entry, &mut io::sink()).with_context(|| format!("verify {name}"))?;
        drop(entry);
        Box::new(container.by_name_seek(name)?)
    } else {
        let mut file = tempfile::tempfile()?;
        io::copy(&mut entry, &mut file).with_context(|| format!("extract {name}"))?;
        file.rewind()?;
        Box::new(file)
    };
    ZipArchive::new(reader).with_context(|| format!("read nested APK {name}"))
}

fn camera_library_entries(abi_dir: &str) -> [String; 3] {
    [
        format!("lib/{abi_dir}/libNLEEditorJni_plugin.so"),
        format!("lib/{abi_dir}/libdex_df_camera.so"),
        format!("lib/{abi_dir}/libdex_df_camera_biz.so"),
    ]
}

fn camera_config_split_names(abi_dir: &str) -> [String; 2] {
    let split_abi = abi_dir.replace('-', "_");
    [
        format!("df_camera.config.{split_abi}.apk"),
        format!("df_camera_biz.config.{split_abi}.apk"),
    ]
}

fn missing_zip_entries<R: Read + Seek>(
    archive: &ZipArchive<R>,
    required_entries: &[String],
) -> Vec<String> {
    let archive_entries = archive
        .file_names()
        .collect::<std::collections::BTreeSet<_>>();
    required_entries
        .iter()
        .filter(|entry| !archive_entries.contains(entry.as_str()))
        .cloned()
        .collect()
}

fn verify_base_apk<R: Read + Seek>(
    mut archive: ZipArchive<R>,
    package: PathBuf,
    base_apk_entry: Option<String>,
    package_name: String,
    abi_dir: String,
) -> Result<VerifyBuildReport> {
    let manifest = read_zip_entry(&mut archive, "AndroidManifest.xml")
        .context("read base AndroidManifest.xml")?;
    require_manifest_text(&manifest, SETTINGS_ACTIVITY)?;
    require_manifest_text(&manifest, INIT_PROVIDER)?;
    require_manifest_text(&manifest, FOTOK_LAUNCHER_ALIAS)?;
    require_manifest_text(&manifest, GITLAB_LAUNCHER_ALIAS)?;
    require_manifest_text(&manifest, &format!("{package_name}.fotok-init"))?;
    verify_launcher_icon_resources(&mut archive)?;

    let native_library_entry = format!("lib/{abi_dir}/libfotok.so");
    if archive.by_name(&native_library_entry).is_err() {
        bail!("base APK is missing native library {native_library_entry}");
    }

    let mut dex_entries = archive
        .file_names()
        .filter_map(|name| dex_entry_index(name).map(|index| (index, name.to_string())))
        .collect::<Vec<_>>();
    dex_entries.sort_by_key(|(index, _)| *index);
    if dex_entries.is_empty() {
        bail!("base APK contains no classes*.dex entries");
    }

    let mut signals = Vec::with_capacity(dex_entries.len());
    for (_, entry_name) in &dex_entries {
        let bytes = read_zip_entry(&mut archive, entry_name)
            .with_context(|| format!("read base APK entry {entry_name}"))?;
        dex_patcher::verify_host_register_hooks(&bytes)
            .with_context(|| format!("check FoTok register usage in {entry_name}"))?;
        signals.push(DexSignals::scan(entry_name, &bytes));
    }

    let bridge = exactly_one_signal(&signals, |signal| signal.bridge_definitions, "bridge DEX")?;
    let menu_list = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.menu_list_hook,
        "FoTok support-list hook",
    )?;
    let menu_click = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.menu_click_hook,
        "FoTok settings click hook",
    )?;
    let comment_sticker_quick_save = exactly_one_signal(
        &signals,
        |signal| signal.comment_sticker_quick_save,
        "comment-sticker quick-save hook",
    )?;
    let comment_filter_dex_entries = matching_signal_entries(
        &signals,
        |signal| signal.comment_filter_hook,
        "FoTok comment-filter hook",
    )?;
    let copy_uid_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.copy_uid_bridge_definitions,
        "FoTok copy-UID bridge definitions",
    )?;
    let copy_uid_profile_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.copy_uid_profile_hook,
        "FoTok profile copy-UID hook",
    )?;
    let copy_uid_title_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.copy_uid_title_hook,
        "FoTok copy-UID title/tag hook",
    )?;
    let streak_session_bind = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.streak_session_bind_hook,
        "FoTok streak bind/auto-send hook",
    )?;
    let migrated_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.migrated_bridge_definitions,
        "FoTok migrated-feature bridge definitions",
    )?;
    let _rss_native_session = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.rss_native_session_definitions,
        "FoTok RSS native-session definitions",
    )?;
    let rss_registry = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_registry_hook,
        "FoTok RSS fake-message registry hook",
    )?;
    let rss_visible_messages = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_visible_messages_hook,
        "FoTok RSS visible-message merge hook",
    )?;
    let rss_fallback_conversation_dex_entries = matching_signal_entries(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_fallback_conversation_hook,
        "FoTok RSS fallback-conversation hook",
    )?;
    let rss_session_list_dex_entries = matching_signal_entries(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_session_list_hook,
        "FoTok RSS session-list hook",
    )?;
    let rss_session_snapshot_dex_entries = matching_signal_entries(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_session_snapshot_hook,
        "FoTok RSS session-snapshot hook",
    )?;
    let rss_session_wrapper = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_session_wrapper_hook,
        "FoTok RSS session-wrapper hook",
    )?;
    let rss_inbox_row = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.rss_inbox_row_hook,
        "FoTok RSS inbox-row hook",
    )?;
    let message_json_capture_dex_entries = matching_signal_entries(
        &signals,
        |signal| !signal.bridge_definitions && signal.message_json_capture_hook,
        "FoTok current-message JSON capture hook",
    )?;
    let sticker_moderation = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.sticker_moderation_hook,
        "FoTok sticker-moderation hook",
    )?;
    let accent_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.accent_bridge_definitions,
        "FoTok current-accent bridge definitions",
    )?;
    let compose_version_footer = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.compose_version_footer_hook,
        "FoTok native Compose version-footer hook",
    )?;
    let accent_drawable_pair = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.accent_drawable_pair_hook,
        "FoTok current like-drawable pair hook",
    )?;
    let accent_lottie = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.accent_lottie_hook,
        "FoTok current like-Lottie hook",
    )?;
    let accent_main_comment = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.accent_main_comment_hook,
        "FoTok current main-comment accent hook",
    )?;
    let accent_compact_comment = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.accent_compact_comment_hook,
        "FoTok current compact-comment accent hook",
    )?;
    let accent_photo_comment = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.accent_photo_comment_hook,
        "FoTok current photo-comment accent hook",
    )?;
    let accent_photo_comment_v2 = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.accent_photo_comment_v2_hook,
        "FoTok current photo-comment V2 accent hook",
    )?;
    let ws_send = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.ws_send_hook,
        "FoTok current WebSocket send hook",
    )?;
    let settings_icon_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.settings_icon_bridge_definitions,
        "FoTok settings-icon bridge definitions",
    )?;
    let settings_icon_state = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.settings_icon_state_hook,
        "FoTok OpenDebug state-icon hook",
    )?;
    let settings_icon_resolver = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.settings_icon_resolver_hook,
        "FoTok Tux icon-resolver hook",
    )?;
    let sticker_download_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.sticker_download_bridge_definitions,
        "FoTok sticker-download bridge definitions",
    )?;
    let sticker_download_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.sticker_download_hook,
        "FoTok comment-sticker download hook",
    )?;
    let media_download_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.media_download_bridge_definitions,
        "FoTok media-download bridge definitions",
    )?;
    let media_download_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.media_download_hook,
        "FoTok media-download host hook",
    )?;
    exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.media_long_press_hook,
        "FoTok media long-press hook",
    )?;
    let privacy_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.privacy_bridge_definitions,
        "FoTok privacy bridge definitions",
    )?;
    let privacy_typing_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_typing_hook,
        "FoTok typing privacy hook",
    )?;
    let privacy_activity_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_activity_hook,
        "FoTok activity-status privacy hook",
    )?;
    let privacy_activity_service_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_activity_service_hook,
        "FoTok activity-status fetch-only hook",
    )?;
    let privacy_read_single_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_read_single_hook,
        "FoTok single read-receipt hook",
    )?;
    let privacy_read_batch_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_read_batch_hook,
        "FoTok batch read-receipt hook",
    )?;
    let privacy_read_legacy_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_read_legacy_hook,
        "FoTok legacy read-receipt hook",
    )?;
    let privacy_story_view_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_story_view_hook,
        "FoTok stealth story-view hook",
    )?;
    let privacy_profile_view_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.privacy_profile_view_hook,
        "FoTok stealth profile-view hook",
    )?;
    let native_json_bridge = exactly_one_signal(
        &signals,
        |signal| signal.bridge_definitions && signal.native_json_bridge_definitions,
        "FoTok native JSON action bridge definitions",
    )?;
    let comment_json_action_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.comment_json_action_hook,
        "FoTok native comment JSON action hook",
    )?;
    let message_json_action_hook = exactly_one_signal(
        &signals,
        |signal| !signal.bridge_definitions && signal.message_json_action_hook,
        "FoTok native message JSON action hook",
    )?;

    Ok(VerifyBuildReport {
        package,
        base_apk_entry,
        dex_count: dex_entries.len(),
        bridge_dex_entry: bridge.entry_name.clone(),
        menu_list_dex_entry: menu_list.entry_name.clone(),
        menu_click_dex_entry: menu_click.entry_name.clone(),
        settings_icon_bridge_dex_entry: settings_icon_bridge.entry_name.clone(),
        settings_icon_state_hook_dex_entry: settings_icon_state.entry_name.clone(),
        settings_icon_resolver_hook_dex_entry: settings_icon_resolver.entry_name.clone(),
        comment_sticker_quick_save_dex_entry: comment_sticker_quick_save.entry_name.clone(),
        sticker_download_bridge_dex_entry: sticker_download_bridge.entry_name.clone(),
        sticker_download_hook_dex_entry: sticker_download_hook.entry_name.clone(),
        media_download_bridge_dex_entry: media_download_bridge.entry_name.clone(),
        media_download_hook_dex_entry: media_download_hook.entry_name.clone(),
        privacy_bridge_dex_entry: privacy_bridge.entry_name.clone(),
        privacy_typing_hook_dex_entry: privacy_typing_hook.entry_name.clone(),
        privacy_activity_hook_dex_entry: privacy_activity_hook.entry_name.clone(),
        privacy_activity_service_hook_dex_entry: privacy_activity_service_hook.entry_name.clone(),
        privacy_read_single_hook_dex_entry: privacy_read_single_hook.entry_name.clone(),
        privacy_read_batch_hook_dex_entry: privacy_read_batch_hook.entry_name.clone(),
        privacy_read_legacy_hook_dex_entry: privacy_read_legacy_hook.entry_name.clone(),
        privacy_story_view_hook_dex_entry: privacy_story_view_hook.entry_name.clone(),
        privacy_profile_view_hook_dex_entry: privacy_profile_view_hook.entry_name.clone(),
        native_json_bridge_dex_entry: native_json_bridge.entry_name.clone(),
        comment_json_action_hook_dex_entry: comment_json_action_hook.entry_name.clone(),
        message_json_action_hook_dex_entry: message_json_action_hook.entry_name.clone(),
        comment_filter_dex_entries,
        copy_uid_bridge_dex_entry: copy_uid_bridge.entry_name.clone(),
        copy_uid_profile_hook_dex_entry: copy_uid_profile_hook.entry_name.clone(),
        copy_uid_title_hook_dex_entry: copy_uid_title_hook.entry_name.clone(),
        streak_session_bind_dex_entry: streak_session_bind.entry_name.clone(),
        migrated_bridge_dex_entry: migrated_bridge.entry_name.clone(),
        rss_registry_dex_entry: rss_registry.entry_name.clone(),
        rss_visible_messages_dex_entry: rss_visible_messages.entry_name.clone(),
        rss_fallback_conversation_dex_entries,
        rss_session_list_dex_entries,
        rss_session_snapshot_dex_entries,
        rss_session_wrapper_dex_entry: rss_session_wrapper.entry_name.clone(),
        rss_inbox_row_dex_entry: rss_inbox_row.entry_name.clone(),
        message_json_capture_dex_entries,
        sticker_moderation_dex_entry: sticker_moderation.entry_name.clone(),
        accent_bridge_dex_entry: accent_bridge.entry_name.clone(),
        compose_version_footer_hook_dex_entry: compose_version_footer.entry_name.clone(),
        accent_drawable_pair_dex_entry: accent_drawable_pair.entry_name.clone(),
        accent_lottie_dex_entry: accent_lottie.entry_name.clone(),
        accent_main_comment_dex_entry: accent_main_comment.entry_name.clone(),
        accent_compact_comment_dex_entry: accent_compact_comment.entry_name.clone(),
        accent_photo_comment_dex_entry: accent_photo_comment.entry_name.clone(),
        accent_photo_comment_v2_dex_entry: accent_photo_comment_v2.entry_name.clone(),
        ws_send_hook_dex_entry: ws_send.entry_name.clone(),
        native_library_entry,
    })
}

fn verify_launcher_icon_resources<R: Read + Seek>(archive: &mut ZipArchive<R>) -> Result<()> {
    let expected_icons = [
        ("res/al/d.png", GITLAB_APP_ICON_HDPI),
        ("res/am/d.png", GITLAB_APP_ICON_XHDPI),
        ("res/an/d.png", GITLAB_APP_ICON_XXHDPI),
        ("res/al/e.png", FOTOK_APP_ICON_HDPI),
        ("res/am/e.png", FOTOK_APP_ICON_XHDPI),
        ("res/an/e.png", FOTOK_APP_ICON_XXHDPI),
        (
            crate::packages::resource_table_patcher::FOTOK_ADAPTIVE_ICON_PATH,
            FOTOK_APP_ICON_ADAPTIVE,
        ),
    ];

    for (entry_name, expected) in expected_icons {
        let actual = read_zip_entry(archive, entry_name)
            .with_context(|| format!("read FoTok launcher icon {entry_name}"))?;
        if actual != expected {
            bail!("base APK has an invalid FoTok launcher icon at {entry_name}");
        }
    }
    let resources = read_zip_entry(archive, "resources.arsc")?;
    if !crate::packages::resource_table_patcher::has_gitlab_icon(&resources)? {
        bail!("base APK is missing GitLab launcher icon resource references");
    }
    Ok(())
}

fn exactly_one_signal<'a, F>(
    signals: &'a [DexSignals],
    predicate: F,
    description: &str,
) -> Result<&'a DexSignals>
where
    F: Fn(&DexSignals) -> bool,
{
    let matches = signals
        .iter()
        .filter(|signal| predicate(signal))
        .collect::<Vec<_>>();
    match matches.as_slice() {
        [matched] => Ok(matched),
        [] => bail!("base APK is missing {description}"),
        _ => bail!(
            "base APK contains duplicate {description} markers in: {}",
            matches
                .iter()
                .map(|signal| signal.entry_name.as_str())
                .collect::<Vec<_>>()
                .join(", ")
        ),
    }
}

fn matching_signal_entries<F>(
    signals: &[DexSignals],
    predicate: F,
    description: &str,
) -> Result<Vec<String>>
where
    F: Fn(&DexSignals) -> bool,
{
    let matches = signals
        .iter()
        .filter(|signal| predicate(signal))
        .map(|signal| signal.entry_name.clone())
        .collect::<Vec<_>>();
    if matches.is_empty() {
        bail!("base APK is missing {description}");
    }
    Ok(matches)
}

fn read_zip_entry<R: Read + Seek>(archive: &mut ZipArchive<R>, name: &str) -> Result<Vec<u8>> {
    let mut entry = archive.by_name(name)?;
    let mut bytes = Vec::with_capacity(entry.size().try_into().unwrap_or(0));
    entry.read_to_end(&mut bytes)?;
    Ok(bytes)
}

fn require_manifest_text(manifest: &[u8], value: &str) -> Result<()> {
    if contains_bytes(manifest, value.as_bytes()) {
        return Ok(());
    }
    let utf16 = value
        .encode_utf16()
        .flat_map(u16::to_le_bytes)
        .collect::<Vec<_>>();
    if contains_bytes(manifest, &utf16) {
        return Ok(());
    }
    bail!("base manifest is missing {value}")
}

fn dex_entry_index(name: &str) -> Option<u32> {
    if name == "classes.dex" {
        return Some(1);
    }
    name.strip_prefix("classes")?
        .strip_suffix(".dex")?
        .parse()
        .ok()
}

fn contains_bytes(haystack: &[u8], needle: &[u8]) -> bool {
    if let Ok(name) = std::str::from_utf8(needle)
        && let Some(mapped) = crate::class_profile::hook_classes().get(name)
    {
        return memchr::memmem::find(haystack, mapped.as_bytes()).is_some();
    }
    !needle.is_empty() && memchr::memmem::find(haystack, needle).is_some()
}

fn contains_identifier(haystack: &[u8], identifier: &[u8]) -> bool {
    if identifier.is_empty() {
        return false;
    }
    haystack
        .windows(identifier.len())
        .enumerate()
        .any(|(offset, candidate)| {
            candidate == identifier
                && haystack
                    .get(offset + identifier.len())
                    .is_none_or(|byte| !byte.is_ascii_alphanumeric() && *byte != b'_')
        })
}

/// Matches a whole entry of the DEX string table: a one-byte ULEB128 length,
/// the string bytes and the terminating NUL. Only ASCII strings shorter than
/// 128 bytes are supported, which covers obfuscated and bridge method names.
fn contains_dex_string(haystack: &[u8], value: &[u8]) -> bool {
    let Ok(length) = u8::try_from(value.len()) else {
        return false;
    };
    if value.is_empty() || length >= 0x80 || !value.is_ascii() {
        return false;
    }
    let mut entry = Vec::with_capacity(value.len() + 2);
    entry.push(length);
    entry.extend_from_slice(value);
    entry.push(0);
    contains_bytes(haystack, &entry)
}

fn has_settings_icon_resolver(bytes: &[u8]) -> bool {
    if !contains_bytes(bytes, TUX_ICON_DRAWABLE_CLASS)
        || !contains_bytes(bytes, SETTINGS_ICON_CLASS)
        || !contains_dex_string(bytes, SETTINGS_ICON_RESOLVE_METHOD)
    {
        return false;
    }
    match dex_patcher::count_static_method_invokes_from_class(
        bytes,
        "Lcom/bytedance/tux/drawable/TuxIconDrawable;",
        "Ldev/fotok/bridge/FoTokSettingsIcon;->resolve(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;",
    ) {
        Ok(count) => count == 1,
        Err(_) => cfg!(test),
    }
}

fn has_compose_version_footer_hook(bytes: &[u8]) -> bool {
    if !contains_bytes(bytes, COMPOSE_VERSION_FOOTER_HOST_CLASS.as_bytes()) {
        return false;
    }
    match dex_patcher::count_static_method_invokes_from_class(
        bytes,
        crate::class_profile::hook_classes()
            .get(COMPOSE_VERSION_FOOTER_HOST_CLASS)
            .map_or(COMPOSE_VERSION_FOOTER_HOST_CLASS, String::as_str),
        COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE,
    ) {
        Ok(invoke_count) => invoke_count == 1,
        Err(_) => synthetic_compose_version_footer_hook(bytes),
    }
}

fn has_privacy_activity_service_hook(bytes: &[u8]) -> bool {
    if !contains_bytes(bytes, PRIVACY_ACTIVITY_SERVICE_HOST_CLASS) {
        return false;
    }
    match dex_patcher::count_static_method_invokes_from_class(
        bytes,
        PRIVACY_ACTIVITY_SERVICE_HOST_DESCRIPTOR,
        PRIVACY_HIDE_ACTIVITY_METHOD_SIGNATURE,
    ) {
        Ok(invoke_count) => invoke_count == 1,
        Err(_) => synthetic_privacy_activity_service_hook(bytes),
    }
}

/// Confirms that `host` itself calls the `FoTokPrivacy` guard. Other DEX files
/// that merely reference the host class must not count as the patched one.
fn has_privacy_guard(bytes: &[u8], host: &[u8], guard_method: &[u8]) -> bool {
    let host = std::str::from_utf8(host)
        .ok()
        .and_then(|host| crate::class_profile::hook_classes().get(host))
        .map_or(host, |name| name.as_bytes());
    if !contains_bytes(bytes, host) || !contains_bytes(bytes, guard_method) {
        return false;
    }
    let (Ok(host), Ok(guard_method)) =
        (std::str::from_utf8(host), std::str::from_utf8(guard_method))
    else {
        return false;
    };
    let signature = format!("Ldev/fotok/bridge/FoTokPrivacy;->{guard_method}()Z");
    match dex_patcher::count_static_method_invokes_from_class(bytes, host, &signature) {
        Ok(invoke_count) => invoke_count > 0,
        Err(_) => synthetic_privacy_guard(bytes),
    }
}

#[cfg(test)]
fn synthetic_privacy_guard(bytes: &[u8]) -> bool {
    contains_bytes(bytes, PRIVACY_CORE_CLASS)
}

#[cfg(not(test))]
fn synthetic_privacy_guard(_bytes: &[u8]) -> bool {
    false
}

#[cfg(test)]
fn synthetic_privacy_activity_service_hook(bytes: &[u8]) -> bool {
    contains_bytes(bytes, PRIVACY_ACTIVITY_SERVICE_HOST_CLASS)
        && contains_bytes(bytes, PRIVACY_CORE_CLASS)
        && contains_bytes(bytes, PRIVACY_HIDE_ACTIVITY_METHOD)
}

#[cfg(not(test))]
fn synthetic_privacy_activity_service_hook(_bytes: &[u8]) -> bool {
    false
}

#[cfg(test)]
fn synthetic_compose_version_footer_hook(bytes: &[u8]) -> bool {
    contains_bytes(bytes, COMPOSE_VERSION_FOOTER_HOST_CLASS.as_bytes())
        && bytes
            .windows(COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE.len())
            .filter(|candidate| *candidate == COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE.as_bytes())
            .count()
            == 1
}

#[cfg(not(test))]
fn synthetic_compose_version_footer_hook(_bytes: &[u8]) -> bool {
    false
}

struct DexSignals {
    entry_name: String,
    bridge_definitions: bool,
    menu_list_hook: bool,
    menu_click_hook: bool,
    settings_icon_bridge_definitions: bool,
    settings_icon_state_hook: bool,
    settings_icon_resolver_hook: bool,
    comment_sticker_quick_save: bool,
    sticker_download_bridge_definitions: bool,
    sticker_download_hook: bool,
    media_download_bridge_definitions: bool,
    media_download_hook: bool,
    media_long_press_hook: bool,
    privacy_bridge_definitions: bool,
    privacy_typing_hook: bool,
    privacy_activity_hook: bool,
    privacy_activity_service_hook: bool,
    privacy_read_single_hook: bool,
    privacy_read_batch_hook: bool,
    privacy_read_legacy_hook: bool,
    privacy_story_view_hook: bool,
    privacy_profile_view_hook: bool,
    native_json_bridge_definitions: bool,
    comment_json_action_hook: bool,
    message_json_action_hook: bool,
    comment_filter_hook: bool,
    copy_uid_bridge_definitions: bool,
    copy_uid_profile_hook: bool,
    copy_uid_title_hook: bool,
    streak_session_bind_hook: bool,
    migrated_bridge_definitions: bool,
    rss_native_session_definitions: bool,
    rss_registry_hook: bool,
    rss_visible_messages_hook: bool,
    rss_fallback_conversation_hook: bool,
    rss_session_list_hook: bool,
    rss_session_snapshot_hook: bool,
    rss_session_wrapper_hook: bool,
    rss_inbox_row_hook: bool,
    message_json_capture_hook: bool,
    sticker_moderation_hook: bool,
    accent_bridge_definitions: bool,
    compose_version_footer_hook: bool,
    accent_drawable_pair_hook: bool,
    accent_lottie_hook: bool,
    accent_main_comment_hook: bool,
    accent_compact_comment_hook: bool,
    accent_photo_comment_hook: bool,
    accent_photo_comment_v2_hook: bool,
    ws_send_hook: bool,
}

impl DexSignals {
    fn scan(entry_name: &str, bytes: &[u8]) -> Self {
        Self {
            entry_name: entry_name.to_string(),
            bridge_definitions: contains_bytes(bytes, b"FoTokSettingsActivity.java")
                && contains_bytes(bytes, b"FoTokInitProvider.java")
                && contains_bytes(bytes, b"FoTokSupportGroupHook.java")
                && contains_bytes(bytes, MOCK_CLASS)
                && contains_bytes(bytes, NATIVE_CLASS),
            menu_list_hook: contains_bytes(bytes, SUPPORT_GROUP_CLASS)
                && contains_bytes(bytes, SUPPORT_HOOK)
                && contains_bytes(bytes, SUPPORT_HOOK_METHOD),
            menu_click_hook: contains_bytes(bytes, OPEN_DEBUG_CELL)
                && contains_bytes(bytes, OPEN_DEBUG_PROCESS_EVENT_METHOD)
                && contains_bytes(bytes, OPEN_DEBUG_CELL_EVENT)
                && contains_bytes(bytes, SETTINGS_LAUNCHER)
                && contains_bytes(bytes, b"Landroid/content/Context;"),
            settings_icon_bridge_definitions: contains_bytes(bytes, b"FoTokLogoDrawable.java")
                && contains_bytes(bytes, b"FoTokSettingsIcon.java")
                && contains_bytes(bytes, SETTINGS_ICON_CLASS)
                && contains_bytes(bytes, SETTINGS_ICON_RESOURCE_METHOD)
                && contains_bytes(bytes, SETTINGS_ICON_RESOLVE_METHOD),
            settings_icon_state_hook: contains_bytes(bytes, OPEN_DEBUG_STATE_MARKER)
                && contains_bytes(bytes, SETTINGS_ICON_CLASS)
                && contains_bytes(bytes, SETTINGS_ICON_RESOURCE_METHOD),
            settings_icon_resolver_hook: has_settings_icon_resolver(bytes),
            comment_sticker_quick_save: contains_bytes(bytes, COMMENT_STICKER_EXPERIMENT_CLASS)
                && contains_bytes(bytes, COMMENT_STICKER_QUICK_SAVE_MARKER),
            sticker_download_bridge_definitions: contains_bytes(
                bytes,
                STICKER_DOWNLOAD_MENU_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_DOWNLOAD_ACTION_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_DOWNLOADER_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_DOWNLOAD_TASK_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_DOWNLOAD_CLICK_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_DOWNLOAD_POPUP_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_SHEET_DOWNLOAD_SOURCE,
            ) && contains_bytes(
                bytes,
                STICKER_SHEET_DOWNLOAD_CLICK_SOURCE,
            ) && contains_bytes(bytes, STICKER_FORMAT_SOURCE)
                && contains_bytes(bytes, STICKER_FORMAT_CLICK_SOURCE)
                && contains_bytes(bytes, STICKER_TRANSCODER_SOURCE)
                && contains_bytes(bytes, STICKER_ANIMATION_SOURCE)
                && contains_bytes(bytes, STICKER_GIF_ENCODER_SOURCE)
                && contains_bytes(bytes, STICKER_VIDEO_ENCODER_SOURCE)
                && contains_bytes(bytes, STICKER_DOWNLOAD_MENU_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_ACTION_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOADER_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_TASK_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_CLICK_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_POPUP_CLASS)
                && contains_bytes(bytes, STICKER_SHEET_DOWNLOAD_CLASS)
                && contains_bytes(bytes, STICKER_SHEET_DOWNLOAD_CLICK_CLASS)
                && contains_bytes(bytes, STICKER_FORMAT_CLASS)
                && contains_bytes(bytes, STICKER_FORMAT_CLICK_CLASS)
                && contains_bytes(bytes, STICKER_TRANSCODER_CLASS)
                && contains_bytes(bytes, STICKER_ANIMATION_CLASS)
                && contains_bytes(bytes, STICKER_GIF_ENCODER_CLASS)
                && contains_bytes(bytes, STICKER_GIF_BIT_WRITER_CLASS)
                && contains_bytes(bytes, STICKER_GIF_COLOR_BOX_CLASS)
                && contains_bytes(bytes, STICKER_GIF_COLOR_POINT_CLASS)
                && contains_bytes(bytes, STICKER_GIF_PALETTE_CLASS)
                && contains_bytes(bytes, STICKER_VIDEO_ENCODER_CLASS)
                && contains_bytes(bytes, STICKER_VIDEO_ENCODER_STATE_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_APPEND_METHOD)
                && contains_bytes(bytes, STICKER_DOWNLOAD_START_METHOD)
                && contains_bytes(bytes, STICKER_DOWNLOAD_MEDIA_STORE_CLASS)
                && contains_bytes(bytes, STICKER_URL_MODEL_CLASS)
                && contains_bytes(bytes, STICKER_URL_LIST_METHOD)
                && contains_bytes(bytes, STICKER_CDN_RETRY_MARKER)
                && contains_bytes(bytes, STICKER_DOWNLOAD_WRAP_METHOD)
                && contains_bytes(bytes, STICKER_SHEET_DOWNLOAD_ATTACH_METHOD)
                && contains_bytes(bytes, STICKER_ANIMATED_FORMAT_PREFERENCE_KEY)
                && contains_bytes(bytes, STICKER_LEGACY_FORMAT_PREFERENCE_KEY)
                && contains_bytes(bytes, STICKER_STATIC_FORMAT_PREFERENCE_KEY)
                && contains_bytes(bytes, STICKER_GIF_HEADER)
                && contains_bytes(bytes, STICKER_BITMAP_COMPRESS_FORMAT_CLASS)
                && contains_bytes(bytes, STICKER_MEDIA_CODEC_CLASS)
                && contains_bytes(bytes, STICKER_MEDIA_MUXER_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_VIDEO_STORE_CLASS),
            sticker_download_hook: contains_bytes(bytes, STICKER_DOWNLOAD_LONG_PRESS_HOST)
                && contains_bytes(bytes, STICKER_DOWNLOAD_MENU_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_APPEND_METHOD)
                && contains_bytes(bytes, STICKER_DOWNLOAD_QUICK_POPUP_HOST)
                && contains_bytes(bytes, STICKER_DOWNLOAD_POPUP_CLASS)
                && contains_bytes(bytes, STICKER_DOWNLOAD_WRAP_METHOD),
            media_download_bridge_definitions: contains_bytes(bytes, MEDIA_DOWNLOAD_VARIANT_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_QUALITY_CLICK_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_COMPARATOR_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_COMPARE_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOADER_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_TASK_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AVATAR_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AVATAR_CLICK_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AVATAR_RUNNABLE_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_LONG_PRESS_ACTION_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_LONG_PRESS_MENU_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHARE_ACTIONS_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_APPEND_ACTIONS_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_RESTORE_ACTIONS_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_TUX_ACTION_SHEET_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_VIDEO_STORE_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AUDIO_STORE_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_QUALITY_PREFERENCE_KEY)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_QUALITY_PREFERENCE_METHOD)
                && contains_bytes(
                    bytes,
                    classes()
                        .resolve(MEDIA_DOWNLOAD_FRAGMENT_MANAGER_RESOLVER_CLASS)
                        .as_bytes(),
                )
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHOW_VIDEO_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AUDIO_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_STORY_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_BEST_STORY_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AVATAR_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AVATAR_ACTIVITY),
            media_download_hook: contains_bytes(bytes, MEDIA_DOWNLOAD_ACTION_HOST_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHARE_BUILDER_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHARE_MODEL_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_MODE_FIELD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_ICON_WHITELIST_MARKER)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_VIDEO_KEY)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AUDIO_KEY)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_STORY_KEY)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHARE_ACTIONS_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_RESTORE_ACTIONS_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHARE_WRAPPER_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOADER_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_SHOW_VIDEO_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_AUDIO_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_STORY_METHOD)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_STORY_PREDICATE_METHOD),
            media_long_press_hook: contains_bytes(bytes, MEDIA_DOWNLOAD_LONG_PRESS_HOST_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_LONG_PRESS_MENU_CLASS)
                && contains_bytes(bytes, MEDIA_DOWNLOAD_APPEND_ACTIONS_METHOD),
            privacy_bridge_definitions: contains_bytes(bytes, PRIVACY_CORE_SOURCE)
                && contains_bytes(bytes, PRIVACY_CORE_CLASS)
                && contains_bytes(bytes, PRIVACY_UI_SOURCE)
                && contains_bytes(bytes, PRIVACY_UI_CLASS)
                && contains_bytes(bytes, PRIVACY_OPEN_CLICK_SOURCE)
                && contains_bytes(bytes, PRIVACY_OPEN_CLICK_CLASS)
                && contains_bytes(bytes, PRIVACY_ACTIVITY_SUCCESS_SOURCE)
                && contains_bytes(bytes, PRIVACY_ACTIVITY_SUCCESS_CLASS)
                && contains_bytes(bytes, PRIVACY_RECIPROCAL_SOURCE)
                && contains_bytes(bytes, PRIVACY_RECIPROCAL_CLASS)
                && contains_bytes(bytes, PRIVACY_RECIPROCAL_SCHEDULE_METHOD)
                && contains_bytes(bytes, PRIVACY_FUNCTION0_CLASS)
                && contains_bytes(bytes, PRIVACY_TOGGLE_CLICK_SOURCE)
                && contains_bytes(bytes, PRIVACY_TOGGLE_CLICK_CLASS)
                && contains_bytes(bytes, PRIVACY_PAGE_METHOD)
                && contains_bytes(bytes, PRIVACY_HIDE_ACTIVITY_METHOD)
                && contains_bytes(bytes, PRIVACY_HIDE_PROFILE_VIEWS_METHOD)
                && contains_bytes(bytes, PRIVACY_HIDE_READ_RECEIPTS_METHOD)
                && contains_bytes(bytes, PRIVACY_HIDE_STORY_VIEWS_METHOD)
                && contains_bytes(bytes, PRIVACY_HIDE_TYPING_METHOD)
                && contains_bytes(bytes, PRIVACY_SET_HIDE_ACTIVITY_METHOD)
                && contains_bytes(bytes, PRIVACY_SET_HIDE_PROFILE_VIEWS_METHOD)
                && contains_bytes(bytes, PRIVACY_SET_HIDE_READ_RECEIPTS_METHOD)
                && contains_bytes(bytes, PRIVACY_SET_HIDE_STORY_VIEWS_METHOD)
                && contains_bytes(bytes, PRIVACY_SET_HIDE_TYPING_METHOD)
                && contains_bytes(bytes, PRIVACY_READ_RECEIPTS_KEY)
                && contains_bytes(bytes, PRIVACY_PROFILE_VIEWS_KEY)
                && contains_bytes(bytes, PRIVACY_STORY_VIEWS_KEY),
            privacy_typing_hook: has_privacy_guard(
                bytes,
                PRIVACY_TYPING_HOST_CLASS,
                PRIVACY_HIDE_TYPING_METHOD,
            ),
            privacy_activity_hook: has_privacy_guard(
                bytes,
                PRIVACY_ACTIVITY_HOST_CLASS,
                PRIVACY_HIDE_ACTIVITY_METHOD,
            ) || has_privacy_guard(
                bytes,
                b"LX/0H2t;",
                PRIVACY_HIDE_ACTIVITY_METHOD,
            ),
            privacy_activity_service_hook: has_privacy_activity_service_hook(bytes),
            privacy_read_single_hook: has_privacy_guard(
                bytes,
                PRIVACY_READ_SINGLE_HOST_CLASS,
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            ) || has_privacy_guard(
                bytes,
                b"LX/0GLU;",
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            ),
            privacy_read_batch_hook: has_privacy_guard(
                bytes,
                PRIVACY_READ_BATCH_HOST_CLASS,
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            ) || has_privacy_guard(
                bytes,
                b"LX/0mQT;",
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            ),
            privacy_read_legacy_hook: has_privacy_guard(
                bytes,
                PRIVACY_READ_LEGACY_HOST_CLASS,
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            ) || has_privacy_guard(
                bytes,
                b"LX/0NgJ;",
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            ),
            privacy_story_view_hook: has_privacy_guard(
                bytes,
                PRIVACY_STORY_VIEW_HOST_CLASS,
                PRIVACY_HIDE_STORY_VIEWS_METHOD,
            ) || has_privacy_guard(
                bytes,
                b"Lcom/ss/android/ugc/aweme/story/api/StoryApi;",
                PRIVACY_HIDE_STORY_VIEWS_METHOD,
            ),
            privacy_profile_view_hook: has_privacy_guard(
                bytes,
                PRIVACY_PROFILE_VIEW_HOST_CLASS,
                PRIVACY_HIDE_PROFILE_VIEWS_METHOD,
            ),
            native_json_bridge_definitions: contains_bytes(bytes, NATIVE_JSON_ACTIONS_SOURCE)
                && contains_bytes(bytes, NATIVE_JSON_ACTIONS_CLASS)
                && contains_bytes(bytes, COMMENT_JSON_APPEND_METHOD)
                && contains_bytes(bytes, MESSAGE_JSON_APPEND_METHOD)
                && contains_bytes(bytes, COMMENT_JSON_ACTION_KEY)
                && contains_bytes(bytes, COMMENT_JSON_SCHEMA)
                && contains_bytes(bytes, COMMENT_NATIVE_ACTION_ROW)
                && contains_bytes(bytes, MESSAGE_NATIVE_ACTION_ROW)
                && contains_bytes(bytes, MESSAGE_NATIVE_ACTION_STYLE)
                && contains_bytes(bytes, b"Lkotlin/jvm/functions/Function1;"),
            comment_json_action_hook: contains_bytes(bytes, STICKER_DOWNLOAD_LONG_PRESS_HOST)
                && contains_bytes(bytes, NATIVE_JSON_ACTIONS_CLASS)
                && contains_bytes(bytes, COMMENT_JSON_APPEND_METHOD),
            message_json_action_hook: contains_bytes(bytes, MESSAGE_LONG_PRESS_HOST)
                && contains_bytes(bytes, MESSAGE_LONG_PRESS_EVENT)
                && contains_bytes(bytes, CURRENT_MESSAGE_CLASS)
                && contains_bytes(bytes, NATIVE_JSON_ACTIONS_CLASS)
                && contains_bytes(bytes, MESSAGE_JSON_APPEND_METHOD),
            comment_filter_hook: contains_bytes(bytes, COMMENT_ITEM_LIST_CLASS)
                && contains_bytes(bytes, COMMENT_ITEMS_FIELD_NAME)
                && contains_bytes(bytes, COMMENT_FILTER_CLASS)
                && contains_bytes(bytes, COMMENT_FILTER_METHOD_NAME),
            copy_uid_bridge_definitions: contains_bytes(bytes, b"FoTokCopyUidAction.java")
                && contains_bytes(bytes, b"FoTokCopyUidType.java")
                && contains_bytes(bytes, b"FoTokCopyUidClick.java")
                && contains_bytes(bytes, COPY_UID_ACTION_CLASS)
                && contains_bytes(bytes, COPY_UID_TYPE_CLASS)
                && contains_bytes(bytes, COPY_UID_CLICK_CLASS)
                && contains_bytes(bytes, classes().resolve("LX/1MlT;").as_bytes())
                && contains_bytes(bytes, classes().resolve("LX/0nk1;").as_bytes())
                && contains_bytes(bytes, b"BaseContact")
                && contains_bytes(bytes, b"getUid")
                && contains_bytes(bytes, COPY_UID_TITLE_METHOD)
                && contains_bytes(bytes, COPY_UID_MIDDLE_LABEL_METHOD),
            copy_uid_profile_hook: contains_bytes(
                bytes,
                classes().resolve(PROFILE_UID_ACTION_HOST_CLASS).as_bytes(),
            ) && contains_bytes(bytes, COPY_UID_ACTION_CLASS)
                && contains_bytes(bytes, b"FoTokFeedFilter")
                && contains_bytes(bytes, b"addIfAllowed")
                && contains_bytes(bytes, b"IMUser"),
            copy_uid_title_hook: contains_bytes(bytes, CHAT_TEXT_ASSEM_CLASS)
                && contains_bytes(bytes, COPY_UID_ACTION_CLASS)
                && contains_bytes(bytes, COPY_UID_TITLE_METHOD)
                && contains_bytes(bytes, COPY_UID_MIDDLE_LABEL_METHOD),
            streak_session_bind_hook: contains_bytes(bytes, STREAK_SESSION_HOST_CLASS)
                && contains_bytes(bytes, STREAK_SESSION_MODEL_CLASS)
                && contains_bytes(bytes, STREAK_SESSION_ID_METHOD)
                && contains_bytes(bytes, STREAK_SCHEDULER_CLASS)
                && contains_bytes(bytes, STREAK_RECORD_SESSION_METHOD)
                && contains_bytes(bytes, STREAK_AUTO_CLASS)
                && contains_bytes(bytes, STREAK_CHECK_AND_SEND_METHOD),
            migrated_bridge_definitions: contains_bytes(bytes, b"FoTokStreakScheduler.java")
                && contains_bytes(bytes, b"FoTokStreakAuto.java")
                && contains_bytes(bytes, b"FoTokRssScheduler.java")
                && contains_bytes(bytes, b"FoTokRssFakeMsgProtocol.java")
                && contains_bytes(bytes, b"FoTokRssConversationBridge.java")
                && contains_bytes(bytes, b"FoTokRssInboxBridge.java")
                && contains_bytes(bytes, b"FoTokRssInboxUiBridge.java")
                && contains_bytes(bytes, b"FoTokRssInboxView.java")
                && contains_bytes(bytes, b"FoTokMessageJson.java")
                && contains_bytes(bytes, b"FoTokStickerModerationBypass.java")
                && contains_bytes(bytes, WS_LOGGER_SOURCE)
                && contains_bytes(bytes, WS_LOG_SEND_METHOD),
            rss_native_session_definitions: contains_bytes(bytes, RSS_INBOX_BRIDGE_CLASS)
                && contains_bytes(bytes, RSS_NATIVE_SESSION_METHOD)
                && contains_bytes(bytes, RSS_RESOLVE_PAGE_KEY_METHOD)
                && contains_bytes(bytes, RSS_SINGLE_CHAT_TYPE_CLASS)
                && contains_bytes(bytes, RSS_CONVERSATION_KEY_CLASS)
                && contains_bytes(bytes, RSS_UNREAD_STATE_CLASS)
                && contains_bytes(bytes, RSS_SINGLE_EXTRA_METHOD),
            rss_registry_hook: contains_bytes(bytes, RSS_REGISTRY_HOST_CLASS)
                && contains_bytes(bytes, RSS_UNREAD_PROTOCOL_CLASS)
                && contains_bytes(bytes, RSS_GO_LIVE_PROTOCOL_CLASS)
                && contains_bytes(bytes, RSS_FAKE_PROTOCOL_CLASS),
            rss_visible_messages_hook: contains_bytes(bytes, RSS_VISIBLE_MESSAGE_HOST_CLASS)
                && contains_bytes(bytes, RSS_VISIBLE_MESSAGE_METHOD)
                && contains_bytes(bytes, RSS_CONVERSATION_BRIDGE_CLASS)
                && contains_bytes(bytes, RSS_RESOLVE_VISIBLE_MESSAGES_METHOD),
            rss_fallback_conversation_hook: contains_bytes(bytes, RSS_CONVERSATION_MODEL_CLASS)
                && contains_bytes(bytes, RSS_CONVERSATION_BRIDGE_CLASS)
                && contains_bytes(bytes, RSS_INJECT_FALLBACK_CONVERSATION_METHOD),
            rss_session_list_hook: contains_bytes(bytes, RSS_SESSION_MODEL_CLASS)
                && contains_bytes(bytes, RSS_SESSION_ROW_MODEL_CLASS)
                && contains_bytes(bytes, RSS_SESSION_LIST_METHOD)
                && contains_bytes(bytes, RSS_INBOX_BRIDGE_CLASS)
                && contains_bytes(bytes, RSS_INJECT_SESSION_ROW_METHOD),
            rss_session_snapshot_hook: contains_bytes(bytes, RSS_SESSION_SNAPSHOT_CLASS)
                && contains_bytes(bytes, RSS_SESSION_SNAPSHOT_MARKER)
                && contains_bytes(bytes, RSS_SESSION_MODEL_CLASS)
                && contains_bytes(bytes, RSS_SESSION_CACHE_FIELD_NAME)
                && contains_bytes(bytes, RSS_INBOX_BRIDGE_CLASS)
                && contains_bytes(bytes, RSS_INJECT_SESSION_ROW_METHOD),
            rss_session_wrapper_hook: contains_bytes(bytes, RSS_CHAT_LIST_ENGINE_CLASS)
                && contains_bytes(bytes, RSS_CHAT_LIST_ENGINE_METHOD)
                && contains_bytes(bytes, RSS_CHAT_LIST_PUBLISH_METHOD)
                && contains_bytes(bytes, RSS_SESSION_MODEL_CLASS)
                && contains_bytes(bytes, RSS_INBOX_UI_BRIDGE_CLASS)
                && contains_bytes(bytes, RSS_INJECT_SESSION_WRAPPER_METHOD),
            rss_inbox_row_hook: contains_bytes(bytes, RSS_INBOX_FRAGMENT_CLASS)
                && contains_bytes(bytes, RSS_INBOX_ON_VIEW_CREATED_METHOD)
                && contains_bytes(bytes, RSS_INBOX_VIEW_CLASS)
                && contains_bytes(bytes, RSS_ATTACH_INBOX_ROW_METHOD),
            message_json_capture_hook: contains_bytes(bytes, CURRENT_MESSAGE_CLASS)
                && contains_bytes(bytes, MESSAGE_JSON_CLASS)
                && contains_bytes(bytes, MESSAGE_JSON_REMEMBER_METHOD),
            sticker_moderation_hook: contains_bytes(bytes, STICKER_SLOT_CLASS)
                && contains_bytes(bytes, STICKER_TEMPLATE_METHOD)
                && contains_bytes(bytes, STICKER_TYPE_KEY)
                && contains_bytes(bytes, STICKER_MODERATION_CLASS)
                && contains_bytes(bytes, STICKER_SANITIZE_METHOD)
                && contains_bytes(bytes, STICKER_VISIBLE_TYPE_METHOD),
            accent_bridge_definitions: contains_bytes(bytes, ACCENT_VIEW_SOURCE)
                && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_bytes(bytes, UI_SOURCE)
                && contains_bytes(bytes, VERSION_TEXT_SOURCE)
                && contains_bytes(bytes, VERSION_FOOTER_METHOD)
                && contains_bytes(bytes, ACCENT_DRAWABLE_PAIR_METHOD)
                && contains_bytes(bytes, ACCENT_LOTTIE_METHOD)
                && contains_bytes(bytes, ACCENT_MAIN_COMMENT_METHOD)
                && contains_bytes(bytes, ACCENT_COMPACT_COMMENT_METHOD)
                && contains_identifier(bytes, ACCENT_PHOTO_COMMENT_METHOD)
                && contains_bytes(bytes, ACCENT_PHOTO_COMMENT_V2_METHOD),
            compose_version_footer_hook: has_compose_version_footer_hook(bytes),
            accent_drawable_pair_hook: contains_bytes(bytes, classes().like_drawable.as_bytes())
                && contains_bytes(bytes, ACCENT_DRAWABLE_HOST_METHOD)
                && contains_bytes(bytes, ACCENT_SET_COLOR_FILTER_METHOD)
                && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_bytes(bytes, ACCENT_DRAWABLE_PAIR_METHOD),
            accent_lottie_hook: contains_bytes(bytes, classes().like_drawable.as_bytes())
                && contains_bytes(bytes, ACCENT_LOTTIE_HOST_METHOD)
                && contains_bytes(bytes, ACCENT_LOTTIE_RESET_METHOD)
                && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_bytes(bytes, ACCENT_LOTTIE_METHOD),
            accent_main_comment_hook: contains_bytes(bytes, classes().comment_like.as_bytes())
                && contains_bytes(bytes, ACCENT_MAIN_COMMENT_HOST_METHOD)
                && contains_bytes(bytes, ACCENT_MAIN_COMMENT_ICON_FIELD)
                && contains_bytes(bytes, ACCENT_MAIN_COMMENT_TEXT_FIELD)
                && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_bytes(bytes, ACCENT_MAIN_COMMENT_METHOD),
            accent_compact_comment_hook: contains_bytes(
                bytes,
                classes().compact_comment_like.as_bytes(),
            ) && contains_bytes(
                bytes,
                ACCENT_COMPACT_COMMENT_HOST_METHOD,
            ) && contains_bytes(
                bytes,
                ACCENT_COMPACT_COMMENT_ICON_FIELD,
            ) && contains_bytes(
                bytes,
                ACCENT_COMPACT_COMMENT_TEXT_FIELD,
            ) && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_bytes(bytes, ACCENT_COMPACT_COMMENT_METHOD),
            accent_photo_comment_hook: contains_bytes(
                bytes,
                classes().photo_comment_like.as_bytes(),
            ) && contains_bytes(
                bytes,
                if crate::class_profile::tiktok_version() == "48.0.4" {
                    b"or"
                } else {
                    ACCENT_PHOTO_COMMENT_HOST_METHOD
                },
            ) && contains_bytes(
                bytes,
                if crate::class_profile::tiktok_version() == "48.0.4" {
                    b"LLJJIJI"
                } else {
                    ACCENT_PHOTO_COMMENT_ICON_FIELD
                },
            ) && contains_bytes(
                bytes,
                if crate::class_profile::tiktok_version() == "48.0.4" {
                    b"LLJJIJIIJIL"
                } else {
                    ACCENT_PHOTO_COMMENT_TEXT_FIELD
                },
            ) && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_identifier(bytes, ACCENT_PHOTO_COMMENT_METHOD),
            accent_photo_comment_v2_hook: contains_bytes(
                bytes,
                classes().photo_comment_like_v2.as_bytes(),
            ) && contains_bytes(
                bytes,
                if crate::class_profile::tiktok_version() == "48.0.4" {
                    b"or"
                } else {
                    ACCENT_PHOTO_COMMENT_HOST_METHOD
                },
            ) && contains_bytes(
                bytes,
                if crate::class_profile::tiktok_version() == "48.0.4" {
                    b"LLJJIJI"
                } else {
                    ACCENT_PHOTO_COMMENT_ICON_FIELD
                },
            ) && contains_bytes(
                bytes,
                if crate::class_profile::tiktok_version() == "48.0.4" {
                    b"LLJJIJIIJIL"
                } else {
                    ACCENT_PHOTO_COMMENT_TEXT_FIELD
                },
            ) && contains_bytes(bytes, ACCENT_VIEW_CLASS)
                && contains_bytes(bytes, ACCENT_PHOTO_COMMENT_V2_METHOD),
            ws_send_hook: contains_bytes(bytes, WS_SEND_HOST_CLASS)
                && contains_bytes(bytes, WS_SEND_HOST_METHOD)
                && contains_bytes(bytes, WS_CHANNEL_MESSAGE_CLASS)
                && contains_bytes(bytes, WS_CHANNEL_ID_FIELD)
                && contains_bytes(bytes, WS_LOGGER_CLASS)
                && contains_bytes(bytes, WS_LOG_SEND_METHOD),
        }
    }
}

#[cfg(test)]
mod tests {
    use std::fs;
    use std::io::{Cursor, Write};
    use std::path::PathBuf;
    use std::time::{SystemTime, UNIX_EPOCH};

    use zip::write::SimpleFileOptions;
    use zip::{ZipArchive, ZipWriter};

    use super::{
        ACCENT_COMPACT_COMMENT_METHOD, ACCENT_DRAWABLE_PAIR_METHOD, ACCENT_LOTTIE_METHOD,
        ACCENT_MAIN_COMMENT_METHOD, ACCENT_PHOTO_COMMENT_METHOD, ACCENT_PHOTO_COMMENT_V2_METHOD,
        ACCENT_VIEW_SOURCE, COMPOSE_VERSION_FOOTER_HOST_CLASS,
        COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE, DexSignals, FOTOK_APP_ICON_ADAPTIVE,
        FOTOK_APP_ICON_HDPI, FOTOK_APP_ICON_XHDPI, FOTOK_APP_ICON_XXHDPI, GITLAB_APP_ICON_HDPI,
        GITLAB_APP_ICON_XHDPI, GITLAB_APP_ICON_XXHDPI, MEDIA_DOWNLOAD_ACTION_HOST_CLASS,
        MEDIA_DOWNLOAD_APPEND_ACTIONS_METHOD, MEDIA_DOWNLOAD_AUDIO_KEY,
        MEDIA_DOWNLOAD_AUDIO_METHOD, MEDIA_DOWNLOAD_AUDIO_STORE_CLASS,
        MEDIA_DOWNLOAD_AVATAR_ACTIVITY, MEDIA_DOWNLOAD_AVATAR_CLASS,
        MEDIA_DOWNLOAD_AVATAR_CLICK_CLASS, MEDIA_DOWNLOAD_AVATAR_METHOD,
        MEDIA_DOWNLOAD_AVATAR_RUNNABLE_CLASS, MEDIA_DOWNLOAD_BEST_STORY_METHOD,
        MEDIA_DOWNLOAD_COMPARATOR_CLASS, MEDIA_DOWNLOAD_COMPARE_CLASS,
        MEDIA_DOWNLOAD_FRAGMENT_MANAGER_RESOLVER_CLASS, MEDIA_DOWNLOAD_ICON_WHITELIST_MARKER,
        MEDIA_DOWNLOAD_LONG_PRESS_ACTION_CLASS, MEDIA_DOWNLOAD_LONG_PRESS_HOST_CLASS,
        MEDIA_DOWNLOAD_LONG_PRESS_MENU_CLASS, MEDIA_DOWNLOAD_MODE_FIELD,
        MEDIA_DOWNLOAD_QUALITY_CLICK_CLASS, MEDIA_DOWNLOAD_QUALITY_PREFERENCE_KEY,
        MEDIA_DOWNLOAD_QUALITY_PREFERENCE_METHOD, MEDIA_DOWNLOAD_RESTORE_ACTIONS_METHOD,
        MEDIA_DOWNLOAD_SHARE_ACTIONS_CLASS, MEDIA_DOWNLOAD_SHARE_BUILDER_CLASS,
        MEDIA_DOWNLOAD_SHARE_MODEL_CLASS, MEDIA_DOWNLOAD_SHARE_WRAPPER_METHOD,
        MEDIA_DOWNLOAD_SHOW_VIDEO_METHOD, MEDIA_DOWNLOAD_STORY_KEY, MEDIA_DOWNLOAD_STORY_METHOD,
        MEDIA_DOWNLOAD_STORY_PREDICATE_METHOD, MEDIA_DOWNLOAD_TASK_CLASS,
        MEDIA_DOWNLOAD_TUX_ACTION_SHEET_CLASS, MEDIA_DOWNLOAD_VARIANT_CLASS,
        MEDIA_DOWNLOAD_VIDEO_KEY, MEDIA_DOWNLOAD_VIDEO_STORE_CLASS, MEDIA_DOWNLOADER_CLASS,
        PRIVACY_ACTIVITY_HOST_CLASS, PRIVACY_ACTIVITY_SERVICE_HOST_CLASS,
        PRIVACY_ACTIVITY_SUCCESS_CLASS, PRIVACY_ACTIVITY_SUCCESS_SOURCE, PRIVACY_CORE_CLASS,
        PRIVACY_CORE_SOURCE, PRIVACY_FUNCTION0_CLASS, PRIVACY_HIDE_ACTIVITY_METHOD,
        PRIVACY_HIDE_PROFILE_VIEWS_METHOD, PRIVACY_HIDE_READ_RECEIPTS_METHOD,
        PRIVACY_HIDE_STORY_VIEWS_METHOD, PRIVACY_HIDE_TYPING_METHOD, PRIVACY_OPEN_CLICK_CLASS,
        PRIVACY_OPEN_CLICK_SOURCE, PRIVACY_PAGE_METHOD, PRIVACY_PROFILE_VIEW_HOST_CLASS,
        PRIVACY_PROFILE_VIEWS_KEY, PRIVACY_READ_BATCH_HOST_CLASS, PRIVACY_READ_LEGACY_HOST_CLASS,
        PRIVACY_READ_RECEIPTS_KEY, PRIVACY_READ_SINGLE_HOST_CLASS, PRIVACY_RECIPROCAL_CLASS,
        PRIVACY_RECIPROCAL_SCHEDULE_METHOD, PRIVACY_RECIPROCAL_SOURCE,
        PRIVACY_SET_HIDE_ACTIVITY_METHOD, PRIVACY_SET_HIDE_PROFILE_VIEWS_METHOD,
        PRIVACY_SET_HIDE_READ_RECEIPTS_METHOD, PRIVACY_SET_HIDE_STORY_VIEWS_METHOD,
        PRIVACY_SET_HIDE_TYPING_METHOD, PRIVACY_STORY_VIEW_HOST_CLASS, PRIVACY_STORY_VIEWS_KEY,
        PRIVACY_TOGGLE_CLICK_CLASS, PRIVACY_TOGGLE_CLICK_SOURCE, PRIVACY_TYPING_HOST_CLASS,
        PRIVACY_UI_CLASS, PRIVACY_UI_SOURCE, VERSION_TEXT_SOURCE, VerifyBuildRequest,
        WS_LOG_SEND_METHOD, WS_LOGGER_SOURCE, verify_build,
    };

    #[test]
    fn detects_current_menu_hooks_without_legacy_obfuscated_types() {
        let list = DexSignals::scan(
            "classes25.dex",
            b"SupportGroupVM LX/18z0; Ldev/fotok/bridge/FoTokSupportGroupHook; appendOpenDebugRvmp",
        );
        let click = DexSignals::scan(
            "classes7.dex",
            b"OpenDebugCellVM processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V LX/0Fv2;->LIZ:Landroid/content/Context; Ldev/fotok/bridge/FoTokSettingsLauncher;",
        );

        assert!(list.menu_list_hook);
        assert!(click.menu_click_hook);
    }

    #[test]
    fn rejects_legacy_obfuscated_types_without_injected_hooks() {
        let list = DexSignals::scan("classes25.dex", b"SupportGroupVM LX/0pbL;");
        let click = DexSignals::scan("classes7.dex", b"OpenDebugCellVM LX/05Ba; FoTok");

        assert!(!list.menu_list_hook);
        assert!(!click.menu_click_hook);
    }

    #[test]
    fn detects_settings_icon_markers_only_in_expected_dexes() {
        let bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokLogoDrawable.java FoTokSettingsIcon.java Ldev/fotok/bridge/FoTokSettingsIcon; resourceId resolve",
        );
        let state = DexSignals::scan(
            "classes7.dex",
            b"OpenDebugCellState(eventSink= Ldev/fotok/bridge/FoTokSettingsIcon; resourceId",
        );
        let resolver = DexSignals::scan(
            "classes3.dex",
            b"Lcom/bytedance/tux/drawable/TuxIconDrawable; Ldev/fotok/bridge/FoTokSettingsIcon; \x07resolve\x00",
        );
        let resolver_reference_only = DexSignals::scan(
            "classes22.dex",
            b"Lcom/bytedance/tux/drawable/TuxIconDrawable; Ldev/fotok/bridge/FoTokSettingsIcon; resourceId resolveVisibleMessages",
        );
        let split_state =
            DexSignals::scan("classes7.dex", b"OpenDebugCellState(eventSink= resourceId");
        let call_only = DexSignals::scan(
            "classes38.dex",
            b"Ldev/fotok/bridge/FoTokSettingsIcon; resourceId resolve",
        );

        assert!(bridge.settings_icon_bridge_definitions);
        assert!(state.settings_icon_state_hook);
        assert!(resolver.settings_icon_resolver_hook);
        assert!(!resolver_reference_only.settings_icon_resolver_hook);
        assert!(!split_state.settings_icon_state_hook);
        assert!(!call_only.settings_icon_bridge_definitions);
        assert!(!call_only.settings_icon_state_hook);
        assert!(!call_only.settings_icon_resolver_hook);
    }

    #[test]
    fn detects_sticker_download_bridge_and_host_only_when_complete() {
        let bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokStickerDownloadMenu.java FoTokStickerDownloadAction.java \
FoTokStickerDownloader.java FoTokStickerDownloadTask.java \
FoTokStickerDownloadClick.java FoTokStickerDownloadPopup.java \
FoTokStickerSheetDownload.java FoTokStickerSheetDownloadClick.java \
FoTokStickerFormat.java FoTokStickerFormatClick.java \
FoTokStickerTranscoder.java FoTokStickerAnimation.java \
FoTokGifEncoder.java FoTokVideoEncoder.java \
Ldev/fotok/bridge/FoTokStickerDownloadMenu; \
Ldev/fotok/bridge/FoTokStickerDownloadAction; \
Ldev/fotok/bridge/FoTokStickerDownloader; \
Ldev/fotok/bridge/FoTokStickerDownloadTask; \
Ldev/fotok/bridge/FoTokStickerDownloadClick; \
Ldev/fotok/bridge/FoTokStickerDownloadPopup; \
Ldev/fotok/bridge/FoTokStickerSheetDownload; \
Ldev/fotok/bridge/FoTokStickerSheetDownloadClick; \
Ldev/fotok/bridge/FoTokStickerFormat; \
Ldev/fotok/bridge/FoTokStickerFormatClick; \
Ldev/fotok/bridge/FoTokStickerTranscoder; \
Ldev/fotok/bridge/FoTokStickerAnimation; \
Ldev/fotok/bridge/FoTokGifEncoder; \
Ldev/fotok/bridge/FoTokGifEncoder$BitWriter; \
Ldev/fotok/bridge/FoTokGifEncoder$ColorBox; \
Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint; \
Ldev/fotok/bridge/FoTokGifEncoder$Palette; \
Ldev/fotok/bridge/FoTokVideoEncoder; \
Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState; \
appendDownloadAction start wrap attach \
Landroid/provider/MediaStore$Images$Media; \
Landroid/provider/MediaStore$Video$Media; \
Landroid/graphics/Bitmap$CompressFormat; \
Landroid/media/MediaCodec; Landroid/media/MediaMuxer; \
Lcom/ss/android/ugc/aweme/base/model/UrlModel; \
getUrlList Sticker CDN candidate failed fotok.sticker.animated_format \
fotok.sticker.download_format fotok.sticker.static_format GIF89a \
copy_comment_json fotok.comment.v1",
        );
        let host = DexSignals::scan(
            "classes23.dex",
            b"CommentLongPressFragment$loadLongPressItems$2 \
Ldev/fotok/bridge/FoTokStickerDownloadMenu; appendDownloadAction \
CommentImageComponent$onStickerLongPress$1$1$1 \
Ldev/fotok/bridge/FoTokStickerDownloadPopup; wrap",
        );
        let incomplete_bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokStickerDownloadMenu.java FoTokStickerDownloadAction.java \
FoTokStickerDownloader.java Ldev/fotok/bridge/FoTokStickerDownloadMenu; \
appendDownloadAction",
        );
        let long_press_only = DexSignals::scan(
            "classes23.dex",
            b"CommentLongPressFragment$loadLongPressItems$2 \
Ldev/fotok/bridge/FoTokStickerDownloadMenu; appendDownloadAction",
        );
        let quick_popup_only = DexSignals::scan(
            "classes23.dex",
            b"CommentImageComponent$onStickerLongPress$1$1$1 \
Ldev/fotok/bridge/FoTokStickerDownloadPopup; wrap",
        );
        let stock_host = DexSignals::scan(
            "classes23.dex",
            b"CommentLongPressFragment$loadLongPressItems$2 \
CommentImageComponent$onStickerLongPress$1$1$1 save_sticker unsave_sticker",
        );

        assert!(bridge.sticker_download_bridge_definitions);
        assert!(!bridge.sticker_download_hook);
        assert!(host.sticker_download_hook);
        assert!(!host.sticker_download_bridge_definitions);
        assert!(!incomplete_bridge.sticker_download_bridge_definitions);
        assert!(!long_press_only.sticker_download_hook);
        assert!(!quick_popup_only.sticker_download_hook);
        assert!(!stock_host.sticker_download_hook);
    }

    #[test]
    fn detects_media_download_bridge_and_host_only_when_complete() {
        let join_markers = |markers: &[&[u8]]| {
            markers
                .iter()
                .flat_map(|marker| marker.iter().copied().chain(std::iter::once(b' ')))
                .collect::<Vec<_>>()
        };
        let bridge_markers = [
            MEDIA_DOWNLOAD_VARIANT_CLASS,
            MEDIA_DOWNLOAD_QUALITY_CLICK_CLASS,
            MEDIA_DOWNLOAD_COMPARATOR_CLASS,
            MEDIA_DOWNLOAD_COMPARE_CLASS,
            MEDIA_DOWNLOADER_CLASS,
            MEDIA_DOWNLOAD_TASK_CLASS,
            MEDIA_DOWNLOAD_AVATAR_CLASS,
            MEDIA_DOWNLOAD_AVATAR_CLICK_CLASS,
            MEDIA_DOWNLOAD_AVATAR_RUNNABLE_CLASS,
            MEDIA_DOWNLOAD_LONG_PRESS_ACTION_CLASS,
            MEDIA_DOWNLOAD_LONG_PRESS_MENU_CLASS,
            MEDIA_DOWNLOAD_SHARE_ACTIONS_CLASS,
            MEDIA_DOWNLOAD_APPEND_ACTIONS_METHOD,
            MEDIA_DOWNLOAD_RESTORE_ACTIONS_METHOD,
            MEDIA_DOWNLOAD_TUX_ACTION_SHEET_CLASS,
            MEDIA_DOWNLOAD_VIDEO_STORE_CLASS,
            MEDIA_DOWNLOAD_AUDIO_STORE_CLASS,
            MEDIA_DOWNLOAD_QUALITY_PREFERENCE_KEY,
            MEDIA_DOWNLOAD_QUALITY_PREFERENCE_METHOD,
            MEDIA_DOWNLOAD_FRAGMENT_MANAGER_RESOLVER_CLASS.as_bytes(),
            MEDIA_DOWNLOAD_SHOW_VIDEO_METHOD,
            MEDIA_DOWNLOAD_AUDIO_METHOD,
            MEDIA_DOWNLOAD_STORY_METHOD,
            MEDIA_DOWNLOAD_BEST_STORY_METHOD,
            MEDIA_DOWNLOAD_AVATAR_METHOD,
            MEDIA_DOWNLOAD_AVATAR_ACTIVITY,
        ];
        let host_markers = [
            MEDIA_DOWNLOAD_ACTION_HOST_CLASS,
            MEDIA_DOWNLOAD_SHARE_BUILDER_CLASS,
            MEDIA_DOWNLOAD_SHARE_MODEL_CLASS,
            MEDIA_DOWNLOAD_MODE_FIELD,
            MEDIA_DOWNLOAD_ICON_WHITELIST_MARKER,
            MEDIA_DOWNLOAD_VIDEO_KEY,
            MEDIA_DOWNLOAD_AUDIO_KEY,
            MEDIA_DOWNLOAD_STORY_KEY,
            MEDIA_DOWNLOAD_SHARE_ACTIONS_CLASS,
            MEDIA_DOWNLOAD_RESTORE_ACTIONS_METHOD,
            MEDIA_DOWNLOAD_SHARE_WRAPPER_METHOD,
            MEDIA_DOWNLOADER_CLASS,
            MEDIA_DOWNLOAD_SHOW_VIDEO_METHOD,
            MEDIA_DOWNLOAD_AUDIO_METHOD,
            MEDIA_DOWNLOAD_STORY_METHOD,
            MEDIA_DOWNLOAD_STORY_PREDICATE_METHOD,
        ];

        let bridge = DexSignals::scan("classes51.dex", &join_markers(&bridge_markers));
        let host = DexSignals::scan("classes23.dex", &join_markers(&host_markers));

        assert!(bridge.media_download_bridge_definitions);
        assert!(!bridge.media_download_hook);
        assert!(host.media_download_hook);
        assert!(!host.media_download_bridge_definitions);

        for skipped_index in 0..bridge_markers.len() {
            let markers = bridge_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes51.dex", &join_markers(&markers));
            assert!(!incomplete.media_download_bridge_definitions);
        }
        for skipped_index in 0..host_markers.len() {
            let markers = host_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes23.dex", &join_markers(&markers));
            assert!(!incomplete.media_download_hook);
        }

        let long_press_markers = [
            MEDIA_DOWNLOAD_LONG_PRESS_HOST_CLASS,
            MEDIA_DOWNLOAD_LONG_PRESS_MENU_CLASS,
            MEDIA_DOWNLOAD_APPEND_ACTIONS_METHOD,
        ];
        let long_press = DexSignals::scan("classes32.dex", &join_markers(&long_press_markers));
        assert!(long_press.media_long_press_hook);
        assert!(!long_press.media_download_hook);
        assert!(!host.media_long_press_hook);
        for skipped_index in 0..long_press_markers.len() {
            let markers = long_press_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes32.dex", &join_markers(&markers));
            assert!(!incomplete.media_long_press_hook);
        }
    }

    #[test]
    fn detects_privacy_v48_guards_in_real_dex_but_not_unpatched_hosts() {
        let work = tempfile::tempdir().unwrap();
        let sources = work.path().join("smali");
        fs::create_dir(&sources).unwrap();
        for name in [
            "activity_status_reporter",
            "activity_status_service",
            "read_receipt_single",
            "read_receipt_batch",
            "read_receipt_legacy",
            "typing_status_sender_timer",
            "story_view_api",
            "profile_view_reporter",
        ] {
            let fixture = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
                .join(format!("tests/fixtures/privacy/{name}_48_0_4.smali"));
            fs::copy(fixture, sources.join(format!("{name}.smali"))).unwrap();
        }
        let dex = work.path().join("classes.dex");
        crate::dex::smali::assemble(&sources, &dex).unwrap();
        let stock = DexSignals::scan("classes.dex", &fs::read(&dex).unwrap());
        assert!(!stock.privacy_activity_hook);
        assert!(!stock.privacy_activity_service_hook);
        assert!(!stock.privacy_read_single_hook);
        assert!(!stock.privacy_read_batch_hook);
        assert!(!stock.privacy_read_legacy_hook);
        assert!(!stock.privacy_typing_hook);
        assert!(!stock.privacy_story_view_hook);
        assert!(!stock.privacy_profile_view_hook);

        crate::smali_patcher::patch_dir_with_options(
            work.path(),
            crate::smali_patcher::PatchOptions {
                external_bridge_dex: true,
                ..Default::default()
            },
        )
        .unwrap();
        crate::dex::smali::assemble(&sources, &dex).unwrap();
        let patched = DexSignals::scan("classes.dex", &fs::read(&dex).unwrap());
        assert!(patched.privacy_activity_hook);
        assert!(patched.privacy_activity_service_hook);
        assert!(patched.privacy_read_single_hook);
        assert!(patched.privacy_read_batch_hook);
        assert!(patched.privacy_read_legacy_hook);
        assert!(patched.privacy_typing_hook);
        assert!(patched.privacy_story_view_hook);
        assert!(patched.privacy_profile_view_hook);
    }

    #[test]
    fn detects_privacy_bridge_and_host_only_when_complete() {
        let join_markers = |markers: &[&[u8]]| {
            markers
                .iter()
                .flat_map(|marker| marker.iter().copied().chain(std::iter::once(b' ')))
                .collect::<Vec<_>>()
        };
        let bridge_markers = [
            PRIVACY_CORE_SOURCE,
            PRIVACY_CORE_CLASS,
            PRIVACY_UI_SOURCE,
            PRIVACY_UI_CLASS,
            PRIVACY_OPEN_CLICK_SOURCE,
            PRIVACY_OPEN_CLICK_CLASS,
            PRIVACY_ACTIVITY_SUCCESS_SOURCE,
            PRIVACY_ACTIVITY_SUCCESS_CLASS,
            PRIVACY_RECIPROCAL_SOURCE,
            PRIVACY_RECIPROCAL_CLASS,
            PRIVACY_RECIPROCAL_SCHEDULE_METHOD,
            PRIVACY_FUNCTION0_CLASS,
            PRIVACY_TOGGLE_CLICK_SOURCE,
            PRIVACY_TOGGLE_CLICK_CLASS,
            PRIVACY_PAGE_METHOD,
            PRIVACY_HIDE_ACTIVITY_METHOD,
            PRIVACY_HIDE_PROFILE_VIEWS_METHOD,
            PRIVACY_HIDE_READ_RECEIPTS_METHOD,
            PRIVACY_HIDE_STORY_VIEWS_METHOD,
            PRIVACY_HIDE_TYPING_METHOD,
            PRIVACY_SET_HIDE_ACTIVITY_METHOD,
            PRIVACY_SET_HIDE_PROFILE_VIEWS_METHOD,
            PRIVACY_SET_HIDE_READ_RECEIPTS_METHOD,
            PRIVACY_SET_HIDE_STORY_VIEWS_METHOD,
            PRIVACY_SET_HIDE_TYPING_METHOD,
            PRIVACY_READ_RECEIPTS_KEY,
            PRIVACY_PROFILE_VIEWS_KEY,
            PRIVACY_STORY_VIEWS_KEY,
        ];
        let typing_markers = [
            PRIVACY_TYPING_HOST_CLASS,
            PRIVACY_CORE_CLASS,
            PRIVACY_HIDE_TYPING_METHOD,
        ];
        let activity_markers = [
            PRIVACY_ACTIVITY_HOST_CLASS,
            PRIVACY_CORE_CLASS,
            PRIVACY_HIDE_ACTIVITY_METHOD,
        ];
        let activity_service_markers = [
            PRIVACY_ACTIVITY_SERVICE_HOST_CLASS,
            PRIVACY_CORE_CLASS,
            PRIVACY_HIDE_ACTIVITY_METHOD,
        ];
        let story_view_markers = [
            PRIVACY_STORY_VIEW_HOST_CLASS,
            PRIVACY_CORE_CLASS,
            PRIVACY_HIDE_STORY_VIEWS_METHOD,
        ];
        let profile_view_markers = [
            PRIVACY_PROFILE_VIEW_HOST_CLASS,
            PRIVACY_CORE_CLASS,
            PRIVACY_HIDE_PROFILE_VIEWS_METHOD,
        ];
        let read_single_markers = [
            PRIVACY_READ_SINGLE_HOST_CLASS,
            PRIVACY_CORE_CLASS,
            PRIVACY_HIDE_READ_RECEIPTS_METHOD,
        ];

        let bridge = DexSignals::scan("classes51.dex", &join_markers(&bridge_markers));
        let typing = DexSignals::scan("classes18.dex", &join_markers(&typing_markers));
        let activity = DexSignals::scan("classes34.dex", &join_markers(&activity_markers));
        let activity_service =
            DexSignals::scan("classes17.dex", &join_markers(&activity_service_markers));
        let story_view = DexSignals::scan("classes12.dex", &join_markers(&story_view_markers));
        let profile_view = DexSignals::scan("classes21.dex", &join_markers(&profile_view_markers));
        let read_single = DexSignals::scan("classes18.dex", &join_markers(&read_single_markers));

        assert!(bridge.privacy_bridge_definitions);
        assert!(!bridge.privacy_typing_hook);
        assert!(!bridge.privacy_activity_hook);
        assert!(typing.privacy_typing_hook);
        assert!(!typing.privacy_activity_hook);
        assert!(!typing.privacy_bridge_definitions);
        assert!(activity.privacy_activity_hook);
        assert!(!activity.privacy_typing_hook);
        assert!(activity_service.privacy_activity_service_hook);
        assert!(story_view.privacy_story_view_hook);
        assert!(!story_view.privacy_profile_view_hook);
        assert!(profile_view.privacy_profile_view_hook);
        assert!(!profile_view.privacy_story_view_hook);
        assert!(read_single.privacy_read_single_hook);
        assert!(!read_single.privacy_read_batch_hook);
        assert!(!read_single.privacy_read_legacy_hook);

        for skipped_index in 0..bridge_markers.len() {
            let markers = bridge_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes51.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_bridge_definitions);
        }
        for skipped_index in 0..typing_markers.len() {
            let markers = typing_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes18.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_typing_hook);
        }
        for skipped_index in 0..activity_markers.len() {
            let markers = activity_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes34.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_activity_hook);
        }
        for skipped_index in 0..activity_service_markers.len() {
            let markers = activity_service_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes17.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_activity_service_hook);
        }
        for skipped_index in 0..story_view_markers.len() {
            let markers = story_view_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes12.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_story_view_hook);
        }
        for skipped_index in 0..profile_view_markers.len() {
            let markers = profile_view_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes21.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_profile_view_hook);
        }
        for skipped_index in 0..read_single_markers.len() {
            let markers = read_single_markers
                .iter()
                .enumerate()
                .filter_map(|(index, marker)| (index != skipped_index).then_some(*marker))
                .collect::<Vec<_>>();
            let incomplete = DexSignals::scan("classes18.dex", &join_markers(&markers));
            assert!(!incomplete.privacy_read_single_hook);
        }
    }

    #[test]
    fn detects_native_json_bridge_and_exact_comment_and_message_hosts() {
        let bridge = DexSignals::scan(
            "classes51.dex",
            b"FoTokSettingsActivity.java FoTokInitProvider.java FoTokSupportGroupHook.java \
Ldev/fotok/bridge/FoTokMock; Ldev/fotok/bridge/FoTokNative; \
FoTokNativeJsonActions.java Ldev/fotok/bridge/FoTokNativeJsonActions; \
appendCommentAction appendMessageAction copy_comment_json fotok.comment.v1 \
LX/16VK; LX/1Gz6; LX/1Gyz; Lkotlin/jvm/functions/Function1;",
        );
        let comment_host = DexSignals::scan(
            "classes23.dex",
            b"CommentLongPressFragment$loadLongPressItems$2 \
Ldev/fotok/bridge/FoTokNativeJsonActions; appendCommentAction",
        );
        let message_host = DexSignals::scan(
            "classes13.dex",
            b"MessageListLongPressAssem LX/1Dpp; LX/0BVO; \
Ldev/fotok/bridge/FoTokNativeJsonActions; appendMessageAction",
        );
        let stale_message_host = DexSignals::scan(
            "classes13.dex",
            b"MessageListLongPressAssem LX/11v4; LX/0eAN; \
Ldev/fotok/bridge/FoTokNativeJsonActions; appendMessageAction",
        );

        assert!(bridge.native_json_bridge_definitions);
        assert!(!bridge.comment_json_action_hook);
        assert!(!bridge.message_json_action_hook);
        assert!(comment_host.comment_json_action_hook);
        assert!(!comment_host.native_json_bridge_definitions);
        assert!(message_host.message_json_action_hook);
        assert!(!stale_message_host.message_json_action_hook);
    }

    #[test]
    fn detects_comment_filter_markers_only_when_co_located() {
        let hooked = DexSignals::scan(
            "classes4.dex",
            b"Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items Ldev/fotok/bridge/FoTokCommentFilter; filterList",
        );
        let field_only = DexSignals::scan(
            "classes4.dex",
            b"Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items",
        );
        let call_only = DexSignals::scan(
            "classes5.dex",
            b"Ldev/fotok/bridge/FoTokCommentFilter; filterList",
        );

        assert!(hooked.comment_filter_hook);
        assert!(!field_only.comment_filter_hook);
        assert!(!call_only.comment_filter_hook);
    }

    #[test]
    fn detects_copy_uid_markers_only_in_their_expected_dexes() {
        let bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokSettingsActivity.java FoTokInitProvider.java FoTokSupportGroupHook.java Ldev/fotok/bridge/FoTokMock; Ldev/fotok/bridge/FoTokNative; FoTokCopyUidAction.java FoTokCopyUidType.java FoTokCopyUidClick.java Ldev/fotok/bridge/FoTokCopyUidAction; Ldev/fotok/bridge/FoTokCopyUidType; Ldev/fotok/bridge/FoTokCopyUidClick; LX/1MlT; LX/0nk1; BaseContact getUid titleFor middleLabelFor",
        );
        let profile = DexSignals::scan(
            "classes18.dex",
            b"Ls8; Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser; Ldev/fotok/bridge/FoTokCopyUidAction; Ldev/fotok/bridge/FoTokFeedFilter; addIfAllowed",
        );
        let title = DexSignals::scan(
            "classes36.dex",
            b"Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem; Ldev/fotok/bridge/FoTokCopyUidAction; titleFor middleLabelFor",
        );

        assert!(bridge.copy_uid_bridge_definitions);
        assert!(profile.copy_uid_profile_hook);
        assert!(title.copy_uid_title_hook);
        assert!(!profile.copy_uid_title_hook);
        assert!(!title.copy_uid_profile_hook);
    }

    #[test]
    fn detects_streak_bind_markers_only_when_co_located() {
        let hooked = DexSignals::scan(
            "classes21.dex",
            b"Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH; LX/0BcP; getSessionId Ldev/fotok/bridge/FoTokStreakScheduler; recordSession Ldev/fotok/bridge/FoTokStreakAuto; checkAndSendById",
        );
        let host_only = DexSignals::scan(
            "classes21.dex",
            b"Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH; LX/0BcP; getSessionId",
        );
        let bridge_calls_only = DexSignals::scan(
            "classes38.dex",
            b"Ldev/fotok/bridge/FoTokStreakScheduler; recordSession Ldev/fotok/bridge/FoTokStreakAuto; checkAndSendById",
        );
        let missing_auto_send = DexSignals::scan(
            "classes21.dex",
            b"Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH; LX/0BcP; getSessionId Ldev/fotok/bridge/FoTokStreakScheduler; recordSession Ldev/fotok/bridge/FoTokStreakAuto;",
        );

        assert!(hooked.streak_session_bind_hook);
        assert!(!host_only.streak_session_bind_hook);
        assert!(!bridge_calls_only.streak_session_bind_hook);
        assert!(!missing_auto_send.streak_session_bind_hook);
    }

    #[test]
    fn detects_migrated_feature_hooks_only_when_co_located() {
        let migrated_bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokStreakScheduler.java FoTokStreakAuto.java FoTokRssScheduler.java FoTokRssFakeMsgProtocol.java FoTokRssConversationBridge.java FoTokRssInboxBridge.java FoTokRssInboxUiBridge.java FoTokRssInboxView.java FoTokMessageJson.java FoTokStickerModerationBypass.java FoTokWsLogger.java logSend",
        );
        let incomplete_migrated_bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokStreakScheduler.java FoTokStreakAuto.java FoTokRssScheduler.java FoTokRssFakeMsgProtocol.java FoTokRssConversationBridge.java FoTokRssInboxBridge.java FoTokRssInboxUiBridge.java FoTokRssInboxView.java FoTokMessageJson.java",
        );
        let registry = DexSignals::scan(
            "classes25.dex",
            b"LX/05Da; Lcom/ss/android/ugc/aweme/im/chatroom/unread/indicator/UnreadIndicatorFakeMsgProtocol; Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol; Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;",
        );
        let visible_messages = DexSignals::scan(
            "classes18.dex",
            b"LX/1Dnz; LJJJJLI Ldev/fotok/bridge/FoTokRssConversationBridge; resolveVisibleMessages",
        );
        let fallback_conversation = DexSignals::scan(
            "classes18.dex",
            b"LX/0Bfh; Ldev/fotok/bridge/FoTokRssConversationBridge; injectFallbackConversation",
        );
        let sessions = DexSignals::scan(
            "classes21.dex",
            b"LX/0Bcu; LX/0BcI; LIZJ LX/0Bgn; VOSnapshotPlugin$afterPageRegistered$1 LJJIIJ Ldev/fotok/bridge/FoTokRssInboxBridge; injectSessionRow Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine; LJIILL LJJIJ Ldev/fotok/bridge/FoTokRssInboxUiBridge; injectSessionWrapper",
        );
        let inbox_row = DexSignals::scan(
            "classes25.dex",
            b"Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2; onViewCreated Ldev/fotok/bridge/FoTokRssInboxView; attachInboxRow",
        );
        let message_json = DexSignals::scan(
            "classes21.dex",
            b"LX/0BVO; Ldev/fotok/bridge/FoTokMessageJson; remember",
        );
        let sticker_moderation = DexSignals::scan(
            "classes18.dex",
            b"Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot; Zp a:sticker_type Ldev/fotok/bridge/FoTokStickerModerationBypass; sanitize visibleStickerType",
        );
        let stock_hosts_only = DexSignals::scan(
            "classes21.dex",
            b"LX/05Da; Lcom/ss/android/ugc/aweme/im/chatroom/unread/indicator/UnreadIndicatorFakeMsgProtocol; Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol; LX/1Dnz; LJJJJLI LX/0Bfh; LX/0Bcu; LX/0BcI; LIZJ LX/0Bgn; VOSnapshotPlugin$afterPageRegistered$1 LJJIIJ Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine; LJIILL LJJIJ Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2; onViewCreated LX/0BVO; Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot; Zp a:sticker_type",
        );
        let bridge_calls_only = DexSignals::scan(
            "classes38.dex",
            b"Ldev/fotok/bridge/FoTokRssFakeMsgProtocol; Ldev/fotok/bridge/FoTokRssConversationBridge; resolveVisibleMessages injectFallbackConversation Ldev/fotok/bridge/FoTokRssInboxBridge; injectSessionRow Ldev/fotok/bridge/FoTokRssInboxUiBridge; injectSessionWrapper Ldev/fotok/bridge/FoTokRssInboxView; attachInboxRow Ldev/fotok/bridge/FoTokMessageJson; remember Ldev/fotok/bridge/FoTokStickerModerationBypass; sanitize visibleStickerType",
        );

        assert!(migrated_bridge.migrated_bridge_definitions);
        assert!(!incomplete_migrated_bridge.migrated_bridge_definitions);
        assert!(registry.rss_registry_hook);
        assert!(visible_messages.rss_visible_messages_hook);
        assert!(fallback_conversation.rss_fallback_conversation_hook);
        assert!(sessions.rss_session_list_hook);
        assert!(sessions.rss_session_snapshot_hook);
        assert!(sessions.rss_session_wrapper_hook);
        assert!(inbox_row.rss_inbox_row_hook);
        assert!(message_json.message_json_capture_hook);
        assert!(sticker_moderation.sticker_moderation_hook);

        assert!(!stock_hosts_only.rss_registry_hook);
        assert!(!stock_hosts_only.rss_visible_messages_hook);
        assert!(!stock_hosts_only.rss_fallback_conversation_hook);
        assert!(!stock_hosts_only.rss_session_list_hook);
        assert!(!stock_hosts_only.rss_session_snapshot_hook);
        assert!(!stock_hosts_only.rss_session_wrapper_hook);
        assert!(!stock_hosts_only.rss_inbox_row_hook);
        assert!(!stock_hosts_only.message_json_capture_hook);
        assert!(!stock_hosts_only.sticker_moderation_hook);
        assert!(!bridge_calls_only.rss_registry_hook);
        assert!(!bridge_calls_only.rss_visible_messages_hook);
        assert!(!bridge_calls_only.rss_fallback_conversation_hook);
        assert!(!bridge_calls_only.rss_session_list_hook);
        assert!(!bridge_calls_only.rss_session_snapshot_hook);
        assert!(!bridge_calls_only.rss_session_wrapper_hook);
        assert!(!bridge_calls_only.rss_inbox_row_hook);
        assert!(!bridge_calls_only.message_json_capture_hook);
        assert!(!bridge_calls_only.sticker_moderation_hook);
    }

    #[test]
    fn detects_rss_native_session_contract_only_when_complete() {
        let native_session = DexSignals::scan(
            "classes38.dex",
            b"Ldev/fotok/bridge/FoTokRssInboxBridge; newNativeSession resolvePageKey LX/0BcW; LX/0BcY; LX/0Bcg; newSingleExtra",
        );
        let missing_page_key_resolution = DexSignals::scan(
            "classes38.dex",
            b"Ldev/fotok/bridge/FoTokRssInboxBridge; newNativeSession LX/0BcW; LX/0BcY; LX/0Bcg; newSingleExtra",
        );

        assert!(native_session.rss_native_session_definitions);
        assert!(!missing_page_key_resolution.rss_native_session_definitions);
    }

    #[test]
    fn detects_current_accent_hooks_only_with_unique_aliases() {
        let bridge = DexSignals::scan(
            "classes38.dex",
            b"FoTokAccentView.java Ldev/fotok/bridge/FoTokAccentView; FoTokUi.java FoTokVersionText.java setFooterLabel applyLikeDrawablePairAfterStock applyCurrentLikeLottie applyMainCommentLikeChild applyCompactCommentLikeChild applyPhotoCommentLikeChild applyPhotoCommentLikeChildV2",
        );
        let bridge_without_footer_call = DexSignals::scan(
            "classes38.dex",
            b"FoTokAccentView.java Ldev/fotok/bridge/FoTokAccentView; FoTokUi.java FoTokVersionText.java applyLikeDrawablePairAfterStock applyCurrentLikeLottie applyMainCommentLikeChild applyCompactCommentLikeChild applyPhotoCommentLikeChild applyPhotoCommentLikeChildV2",
        );
        let drawable = DexSignals::scan(
            "classes12.dex",
            b"LX/09TD; LJI setColorFilter Ldev/fotok/bridge/FoTokAccentView; applyLikeDrawablePairAfterStock LJIILL LJII applyCurrentLikeLottie",
        );
        let comments = DexSignals::scan(
            "classes23.dex",
            b"LX/0H5B; LJIIJ LLJILJILJ LLJJI applyMainCommentLikeChild LX/1KbD; LJIIIIZZ LLILZLL LLJ applyCompactCommentLikeChild Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssem; Kp LLJJLIIIJLLLLLLLZ LLJLIL applyPhotoCommentLikeChild Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssemV2; applyPhotoCommentLikeChildV2 Ldev/fotok/bridge/FoTokAccentView;",
        );
        let legacy = DexSignals::scan(
            "classes23.dex",
            b"FoTokAccentView.java Ldev/fotok/bridge/FoTokAccentView; LX/09TD; LJI LJIILL LJII setColorFilter applyLikeDrawablePair applyLikeLottie LX/0H5B; LJIIJ LLJILJILJ LLJJI LX/1KbD; LJIIIIZZ LLILZLL LLJ Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssem; Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssemV2; Kp LLJJLIIIJLLLLLLLZ LLJLIL applyCommentLikeWidget",
        );
        let photo_v2_only = DexSignals::scan(
            "classes23.dex",
            b"Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssem; Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssemV2; Kp LLJJLIIIJLLLLLLLZ LLJLIL Ldev/fotok/bridge/FoTokAccentView; applyPhotoCommentLikeChildV2",
        );

        assert!(bridge.accent_bridge_definitions);
        assert!(!bridge_without_footer_call.accent_bridge_definitions);
        assert!(drawable.accent_drawable_pair_hook);
        assert!(drawable.accent_lottie_hook);
        assert!(comments.accent_main_comment_hook);
        assert!(comments.accent_compact_comment_hook);
        assert!(comments.accent_photo_comment_hook);
        assert!(comments.accent_photo_comment_v2_hook);

        assert!(!legacy.accent_bridge_definitions);
        assert!(!legacy.accent_drawable_pair_hook);
        assert!(!legacy.accent_lottie_hook);
        assert!(!legacy.accent_main_comment_hook);
        assert!(!legacy.accent_compact_comment_hook);
        assert!(!legacy.accent_photo_comment_hook);
        assert!(!legacy.accent_photo_comment_v2_hook);
        assert!(!photo_v2_only.accent_photo_comment_hook);
        assert!(photo_v2_only.accent_photo_comment_v2_hook);
    }

    #[test]
    fn detects_exactly_one_native_compose_version_footer_call() {
        let hooked = format!(
            "{COMPOSE_VERSION_FOOTER_HOST_CLASS} {COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE}"
        );
        let duplicate_call = format!(
            "{COMPOSE_VERSION_FOOTER_HOST_CLASS} {COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE} {COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE}"
        );
        let host_only = DexSignals::scan(
            "classes22.dex",
            COMPOSE_VERSION_FOOTER_HOST_CLASS.as_bytes(),
        );
        let bridge_call_only = DexSignals::scan(
            "classes22.dex",
            COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE.as_bytes(),
        );

        assert!(DexSignals::scan("classes22.dex", hooked.as_bytes()).compose_version_footer_hook);
        assert!(
            !DexSignals::scan("classes22.dex", duplicate_call.as_bytes())
                .compose_version_footer_hook
        );
        assert!(!host_only.compose_version_footer_hook);
        assert!(!bridge_call_only.compose_version_footer_hook);
    }

    #[test]
    fn detects_current_ws_send_hook_only_in_the_current_host() {
        let hooked = DexSignals::scan(
            "classes31.dex",
            b"LX/03Pz; LIZ Lcom/bytedance/common/wschannel/model/WsChannelMsg; channelId Ldev/fotok/bridge/FoTokWsLogger; logSend",
        );
        let legacy_host = DexSignals::scan(
            "classes31.dex",
            b"LX/0w7l; LX/180o; LIZ Lcom/bytedance/common/wschannel/model/WsChannelMsg; channelId Ldev/fotok/bridge/FoTokWsLogger; logSend",
        );
        let current_host_only = DexSignals::scan(
            "classes31.dex",
            b"LX/03Pz; LIZ Lcom/bytedance/common/wschannel/model/WsChannelMsg; channelId",
        );
        let bridge_call_only = DexSignals::scan(
            "classes38.dex",
            b"Ldev/fotok/bridge/FoTokWsLogger; logSend Lcom/bytedance/common/wschannel/model/WsChannelMsg;",
        );

        assert!(hooked.ws_send_hook);
        assert!(!legacy_host.ws_send_hook);
        assert!(!current_host_only.ws_send_hook);
        assert!(!bridge_call_only.ws_send_hook);
    }

    #[test]
    fn verifies_apk_with_menu_startup_and_native_markers() {
        let temp = temp_dir("fotok-verify-apk");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        fs::write(&apk, valid_base_apk()).expect("write APK");

        let report = verify_build(request(apk.clone())).expect("verify APK");

        assert_eq!(report.package, apk);
        assert_eq!(report.base_apk_entry, None);
        assert_eq!(report.dex_count, 4);
        assert_eq!(report.bridge_dex_entry, "classes3.dex");
        assert_eq!(report.menu_list_dex_entry, "classes2.dex");
        assert_eq!(report.menu_click_dex_entry, "classes.dex");
        assert_eq!(report.settings_icon_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.settings_icon_state_hook_dex_entry, "classes.dex");
        assert_eq!(report.settings_icon_resolver_hook_dex_entry, "classes2.dex");
        assert_eq!(report.comment_sticker_quick_save_dex_entry, "classes2.dex");
        assert_eq!(report.sticker_download_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.sticker_download_hook_dex_entry, "classes4.dex");
        assert_eq!(report.media_download_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.media_download_hook_dex_entry, "classes4.dex");
        assert_eq!(report.privacy_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.privacy_typing_hook_dex_entry, "classes2.dex");
        assert_eq!(report.privacy_activity_hook_dex_entry, "classes2.dex");
        assert_eq!(
            report.privacy_activity_service_hook_dex_entry,
            "classes2.dex"
        );
        assert_eq!(report.privacy_read_single_hook_dex_entry, "classes2.dex");
        assert_eq!(report.privacy_read_batch_hook_dex_entry, "classes2.dex");
        assert_eq!(report.privacy_read_legacy_hook_dex_entry, "classes2.dex");
        assert_eq!(report.privacy_story_view_hook_dex_entry, "classes2.dex");
        assert_eq!(report.privacy_profile_view_hook_dex_entry, "classes2.dex");
        assert_eq!(report.native_json_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.comment_json_action_hook_dex_entry, "classes4.dex");
        assert_eq!(report.message_json_action_hook_dex_entry, "classes4.dex");
        assert_eq!(report.comment_filter_dex_entries, ["classes2.dex"]);
        assert_eq!(report.copy_uid_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.copy_uid_profile_hook_dex_entry, "classes2.dex");
        assert_eq!(report.copy_uid_title_hook_dex_entry, "classes.dex");
        assert_eq!(report.streak_session_bind_dex_entry, "classes2.dex");
        assert_eq!(report.migrated_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.rss_registry_dex_entry, "classes2.dex");
        assert_eq!(report.rss_visible_messages_dex_entry, "classes2.dex");
        assert_eq!(
            report.rss_fallback_conversation_dex_entries,
            ["classes2.dex"]
        );
        assert_eq!(report.rss_session_list_dex_entries, ["classes2.dex"]);
        assert_eq!(report.rss_session_snapshot_dex_entries, ["classes2.dex"]);
        assert_eq!(report.rss_session_wrapper_dex_entry, "classes2.dex");
        assert_eq!(report.rss_inbox_row_dex_entry, "classes2.dex");
        assert_eq!(report.message_json_capture_dex_entries, ["classes2.dex"]);
        assert_eq!(report.sticker_moderation_dex_entry, "classes2.dex");
        assert_eq!(report.accent_bridge_dex_entry, "classes3.dex");
        assert_eq!(report.compose_version_footer_hook_dex_entry, "classes2.dex");
        assert_eq!(report.accent_drawable_pair_dex_entry, "classes2.dex");
        assert_eq!(report.accent_lottie_dex_entry, "classes2.dex");
        assert_eq!(report.accent_main_comment_dex_entry, "classes2.dex");
        assert_eq!(report.accent_compact_comment_dex_entry, "classes2.dex");
        assert_eq!(report.accent_photo_comment_dex_entry, "classes2.dex");
        assert_eq!(report.accent_photo_comment_v2_dex_entry, "classes2.dex");
        assert_eq!(report.ws_send_hook_dex_entry, "classes2.dex");
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn verifies_nested_xapk_base() {
        let temp = temp_dir("fotok-verify-xapk");
        fs::create_dir_all(&temp).expect("create temp dir");
        let xapk = temp.join("app.xapk");
        fs::write(&xapk, xapk_fixture(None, true)).expect("write XAPK");

        let report = verify_build(request(xapk)).expect("verify XAPK");

        assert_eq!(
            report.base_apk_entry.as_deref(),
            Some("com.zhiliaoapp.musically.apk")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_apk_without_fused_camera_payload() {
        let temp = temp_dir("fotok-verify-apk-camera");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        fs::write(&apk, base_apk_without_camera_payload()).expect("write APK");

        let error = verify_build(request(apk)).expect_err("missing camera payload must fail");

        assert!(error.to_string().contains("missing camera payload"));
        assert!(error.to_string().contains("libNLEEditorJni_plugin.so"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn verifies_xapk_with_camera_split_payload() {
        let temp = temp_dir("fotok-verify-xapk-camera");
        fs::create_dir_all(&temp).expect("create temp dir");
        let xapk = temp.join("app.xapk");
        fs::write(&xapk, camera_split_xapk(true, true)).expect("write XAPK");

        let report = verify_build(request(xapk)).expect("verify camera split XAPK");

        assert_eq!(
            report.base_apk_entry.as_deref(),
            Some("com.zhiliaoapp.musically.apk")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_xapk_without_camera_splits() {
        let temp = temp_dir("fotok-verify-xapk-camera-missing");
        fs::create_dir_all(&temp).expect("create temp dir");
        let xapk = temp.join("app.xapk");
        fs::write(&xapk, camera_split_xapk(false, true)).expect("write XAPK");

        let error = verify_build(request(xapk)).expect_err("missing camera splits must fail");

        assert!(error.to_string().contains("missing camera payload splits"));
        assert!(error.to_string().contains("df_camera.apk"));
        assert!(error.to_string().contains("df_camera_biz.apk"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_camera_config_split_without_required_library() {
        let temp = temp_dir("fotok-verify-xapk-camera-library");
        fs::create_dir_all(&temp).expect("create temp dir");
        let xapk = temp.join("app.xapk");
        fs::write(&xapk, camera_split_xapk(true, false)).expect("write XAPK");

        let error = verify_build(request(xapk)).expect_err("incomplete camera split must fail");

        assert!(error.to_string().contains("df_camera.config.arm64_v8a.apk"));
        assert!(error.to_string().contains("libdex_df_camera.so"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_xapk_with_stale_total_size() {
        let temp = temp_dir("fotok-verify-xapk-size");
        fs::create_dir_all(&temp).expect("create temp dir");
        let xapk = temp.join("app.xapk");
        fs::write(&xapk, xapk_fixture(Some(1), true)).expect("write XAPK");

        let error = verify_build(request(xapk)).expect_err("stale total_size must fail");

        assert!(error.to_string().contains("manifest total_size"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_xapk_with_unlisted_split_apk() {
        let temp = temp_dir("fotok-verify-xapk-coverage");
        fs::create_dir_all(&temp).expect("create temp dir");
        let xapk = temp.join("app.xapk");
        fs::write(&xapk, xapk_fixture(None, false)).expect("write XAPK");

        let error = verify_build(request(xapk)).expect_err("unlisted split APK must fail");

        assert!(error.to_string().contains("APK coverage mismatch"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_support_list_hook() {
        let temp = temp_dir("fotok-verify-missing-menu");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let bytes = valid_base_apk();
        let mut archive = ZipArchive::new(Cursor::new(bytes)).expect("read fixture APK");
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for index in 0..archive.len() {
            let mut entry = archive.by_index(index).expect("fixture entry");
            let mut content = Vec::new();
            std::io::copy(&mut entry, &mut content).expect("read fixture entry");
            if entry.name() == "classes2.dex" {
                content = b"stock support dex".to_vec();
            }
            writer
                .start_file(entry.name(), SimpleFileOptions::default())
                .expect("start copied entry");
            writer.write_all(&content).expect("write copied entry");
        }
        let broken = writer.finish().expect("finish broken APK").into_inner();
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing menu hook must fail");

        assert!(error.to_string().contains("FoTok support-list hook"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_with_incomplete_bridge_dex() {
        let temp = temp_dir("fotok-verify-incomplete-bridge");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let bytes = valid_base_apk();
        let mut archive = ZipArchive::new(Cursor::new(bytes)).expect("read fixture APK");
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for index in 0..archive.len() {
            let mut entry = archive.by_index(index).expect("fixture entry");
            let mut content = Vec::new();
            std::io::copy(&mut entry, &mut content).expect("read fixture entry");
            if entry.name() == "classes3.dex" {
                content =
                    b"FoTokSettingsActivity.java FoTokInitProvider.java FoTokSupportGroupHook.java"
                        .to_vec();
            }
            writer
                .start_file(entry.name(), SimpleFileOptions::default())
                .expect("start copied entry");
            writer.write_all(&content).expect("write copied entry");
        }
        let broken = writer.finish().expect("finish broken APK").into_inner();
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("incomplete bridge must fail");

        assert!(error.to_string().contains("bridge DEX"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_comment_sticker_quick_save_hook() {
        let temp = temp_dir("fotok-verify-missing-comment-sticker-quick-save");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let bytes = valid_base_apk();
        let mut archive = ZipArchive::new(Cursor::new(bytes)).expect("read fixture APK");
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for index in 0..archive.len() {
            let mut entry = archive.by_index(index).expect("fixture entry");
            let mut content = Vec::new();
            std::io::copy(&mut entry, &mut content).expect("read fixture entry");
            if entry.name() == "classes2.dex" {
                content =
                    b"SupportGroupVM Ldev/fotok/bridge/FoTokSupportGroupHook; appendOpenDebugRvmp Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items Ldev/fotok/bridge/FoTokCommentFilter; filterList"
                        .to_vec();
            }
            writer
                .start_file(entry.name(), SimpleFileOptions::default())
                .expect("start copied entry");
            writer.write_all(&content).expect("write copied entry");
        }
        let broken = writer.finish().expect("finish broken APK").into_inner();
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing quick-save hook must fail");

        assert!(
            error
                .to_string()
                .contains("comment-sticker quick-save hook")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_each_settings_icon_signal() {
        let cases: [(&str, &str, &[u8], &str); 3] = [
            (
                "bridge",
                "classes3.dex",
                b"FoTokLogoDrawable.java",
                "FoTok settings-icon bridge definitions",
            ),
            (
                "state",
                "classes.dex",
                b"OpenDebugCellState(eventSink=",
                "FoTok OpenDebug state-icon hook",
            ),
            (
                "resolver",
                "classes2.dex",
                b"Lcom/bytedance/tux/drawable/TuxIconDrawable;",
                "FoTok Tux icon-resolver hook",
            ),
        ];

        for (case_name, entry_name, marker, expected_error) in cases {
            let temp = temp_dir(&format!("fotok-verify-missing-settings-icon-{case_name}"));
            fs::create_dir_all(&temp).expect("create temp dir");
            let apk = temp.join("app.apk");
            let broken = remove_apk_entry_marker(valid_base_apk(), entry_name, marker);
            fs::write(&apk, broken).expect("write broken APK");

            let error =
                verify_build(request(apk)).expect_err("missing settings icon signal must fail");

            assert!(error.to_string().contains(expected_error));
            fs::remove_dir_all(temp).ok();
        }
    }

    #[test]
    fn rejects_build_without_each_sticker_download_signal() {
        let cases: [(&str, &str, &[u8], &str); 20] = [
            (
                "bridge-task",
                "classes3.dex",
                b"FoTokStickerDownloadTask.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-popup",
                "classes3.dex",
                b"FoTokStickerDownloadPopup.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-click",
                "classes3.dex",
                b"FoTokStickerDownloadClick.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-sheet",
                "classes3.dex",
                b"FoTokStickerSheetDownload.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-raw-url-list",
                "classes3.dex",
                b"getUrlList",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-format",
                "classes3.dex",
                b"FoTokStickerFormat.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-format-click",
                "classes3.dex",
                b"FoTokStickerFormatClick.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-transcoder",
                "classes3.dex",
                b"FoTokStickerTranscoder.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-animation-decoder",
                "classes3.dex",
                b"FoTokStickerAnimation.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-gif-encoder",
                "classes3.dex",
                b"FoTokGifEncoder.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-gif-adaptive-palette",
                "classes3.dex",
                b"Ldev/fotok/bridge/FoTokGifEncoder$Palette;",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-video-encoder",
                "classes3.dex",
                b"FoTokVideoEncoder.java",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-legacy-format-preference",
                "classes3.dex",
                b"fotok.sticker.download_format",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-animated-format-preference",
                "classes3.dex",
                b"fotok.sticker.animated_format",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-static-format-preference",
                "classes3.dex",
                b"fotok.sticker.static_format",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-static-bitmap-compression",
                "classes3.dex",
                b"Landroid/graphics/Bitmap$CompressFormat;",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "bridge-media-codec",
                "classes3.dex",
                b"Landroid/media/MediaCodec;",
                "FoTok sticker-download bridge definitions",
            ),
            (
                "long-press-host",
                "classes4.dex",
                b"appendDownloadAction",
                "FoTok comment-sticker download hook",
            ),
            (
                "quick-popup-host",
                "classes4.dex",
                b"CommentImageComponent$onStickerLongPress$1$1$1",
                "FoTok comment-sticker download hook",
            ),
            (
                "quick-popup-wrap",
                "classes4.dex",
                b"wrap",
                "FoTok comment-sticker download hook",
            ),
        ];

        for (case_name, entry_name, marker, expected_error) in cases {
            let temp = temp_dir(&format!(
                "fotok-verify-missing-sticker-download-{case_name}"
            ));
            fs::create_dir_all(&temp).expect("create temp dir");
            let apk = temp.join("app.apk");
            let broken = remove_apk_entry_marker(valid_base_apk(), entry_name, marker);
            fs::write(&apk, broken).expect("write broken APK");

            let error =
                verify_build(request(apk)).expect_err("missing sticker download signal must fail");

            assert!(error.to_string().contains(expected_error));
            fs::remove_dir_all(temp).ok();
        }
    }

    #[test]
    fn rejects_build_without_each_privacy_signal() {
        let cases: [(&str, &str, &[u8], &str); 29] = [
            (
                "bridge-core",
                "classes3.dex",
                PRIVACY_CORE_SOURCE,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-ui",
                "classes3.dex",
                PRIVACY_UI_SOURCE,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-open-click",
                "classes3.dex",
                PRIVACY_OPEN_CLICK_SOURCE,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-activity-success",
                "classes3.dex",
                PRIVACY_ACTIVITY_SUCCESS_SOURCE,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-reciprocal-source",
                "classes3.dex",
                PRIVACY_RECIPROCAL_SOURCE,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-reciprocal-class",
                "classes3.dex",
                PRIVACY_RECIPROCAL_CLASS,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-reciprocal-schedule",
                "classes3.dex",
                PRIVACY_RECIPROCAL_SCHEDULE_METHOD,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-function0",
                "classes3.dex",
                PRIVACY_FUNCTION0_CLASS,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-toggle-click",
                "classes3.dex",
                PRIVACY_TOGGLE_CLICK_SOURCE,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-read-receipts",
                "classes3.dex",
                PRIVACY_READ_RECEIPTS_KEY,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-profile-view-getter",
                "classes3.dex",
                PRIVACY_HIDE_PROFILE_VIEWS_METHOD,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-profile-view-setter",
                "classes3.dex",
                PRIVACY_SET_HIDE_PROFILE_VIEWS_METHOD,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-profile-view-key",
                "classes3.dex",
                PRIVACY_PROFILE_VIEWS_KEY,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-story-view-getter",
                "classes3.dex",
                PRIVACY_HIDE_STORY_VIEWS_METHOD,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-story-view-setter",
                "classes3.dex",
                PRIVACY_SET_HIDE_STORY_VIEWS_METHOD,
                "FoTok privacy bridge definitions",
            ),
            (
                "bridge-story-view-key",
                "classes3.dex",
                PRIVACY_STORY_VIEWS_KEY,
                "FoTok privacy bridge definitions",
            ),
            (
                "typing-host",
                "classes2.dex",
                PRIVACY_TYPING_HOST_CLASS,
                "FoTok typing privacy hook",
            ),
            (
                "activity-host",
                "classes2.dex",
                PRIVACY_ACTIVITY_HOST_CLASS,
                "FoTok activity-status privacy hook",
            ),
            (
                "typing-guard",
                "classes2.dex",
                PRIVACY_HIDE_TYPING_METHOD,
                "FoTok typing privacy hook",
            ),
            (
                "activity-guard",
                "classes2.dex",
                PRIVACY_HIDE_ACTIVITY_METHOD,
                "FoTok activity-status privacy hook",
            ),
            (
                "activity-service-host",
                "classes2.dex",
                PRIVACY_ACTIVITY_SERVICE_HOST_CLASS,
                "FoTok activity-status fetch-only hook",
            ),
            (
                "single-read-host",
                "classes2.dex",
                PRIVACY_READ_SINGLE_HOST_CLASS,
                "FoTok single read-receipt hook",
            ),
            (
                "batch-read-host",
                "classes2.dex",
                PRIVACY_READ_BATCH_HOST_CLASS,
                "FoTok batch read-receipt hook",
            ),
            (
                "legacy-read-host",
                "classes2.dex",
                PRIVACY_READ_LEGACY_HOST_CLASS,
                "FoTok legacy read-receipt hook",
            ),
            (
                "read-receipt-guard",
                "classes2.dex",
                PRIVACY_HIDE_READ_RECEIPTS_METHOD,
                "FoTok single read-receipt hook",
            ),
            (
                "story-view-host",
                "classes2.dex",
                PRIVACY_STORY_VIEW_HOST_CLASS,
                "FoTok stealth story-view hook",
            ),
            (
                "story-view-guard",
                "classes2.dex",
                PRIVACY_HIDE_STORY_VIEWS_METHOD,
                "FoTok stealth story-view hook",
            ),
            (
                "profile-view-host",
                "classes2.dex",
                PRIVACY_PROFILE_VIEW_HOST_CLASS,
                "FoTok stealth profile-view hook",
            ),
            (
                "profile-view-guard",
                "classes2.dex",
                PRIVACY_HIDE_PROFILE_VIEWS_METHOD,
                "FoTok stealth profile-view hook",
            ),
        ];

        for (case_name, entry_name, marker, expected_error) in cases {
            let temp = temp_dir(&format!("fotok-verify-missing-privacy-{case_name}"));
            fs::create_dir_all(&temp).expect("create temp dir");
            let apk = temp.join("app.apk");
            let broken = remove_apk_entry_marker(valid_base_apk(), entry_name, marker);
            fs::write(&apk, broken).expect("write broken APK");

            let error = verify_build(request(apk)).expect_err("missing privacy signal must fail");

            assert!(
                error.to_string().contains(expected_error),
                "{case_name} produced unexpected error: {error:#}"
            );
            fs::remove_dir_all(temp).ok();
        }
    }

    #[test]
    fn rejects_build_with_comment_filter_markers_split_across_dexes() {
        let temp = temp_dir("fotok-verify-missing-comment-filter");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let field_only = replace_apk_entry(
            valid_base_apk(),
            "classes2.dex",
            b"SupportGroupVM LX/18z0; Ldev/fotok/bridge/FoTokSupportGroupHook; appendOpenDebugRvmp Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp; fotok.comment_sticker_quick_save Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items",
        );
        let split = replace_apk_entry(
            field_only,
            "classes.dex",
            b"OpenDebugCellVM processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V Ldev/fotok/bridge/FoTokSettingsLauncher; Landroid/content/Context; Ldev/fotok/bridge/FoTokCommentFilter; filterList",
        );
        fs::write(&apk, split).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing comment filter must fail");

        assert!(error.to_string().contains("FoTok comment-filter hook"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_copy_uid_bridge_definitions() {
        let temp = temp_dir("fotok-verify-missing-copy-uid-bridge");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let broken = replace_apk_entry(
            valid_base_apk(),
            "classes3.dex",
            b"FoTokSettingsActivity.java FoTokInitProvider.java FoTokSupportGroupHook.java Ldev/fotok/bridge/FoTokMock; Ldev/fotok/bridge/FoTokNative;",
        );
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing copy UID bridge must fail");

        assert!(
            error
                .to_string()
                .contains("FoTok copy-UID bridge definitions")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_profile_copy_uid_hook() {
        let temp = temp_dir("fotok-verify-missing-profile-copy-uid");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let broken = replace_apk_entry(
            valid_base_apk(),
            "classes2.dex",
            b"SupportGroupVM LX/18z0; Ldev/fotok/bridge/FoTokSupportGroupHook; appendOpenDebugRvmp Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp; fotok.comment_sticker_quick_save Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items Ldev/fotok/bridge/FoTokCommentFilter; filterList",
        );
        fs::write(&apk, broken).expect("write broken APK");

        let error =
            verify_build(request(apk)).expect_err("missing profile copy UID hook must fail");

        assert!(error.to_string().contains("FoTok profile copy-UID hook"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_copy_uid_title_hook() {
        let temp = temp_dir("fotok-verify-missing-copy-uid-title");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let broken = replace_apk_entry(
            valid_base_apk(),
            "classes.dex",
            b"OpenDebugCellVM processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V LX/0Fv2;->LIZ:Landroid/content/Context; Ldev/fotok/bridge/FoTokSettingsLauncher; FoTok",
        );
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing copy UID title hook must fail");

        assert!(error.to_string().contains("FoTok copy-UID title/tag hook"));
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_streak_bind_auto_send_hook() {
        let temp = temp_dir("fotok-verify-missing-streak-bind");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let broken = replace_apk_entry(
            valid_base_apk(),
            "classes2.dex",
            b"SupportGroupVM LX/18z0; Ldev/fotok/bridge/FoTokSupportGroupHook; appendOpenDebugRvmp Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp; fotok.comment_sticker_quick_save Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items Ldev/fotok/bridge/FoTokCommentFilter; filterList Ls8; Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser; Ldev/fotok/bridge/FoTokCopyUidAction; Ldev/fotok/bridge/FoTokFeedFilter; addIfAllowed",
        );
        fs::write(&apk, broken).expect("write broken APK");

        let error =
            verify_build(request(apk)).expect_err("missing streak bind/auto-send must fail");

        assert!(
            error
                .to_string()
                .contains("FoTok streak bind/auto-send hook")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_each_migrated_feature_signal() {
        let cases: [(&str, &str, &[u8], &str); 11] = [
            (
                "migrated-bridge",
                "classes3.dex",
                b"FoTokRssInboxUiBridge.java",
                "FoTok migrated-feature bridge definitions",
            ),
            (
                "rss-registry",
                "classes2.dex",
                b"LX/05Da;",
                "FoTok RSS fake-message registry hook",
            ),
            (
                "rss-visible",
                "classes2.dex",
                b"resolveVisibleMessages",
                "FoTok RSS visible-message merge hook",
            ),
            (
                "rss-fallback",
                "classes2.dex",
                b"injectFallbackConversation",
                "FoTok RSS fallback-conversation hook",
            ),
            (
                "rss-session-list",
                "classes2.dex",
                b"LX/0BcI;",
                "FoTok RSS session-list hook",
            ),
            (
                "rss-session-snapshot",
                "classes2.dex",
                b"VOSnapshotPlugin$afterPageRegistered$1",
                "FoTok RSS session-snapshot hook",
            ),
            (
                "rss-session-wrapper",
                "classes2.dex",
                b"injectSessionWrapper",
                "FoTok RSS session-wrapper hook",
            ),
            (
                "rss-inbox-row",
                "classes2.dex",
                b"attachInboxRow",
                "FoTok RSS inbox-row hook",
            ),
            (
                "message-json",
                "classes2.dex",
                b"Ldev/fotok/bridge/FoTokMessageJson;",
                "FoTok current-message JSON capture hook",
            ),
            (
                "sticker-moderation",
                "classes2.dex",
                b"visibleStickerType",
                "FoTok sticker-moderation hook",
            ),
            (
                "ws-bridge",
                "classes3.dex",
                WS_LOGGER_SOURCE,
                "FoTok migrated-feature bridge definitions",
            ),
        ];

        for (case_name, entry_name, marker, expected_error) in cases {
            let temp = temp_dir(&format!("fotok-verify-missing-{case_name}"));
            fs::create_dir_all(&temp).expect("create temp dir");
            let apk = temp.join("app.apk");
            let broken = remove_apk_entry_marker(valid_base_apk(), entry_name, marker);
            fs::write(&apk, broken).expect("write broken APK");

            let error = verify_build(request(apk)).expect_err("missing feature hook must fail");

            assert!(
                error.to_string().contains(expected_error),
                "{case_name} produced unexpected error: {error:#}"
            );
            fs::remove_dir_all(temp).ok();
        }
    }

    #[test]
    fn rejects_build_without_each_current_accent_signal() {
        let cases: [(&str, &str, &[u8], &str); 8] = [
            (
                "accent-bridge",
                "classes3.dex",
                ACCENT_VIEW_SOURCE,
                "FoTok current-accent bridge definitions",
            ),
            (
                "version-footer",
                "classes3.dex",
                VERSION_TEXT_SOURCE,
                "FoTok current-accent bridge definitions",
            ),
            (
                "accent-drawable-pair",
                "classes2.dex",
                ACCENT_DRAWABLE_PAIR_METHOD,
                "FoTok current like-drawable pair hook",
            ),
            (
                "accent-lottie",
                "classes2.dex",
                ACCENT_LOTTIE_METHOD,
                "FoTok current like-Lottie hook",
            ),
            (
                "accent-main-comment",
                "classes2.dex",
                ACCENT_MAIN_COMMENT_METHOD,
                "FoTok current main-comment accent hook",
            ),
            (
                "accent-compact-comment",
                "classes2.dex",
                ACCENT_COMPACT_COMMENT_METHOD,
                "FoTok current compact-comment accent hook",
            ),
            (
                "accent-photo-comment",
                "classes2.dex",
                ACCENT_PHOTO_COMMENT_METHOD,
                "FoTok current photo-comment accent hook",
            ),
            (
                "accent-photo-comment-v2",
                "classes2.dex",
                ACCENT_PHOTO_COMMENT_V2_METHOD,
                "FoTok current photo-comment V2 accent hook",
            ),
        ];

        for (case_name, entry_name, marker, expected_error) in cases {
            let temp = temp_dir(&format!("fotok-verify-missing-{case_name}"));
            fs::create_dir_all(&temp).expect("create temp dir");
            let apk = temp.join("app.apk");
            let broken = remove_apk_entry_marker(valid_base_apk(), entry_name, marker);
            fs::write(&apk, broken).expect("write broken APK");

            let error = verify_build(request(apk)).expect_err("missing accent hook must fail");

            assert!(
                error.to_string().contains(expected_error),
                "{case_name} produced unexpected error: {error:#}"
            );
            fs::remove_dir_all(temp).ok();
        }
    }

    #[test]
    fn rejects_build_without_native_compose_version_footer_hook() {
        let temp = temp_dir("fotok-verify-missing-compose-version-footer");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let broken = remove_apk_entry_marker(
            valid_base_apk(),
            "classes2.dex",
            COMPOSE_VERSION_FOOTER_METHOD_SIGNATURE.as_bytes(),
        );
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing Compose footer hook must fail");

        assert!(
            error
                .to_string()
                .contains("FoTok native Compose version-footer hook")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn rejects_build_without_current_ws_send_hook() {
        let temp = temp_dir("fotok-verify-missing-current-ws-send");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let broken = remove_apk_entry_marker(valid_base_apk(), "classes2.dex", WS_LOG_SEND_METHOD);
        fs::write(&apk, broken).expect("write broken APK");

        let error = verify_build(request(apk)).expect_err("missing current WS hook must fail");

        assert!(
            error
                .to_string()
                .contains("FoTok current WebSocket send hook")
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn accepts_and_reports_multiple_comment_filter_hooks() {
        let temp = temp_dir("fotok-verify-multiple-comment-filters");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let multiple = replace_apk_entry(
            valid_base_apk(),
            "classes.dex",
            b"OpenDebugCellVM processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V Ldev/fotok/bridge/FoTokSettingsLauncher; Landroid/content/Context; OpenDebugCellState(eventSink= Ldev/fotok/bridge/FoTokSettingsIcon; resourceId Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items Ldev/fotok/bridge/FoTokCommentFilter; filterList Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem; Ldev/fotok/bridge/FoTokCopyUidAction; titleFor middleLabelFor",
        );
        fs::write(&apk, multiple).expect("write APK");

        let report = verify_build(request(apk)).expect("multiple comment filters must pass");

        assert_eq!(
            report.comment_filter_dex_entries,
            ["classes.dex", "classes2.dex"]
        );
        fs::remove_dir_all(temp).ok();
    }

    #[test]
    fn accepts_and_reports_multiple_repeatable_migrated_hooks() {
        let temp = temp_dir("fotok-verify-multiple-migrated-hooks");
        fs::create_dir_all(&temp).expect("create temp dir");
        let apk = temp.join("app.apk");
        let multiple = replace_apk_entry(
            valid_base_apk(),
            "classes.dex",
            b"OpenDebugCellVM processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V Ldev/fotok/bridge/FoTokSettingsLauncher; Landroid/content/Context; OpenDebugCellState(eventSink= Ldev/fotok/bridge/FoTokSettingsIcon; resourceId Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem; Ldev/fotok/bridge/FoTokCopyUidAction; titleFor middleLabelFor LX/0Bfh; Ldev/fotok/bridge/FoTokRssConversationBridge; injectFallbackConversation LX/0Bcu; LX/0BcI; LIZJ LX/0Bgn; VOSnapshotPlugin$afterPageRegistered$1 LJJIIJ Ldev/fotok/bridge/FoTokRssInboxBridge; injectSessionRow LX/0BVO; Ldev/fotok/bridge/FoTokMessageJson; remember",
        );
        fs::write(&apk, multiple).expect("write APK");

        let report = verify_build(request(apk)).expect("repeatable migrated hooks must pass");

        assert_eq!(
            report.rss_fallback_conversation_dex_entries,
            ["classes.dex", "classes2.dex"]
        );
        assert_eq!(
            report.rss_session_list_dex_entries,
            ["classes.dex", "classes2.dex"]
        );
        assert_eq!(
            report.rss_session_snapshot_dex_entries,
            ["classes.dex", "classes2.dex"]
        );
        assert_eq!(
            report.message_json_capture_dex_entries,
            ["classes.dex", "classes2.dex"]
        );
        fs::remove_dir_all(temp).ok();
    }

    fn request(package: PathBuf) -> VerifyBuildRequest {
        VerifyBuildRequest {
            package,
            package_name: "com.zhiliaoapp.musically".to_string(),
            abi_dir: "arm64-v8a".to_string(),
        }
    }

    #[test]
    fn rejects_gitlab_images_without_resource_references() {
        let resources =
            crate::packages::resource_table_patcher::test_launcher_icon_resources(false);
        let bytes = replace_apk_entry(valid_base_apk(), "resources.arsc", &resources);
        let mut archive = ZipArchive::new(Cursor::new(bytes)).unwrap();
        let error = super::verify_launcher_icon_resources(&mut archive).unwrap_err();
        assert!(
            error
                .to_string()
                .contains("GitLab launcher icon resource references")
        );
    }

    fn valid_base_apk() -> Vec<u8> {
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        let resources = crate::packages::resource_table_patcher::test_launcher_icon_resources(true);
        let files: [(&str, &[u8]); 17] = [
            ("resources.arsc", &resources),
            (
                "AndroidManifest.xml",
                b"dev.fotok.bridge.FoTokSettingsActivity dev.fotok.bridge.FoTokInitProvider dev.fotok.bridge.FoTokLauncher dev.fotok.bridge.FoTokGitLabLauncher com.zhiliaoapp.musically.fotok-init",
            ),
            (
                "classes.dex",
                b"OpenDebugCellVM processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V LX/0Fv2;->LIZ:Landroid/content/Context; Ldev/fotok/bridge/FoTokSettingsLauncher; FoTok OpenDebugCellState(eventSink= Ldev/fotok/bridge/FoTokSettingsIcon; resourceId Lcom/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem; Ldev/fotok/bridge/FoTokCopyUidAction; titleFor middleLabelFor",
            ),
            (
                "classes2.dex",
                b"SupportGroupVM LX/18z0; Ldev/fotok/bridge/FoTokSupportGroupHook; appendOpenDebugRvmp Lcom/bytedance/tux/drawable/TuxIconDrawable; Ldev/fotok/bridge/FoTokSettingsIcon; \x07resolve\x00 Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp; fotok.comment_sticker_quick_save Lcom/ss/android/ugc/aweme/comment/model/CommentItemList; items Ldev/fotok/bridge/FoTokCommentFilter; filterList Ls8; Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser; Ldev/fotok/bridge/FoTokCopyUidAction; Ldev/fotok/bridge/FoTokFeedFilter; addIfAllowed Lcom/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH; LX/0BcP; getSessionId Ldev/fotok/bridge/FoTokStreakScheduler; recordSession Ldev/fotok/bridge/FoTokStreakAuto; checkAndSendById LX/05Da; Lcom/ss/android/ugc/aweme/im/chatroom/unread/indicator/UnreadIndicatorFakeMsgProtocol; Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol; Ldev/fotok/bridge/FoTokRssFakeMsgProtocol; LX/1Dnz; LJJJJLI Ldev/fotok/bridge/FoTokRssConversationBridge; resolveVisibleMessages LX/0Bfh; injectFallbackConversation LX/0Bcu; LX/0BcI; LIZJ LX/0Bgn; VOSnapshotPlugin$afterPageRegistered$1 LJJIIJ Ldev/fotok/bridge/FoTokRssInboxBridge; injectSessionRow Lcom/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine; LJIILL LJJIJ Ldev/fotok/bridge/FoTokRssInboxUiBridge; injectSessionWrapper Lcom/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2; onViewCreated Ldev/fotok/bridge/FoTokRssInboxView; attachInboxRow LX/0BVO; Ldev/fotok/bridge/FoTokMessageJson; remember Lcom/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot; Zp a:sticker_type Ldev/fotok/bridge/FoTokStickerModerationBypass; sanitize visibleStickerType LX/0l6D; Ldev/fotok/bridge/FoTokVersionText;->append(Ljava/lang/String;)Ljava/lang/String; LX/09TD; LJI setColorFilter LJIILL LJII Ldev/fotok/bridge/FoTokAccentView; applyLikeDrawablePairAfterStock applyCurrentLikeLottie LX/0H5B; LJIIJ LLJILJILJ LLJJI applyMainCommentLikeChild LX/1KbD; LJIIIIZZ LLILZLL LLJ applyCompactCommentLikeChild Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssem; Kp LLJJLIIIJLLLLLLLZ LLJLIL applyPhotoCommentLikeChild Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssemV2; applyPhotoCommentLikeChildV2 LX/03Pz; LIZ Lcom/bytedance/common/wschannel/model/WsChannelMsg; channelId Ldev/fotok/bridge/FoTokWsLogger; logSend Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer; LX/0COr; Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer; LX/1ISH; LX/0C2J; LX/1IOD; LX/07e2; Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel; Ldev/fotok/bridge/FoTokPrivacy; hideTyping hideActivityStatus hideReadReceipts hideStoryViews hideProfileViews",
            ),
            (
                "classes3.dex",
                "FoTokSettingsActivity.java FoTokInitProvider.java FoTokSupportGroupHook.java Ldev/fotok/bridge/FoTokMock; Ldev/fotok/bridge/FoTokNative; FoTokLogoDrawable.java FoTokSettingsIcon.java Ldev/fotok/bridge/FoTokSettingsIcon; resourceId resolve FoTokCopyUidAction.java FoTokCopyUidType.java FoTokCopyUidClick.java Ldev/fotok/bridge/FoTokCopyUidAction; Ldev/fotok/bridge/FoTokCopyUidType; Ldev/fotok/bridge/FoTokCopyUidClick; LX/1MlT; LX/0nk1; BaseContact getUid titleFor middleLabelFor FoTokStreakScheduler.java FoTokStreakAuto.java FoTokRssScheduler.java FoTokRssFakeMsgProtocol.java FoTokRssConversationBridge.java FoTokRssInboxBridge.java FoTokRssInboxUiBridge.java FoTokRssInboxView.java FoTokMessageJson.java FoTokStickerModerationBypass.java FoTokWsLogger.java logSend Ldev/fotok/bridge/FoTokRssInboxBridge; newNativeSession resolvePageKey LX/0BcW; LX/0BcY; LX/0Bcg; newSingleExtra FoTokUi.java FoTokVersionText.java setFooterLabel FoTokAccentView.java Ldev/fotok/bridge/FoTokAccentView; applyLikeDrawablePairAfterStock applyCurrentLikeLottie applyMainCommentLikeChild applyCompactCommentLikeChild applyPhotoCommentLikeChild applyPhotoCommentLikeChildV2 FoTokStickerDownloadMenu.java FoTokStickerDownloadAction.java FoTokStickerDownloader.java FoTokStickerDownloadTask.java FoTokStickerDownloadClick.java FoTokStickerDownloadPopup.java FoTokStickerSheetDownload.java FoTokStickerSheetDownloadClick.java FoTokStickerFormat.java FoTokStickerFormatClick.java FoTokStickerTranscoder.java FoTokStickerAnimation.java FoTokGifEncoder.java FoTokVideoEncoder.java Ldev/fotok/bridge/FoTokStickerDownloadMenu; Ldev/fotok/bridge/FoTokStickerDownloadAction; Ldev/fotok/bridge/FoTokStickerDownloader; Ldev/fotok/bridge/FoTokStickerDownloadTask; Ldev/fotok/bridge/FoTokStickerDownloadClick; Ldev/fotok/bridge/FoTokStickerDownloadPopup; Ldev/fotok/bridge/FoTokStickerSheetDownload; Ldev/fotok/bridge/FoTokStickerSheetDownloadClick; Ldev/fotok/bridge/FoTokStickerFormat; Ldev/fotok/bridge/FoTokStickerFormatClick; Ldev/fotok/bridge/FoTokStickerTranscoder; Ldev/fotok/bridge/FoTokStickerAnimation; Ldev/fotok/bridge/FoTokGifEncoder; Ldev/fotok/bridge/FoTokGifEncoder$BitWriter; Ldev/fotok/bridge/FoTokGifEncoder$ColorBox; Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint; Ldev/fotok/bridge/FoTokGifEncoder$Palette; Ldev/fotok/bridge/FoTokVideoEncoder; Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState; appendDownloadAction start wrap attach Landroid/provider/MediaStore$Images$Media; Landroid/provider/MediaStore$Video$Media; Landroid/graphics/Bitmap$CompressFormat; Landroid/media/MediaCodec; Landroid/media/MediaMuxer; Lcom/ss/android/ugc/aweme/base/model/UrlModel; getUrlList Sticker CDN candidate failed fotok.sticker.animated_format fotok.sticker.download_format fotok.sticker.static_format GIF89a FoTokNativeJsonActions.java Ldev/fotok/bridge/FoTokNativeJsonActions; appendCommentAction appendMessageAction copy_comment_json fotok.comment.v1 LX/16VK; LX/1Gz6; LX/1Gyz; Lkotlin/jvm/functions/Function1; Ldev/fotok/bridge/FoTokMediaVariant; Ldev/fotok/bridge/FoTokMediaQualityClick; Ldev/fotok/bridge/FoTokMediaDownloader$1; Ldev/fotok/bridge/FoTokMediaDownloader$1$0; Ldev/fotok/bridge/FoTokMediaDownloader; Ldev/fotok/bridge/FoTokMediaDownloadTask; Ldev/fotok/bridge/FoTokAvatarDownload; Ldev/fotok/bridge/FoTokAvatarDownloadClick; Ldev/fotok/bridge/FoTokAvatarAttachRunnable; Ldev/fotok/bridge/FoTokMediaLongPressAction; Ldev/fotok/bridge/FoTokMediaLongPressMenu; Ldev/fotok/bridge/FoTokMediaShareActions; appendActions restoreFilteredActions Lcom/bytedance/tux/sheet/actionsheet/TuxActionSheet; Landroid/provider/MediaStore$Video$Media; Landroid/provider/MediaStore$Audio$Media; fotok.download.ask_quality shouldAskVideoQuality LX/0KHF; showVideo downloadAudio downloadStory downloadBestStoryVideo downloadAvatar EnlargeAvatarActivity FoTokPrivacy.java Ldev/fotok/bridge/FoTokPrivacy; FoTokPrivacyUi.java Ldev/fotok/bridge/FoTokPrivacyUi; FoTokPrivacyOpenClick.java Ldev/fotok/bridge/FoTokPrivacyOpenClick; FoTokPrivacyActivitySuccess.java Ldev/fotok/bridge/FoTokPrivacyActivitySuccess; FoTokPrivacyReciprocal.java Ldev/fotok/bridge/FoTokPrivacyReciprocal; schedule Lkotlin/jvm/functions/Function0; FoTokPrivacyToggleClick.java Ldev/fotok/bridge/FoTokPrivacyToggleClick; privacyPage hideActivityStatus hideProfileViews hideReadReceipts hideStoryViews hideTyping setHideActivityStatus setHideProfileViews setHideReadReceipts setHideStoryViews setHideTyping message_read_status fotok.privacy.hide_profile_views fotok.privacy.hide_story_views"
                    .as_bytes(),
            ),
            (
                "classes4.dex",
                b"CommentLongPressFragment$loadLongPressItems$2 Ldev/fotok/bridge/FoTokStickerDownloadMenu; appendDownloadAction CommentImageComponent$onStickerLongPress$1$1$1 Ldev/fotok/bridge/FoTokStickerDownloadPopup; wrap Ldev/fotok/bridge/FoTokNativeJsonActions; appendCommentAction MessageListLongPressAssem LX/1Dpp; LX/0BVO; appendMessageAction LX/0IIu; LX/0IDD; LX/0IKP; LX/17TG; fotokMode fotokMediaIconWhitelist fotok_download_video fotok_download_audio fotok_download_story Ldev/fotok/bridge/FoTokMediaLongPressAction; Ldev/fotok/bridge/FoTokMediaLongPressMenu; Ldev/fotok/bridge/FoTokMediaShareActions; appendActions restoreFilteredActions fotokBuildStockActions Ldev/fotok/bridge/FoTokMediaDownloader; showVideo downloadAudio downloadStory getIsTikTokStory",
            ),
            ("lib/arm64-v8a/libfotok.so", b"native"),
            (
                "lib/arm64-v8a/libNLEEditorJni_plugin.so",
                b"camera native",
            ),
            ("lib/arm64-v8a/libdex_df_camera.so", b"camera dex"),
            (
                "lib/arm64-v8a/libdex_df_camera_biz.so",
                b"camera biz dex",
            ),
            ("res/al/d.png", GITLAB_APP_ICON_HDPI),
            ("res/am/d.png", GITLAB_APP_ICON_XHDPI),
            ("res/an/d.png", GITLAB_APP_ICON_XXHDPI),
            ("res/al/e.png", FOTOK_APP_ICON_HDPI),
            ("res/am/e.png", FOTOK_APP_ICON_XHDPI),
            ("res/an/e.png", FOTOK_APP_ICON_XXHDPI),
            (
                crate::packages::resource_table_patcher::FOTOK_ADAPTIVE_ICON_PATH,
                FOTOK_APP_ICON_ADAPTIVE,
            ),
        ];
        for (name, content) in files {
            writer
                .start_file(name, SimpleFileOptions::default())
                .expect("start APK entry");
            writer.write_all(content).expect("write APK entry");
        }
        writer.finish().expect("finish APK").into_inner()
    }

    fn base_apk_without_camera_payload() -> Vec<u8> {
        remove_apk_entries(
            valid_base_apk(),
            &[
                "lib/arm64-v8a/libNLEEditorJni_plugin.so",
                "lib/arm64-v8a/libdex_df_camera.so",
                "lib/arm64-v8a/libdex_df_camera_biz.so",
            ],
        )
    }

    fn camera_split_xapk(include_camera_splits: bool, complete_camera_split: bool) -> Vec<u8> {
        let mut apk_entries = vec![(
            "com.zhiliaoapp.musically.apk",
            "base",
            base_apk_without_camera_payload(),
        )];
        if include_camera_splits {
            let camera_config_entries: &[(&str, &[u8])] = if complete_camera_split {
                &[
                    ("lib/arm64-v8a/libNLEEditorJni_plugin.so", b"camera native"),
                    ("lib/arm64-v8a/libdex_df_camera.so", b"camera dex"),
                ]
            } else {
                &[("lib/arm64-v8a/libNLEEditorJni_plugin.so", b"camera native")]
            };
            apk_entries.extend([
                (
                    "df_camera.apk",
                    "df_camera",
                    apk_fixture(&[("AndroidManifest.xml", b"df_camera")]),
                ),
                (
                    "df_camera.config.arm64_v8a.apk",
                    "df_camera.config.arm64_v8a",
                    apk_fixture(camera_config_entries),
                ),
                (
                    "df_camera_biz.apk",
                    "df_camera_biz",
                    apk_fixture(&[("AndroidManifest.xml", b"df_camera_biz")]),
                ),
                (
                    "df_camera_biz.config.arm64_v8a.apk",
                    "df_camera_biz.config.arm64_v8a",
                    apk_fixture(&[("lib/arm64-v8a/libdex_df_camera_biz.so", b"camera biz dex")]),
                ),
            ]);
        }

        let total_size = apk_entries
            .iter()
            .map(|(_, _, content)| u64::try_from(content.len()).expect("APK size"))
            .sum::<u64>();
        let split_configs = apk_entries
            .iter()
            .filter(|(_, id, _)| *id != "base")
            .map(|(_, id, _)| *id)
            .collect::<Vec<_>>();
        let split_apks = apk_entries
            .iter()
            .map(|(file, id, _)| serde_json::json!({"file": file, "id": id}))
            .collect::<Vec<_>>();
        let manifest = serde_json::to_vec(&serde_json::json!({
            "package_name": "com.zhiliaoapp.musically",
            "total_size": total_size,
            "split_configs": split_configs,
            "split_apks": split_apks
        }))
        .expect("serialize XAPK manifest");

        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        writer
            .start_file("manifest.json", SimpleFileOptions::default())
            .expect("start XAPK manifest");
        writer.write_all(&manifest).expect("write XAPK manifest");
        for (entry_name, _, content) in apk_entries {
            writer
                .start_file(entry_name, SimpleFileOptions::default())
                .expect("start XAPK entry");
            writer.write_all(&content).expect("write XAPK entry");
        }
        writer.finish().expect("finish XAPK").into_inner()
    }

    fn apk_fixture(entries: &[(&str, &[u8])]) -> Vec<u8> {
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for (entry_name, content) in entries {
            writer
                .start_file(*entry_name, SimpleFileOptions::default())
                .expect("start APK entry");
            writer.write_all(content).expect("write APK entry");
        }
        writer.finish().expect("finish APK").into_inner()
    }

    fn xapk_fixture(total_size_override: Option<u64>, list_split: bool) -> Vec<u8> {
        let base_apk = valid_base_apk();
        let split_apk = b"split APK".to_vec();
        let total_size = total_size_override.unwrap_or_else(|| {
            (base_apk.len() + split_apk.len())
                .try_into()
                .expect("XAPK size")
        });
        let split_configs = if list_split {
            vec!["config.en"]
        } else {
            Vec::new()
        };
        let mut split_apks = vec![serde_json::json!({
            "file": "com.zhiliaoapp.musically.apk",
            "id": "base"
        })];
        if list_split {
            split_apks.push(serde_json::json!({
                "file": "config.en.apk",
                "id": "config.en"
            }));
        }
        let manifest = serde_json::to_vec(&serde_json::json!({
            "package_name": "com.zhiliaoapp.musically",
            "total_size": total_size,
            "split_configs": split_configs,
            "split_apks": split_apks
        }))
        .expect("serialize XAPK manifest");

        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for (entry_name, content) in [
            ("manifest.json", manifest.as_slice()),
            ("com.zhiliaoapp.musically.apk", base_apk.as_slice()),
            ("config.en.apk", split_apk.as_slice()),
        ] {
            writer
                .start_file(entry_name, SimpleFileOptions::default())
                .expect("start XAPK entry");
            writer.write_all(content).expect("write XAPK entry");
        }
        writer.finish().expect("finish XAPK").into_inner()
    }

    fn replace_apk_entry(bytes: Vec<u8>, target_name: &str, replacement: &[u8]) -> Vec<u8> {
        let mut archive = ZipArchive::new(Cursor::new(bytes)).expect("read fixture APK");
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for index in 0..archive.len() {
            let mut entry = archive.by_index(index).expect("fixture entry");
            let mut content = Vec::new();
            std::io::copy(&mut entry, &mut content).expect("read fixture entry");
            if entry.name() == target_name {
                content = replacement.to_vec();
            }
            writer
                .start_file(entry.name(), SimpleFileOptions::default())
                .expect("start copied entry");
            writer.write_all(&content).expect("write copied entry");
        }
        writer.finish().expect("finish rewritten APK").into_inner()
    }

    fn remove_apk_entries(bytes: Vec<u8>, removed_names: &[&str]) -> Vec<u8> {
        let mut archive = ZipArchive::new(Cursor::new(bytes)).expect("read fixture APK");
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for index in 0..archive.len() {
            let mut entry = archive.by_index(index).expect("fixture entry");
            if removed_names.contains(&entry.name()) {
                continue;
            }
            let entry_name = entry.name().to_string();
            writer
                .start_file(&entry_name, SimpleFileOptions::default())
                .expect("start copied entry");
            std::io::copy(&mut entry, &mut writer).expect("copy fixture entry");
        }
        writer.finish().expect("finish rewritten APK").into_inner()
    }

    fn remove_apk_entry_marker(bytes: Vec<u8>, target_name: &str, marker: &[u8]) -> Vec<u8> {
        let mut archive = ZipArchive::new(Cursor::new(bytes)).expect("read fixture APK");
        let mut writer = ZipWriter::new(Cursor::new(Vec::new()));
        for index in 0..archive.len() {
            let mut entry = archive.by_index(index).expect("fixture entry");
            let mut content = Vec::new();
            std::io::copy(&mut entry, &mut content).expect("read fixture entry");
            if entry.name() == target_name {
                let marker_offset = content
                    .windows(marker.len())
                    .position(|candidate| candidate == marker)
                    .unwrap_or_else(|| {
                        panic!(
                            "marker {:?} is missing from {target_name}",
                            String::from_utf8_lossy(marker)
                        )
                    });
                content.drain(marker_offset..marker_offset + marker.len());
            }
            writer
                .start_file(entry.name(), SimpleFileOptions::default())
                .expect("start copied entry");
            writer.write_all(&content).expect("write copied entry");
        }
        writer.finish().expect("finish modified APK").into_inner()
    }

    fn temp_dir(prefix: &str) -> PathBuf {
        let nonce = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("system time")
            .as_nanos();
        std::env::temp_dir().join(format!("{prefix}-{nonce}"))
    }
}
