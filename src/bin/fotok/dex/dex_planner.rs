use std::fs::File;
use std::io::Read;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};
use serde::{Deserialize, Serialize};
use zip::ZipArchive;

use crate::class_profile::{STICKER_SHEET_47, STICKER_SHEET_48, STICKER_SHEET_4842, classes};
use crate::dex::dex_patcher::has_region_invokes;

const PLANNER_VERSION: u32 = 1;
const COMMENT_STICKER_QUICK_SAVE_CLASS_MARKER: &[u8] =
    b"Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;";
const COMMENT_STICKER_QUICK_SAVE_FIELD_MARKER: &[u8] = b"stickerQuickSave";
const COMMENT_STICKER_LONG_PRESS_MARKER: &[u8] = b"CommentLongPressFragment$loadLongPressItems$2";
const COMMENT_STICKER_POPUP_MARKER: &[u8] = b"CommentImageComponent$onStickerLongPress$1$1$1";
const COMMENT_STICKER_UNSAVE_ACTION_MARKER: &[u8] = b"unsave_sticker";
const IM_MESSAGE_CLASS_MARKER: &[u8] = b"LX/0BVO;";
const OFFLINE_COUNT_CLASS_MARKER: &[u8] = b"LX/09zC;";
const OFFLINE_COUNT_INITIALIZER_MARKER: &[u8] = b"LX/18dC;";
const OFFLINE_ENUM_CLASS_MARKER: &[u8] = b"LX/0dh8;";
const OFFLINE_ENUM_VALUE_MARKER: &[u8] = b"DOWNLOAD_480_VIDEOS";
const MEDIA_DOWNLOAD_PANEL_MARKER: &[u8] = b"panel_download_bar";
const MEDIA_DOWNLOAD_ACTION_MARKER: &[u8] = b"LX/0IFn;";
const MEDIA_DOWNLOAD_LONG_PRESS_MARKER: &[u8] = b"long_press_download";
const PRIVACY_TYPING_HOST_MARKER: &[u8] =
    b"Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer;";
const PRIVACY_ACTIVITY_HOST_MARKER: &[u8] = b"LX/0COr;";
const PRIVACY_READ_BATCH_HOST_MARKER: &[u8] = b"LX/1ISH;";
const PRIVACY_READ_SINGLE_HOST_MARKER: &[u8] = b"LX/0C2J;";
const PRIVACY_STORY_VIEW_HOST_MARKER: &[u8] = b"LX/07e2;";
const PRIVACY_PROFILE_VIEW_HOST_MARKER: &[u8] =
    b"com/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;";
const SCREEN_CAPTURE_API_MARKER: &[u8] = b"registerScreenCaptureCallback";
const SCREEN_CAPTURE_CLEAR_MODE_MARKER: &[u8] = b"[onDisplayAdded]";
const LONG_PRESS_SPEED_ENABLE_MARKER: &[u8] = b"long_press_speed_up_enable";
const LONG_PRESS_SPEED_LOCK_MARKER: &[u8] = b"long_press_speed_up_lock";
const EXTERNAL_LINK_MARKERS: &[&[u8]] = &[
    b"ShareExtService;",
    b"Lcom/ss/android/ugc/aweme/share/improve/pkg/UserSharePackage;",
    b"Context_startActivity_1",
    b"external_website_security_pop_up_window_show",
    b"SparkContextContainerId",
];
const DM_STICKER_RENDERER_MARKER: &[u8] = b"typingRecommendStickerAnalytics";

const SETTINGS_MARKERS: &[&[u8]] = &[
    b"com/ss/android/ugc/aweme/setting/page/AboutPage;",
    b"com/ss/android/ugc/aweme/setting/page/about/AboutPage;",
    b"com/ss/android/ugc/aweme/setting/page/SettingsNewVersionActivityArgs;",
    b"com/ss/android/ugc/aweme/setting/ui/SettingsNewVersionActivityArgs;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsComposeRvmpFragment;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsComposeRvmpViewModel;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsRvmpComposeViewModel;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseCellSettingsVM;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/BaseGroupSettingsVM;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/account/AccountGroupVM;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/AboutCellVM;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;",
    b"com/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/SupportCellVM;",
    b"OpenDebugCellState(eventSink=",
    b"com/bytedance/tux/drawable/TuxIconDrawable;",
    b"LX/0lFx;",
    b"LX/0lHM;",
    b"LX/0l6l;",
    b"LX/1Mn9;",
];

const WATERMARK_MARKERS: &[&[u8]] = &[
    b"[tiktok_logo]",
    b"getDownloadAddr",
    b"getDownloadWithoutWatermark",
    b"enableSaveOwnVideoWithoutWatermask",
    b"getOwnerWatermarkImage",
    b"getUserWatermarkImage",
    b"addWaterMarkToImage",
    b"addAITextImageWaterMarkToImage",
    b"addAiChatWaterMarkToImage",
];

/// Byte markers for smali-only FoTok hooks that are not covered by settings,
/// watermark, or region-invoke heuristics.
const FOTOK_HOOK_MARKERS: &[&[u8]] = &[
    b"/info/assemble/ProfileHeaderInfoComponentV2;",
    b"/userinfo/container/ProfileHeaderAccountInfoComponent;",
    b"setDiggAnimationListener",
    b"Lcom/ss/android/ugc/feed/platform/panel/clearmode/ClearModePanelComponent;",
    b"LX/0FDU;",
    b"LX/0ICi;",
    b"Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;",
    b"isLockedWheeBubble",
    b"screenBrightness",
    b"changeBackground isDark: ",
    b"Lcom/ss/android/ugc/aweme/music/v2/MusicDetailFragment;",
    b"Lcom/ss/android/ugc/aweme/prop/fragment/StickerPropDetailRootFragment;",
    b"Lcom/ss/android/ugc/aweme/prop/fragment/StickerPropDetailFragment;",
    b"Lcom/ss/android/vesdk/VECameraSettings;",
    b"TECameraModeBase",
    b"UploadStageTemplateCompileConfigProcessor",
    b"Lcom/ss/android/ugc/awemepushlib/manager/MessageShowHandler;",
    b"com/ss/android/ugc/aweme/app/host/AwemeHostApplication;",
    b"com/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;",
    b"com/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListSingleChatVH;",
    b"com/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/chatlistvo/ChatListIMBaseVH;",
    b"com/ss/android/ugc/aweme/im/sdk/chatdetail/refactor/assem/ChatTextAssem;",
    b"com/ss/android/ugc/aweme/im/core/chatlist/impl/engine/ChatListEngine;",
    b"com/ss/android/ugc/aweme/inbox/v2/InboxFragmentV2;",
    b"com/ss/android/ugc/aweme/feed/assem/tikbot/TakoTrigger;",
    b"com/ss/android/ugc/aweme/feed/assem/tikbot/TakoTriggerRoof;",
    b"com/ss/android/ugc/aweme/feed/assem/digg/VideoDiggAssem;",
    b"#FF4B80",
    b"com/ss/android/ugc/aweme/feed/assem/avatar/FeedAvatarDefaultAssem;",
    b"LX/0IDY;",
    b"LX/0Icx;",
    b"setCountDotText",
    b"LX/0Hno;",
    b"LX/0FQy;",
    b"com/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;",
    b"com/ss/android/ugc/aweme/feed/assem/videoauthorinfo/VideoAuthorInfoVM;",
    b"com/ss/android/ugc/aweme/feed/favorite/VideoFavoriteVM;",
    b"com/ss/android/ugc/aweme/api/brand/likeeffect/LikeEffectServiceImpl;",
    b"com/ss/android/ugc/aweme/story/streaks/StoryStreaksServiceImpl;",
    b"com/ss/android/ugc/aweme/im/sdk/chat/ui/gif/StoreStickerCardReusedUISlot;",
    b"com/ss/android/ugc/aweme/im/sdk/common/controller/block/BlockUserController;",
    b"com/ss/android/ugc/aweme/comment/model/CommentItemList;",
    b"com/ss/android/ugc/aweme/comment/model/CommentImageStruct;",
    b"com/ss/android/ugc/aweme/commentv2/commentlist/powercell/BaseCommentCell;",
    b"Lorg/chromium/CronetClient;",
    b"LX/0CCO;",
    b"LX/03DT;",
    b"LX/0CCO;",
    b"LX/0lHO;",
    b"LX/1Dnz;",
    b"LX/0Bfh;",
    b"LX/0eVV;",
    b"LX/0Bcu;",
    b"LX/0hSD;",
    b"LX/0Bgn;",
    b"LX/0IQM;",
    b"LX/0IQO;",
    b"LX/035h;",
    b"LX/0oN4;",
    b"LX/0oDR;",
    b"LX/0wJj;",
    b"LX/03Pz;",
    b"LX/0xyo;",
    IM_MESSAGE_CLASS_MARKER,
    DM_STICKER_RENDERER_MARKER,
    b"com/ss/android/ugc/aweme/inbox/widget/multi/InboxEntrancePod;",
    b"com/ss/android/ugc/aweme/im/chatroom/input/components/sendbtn/SendButtonAssemV2;",
];

#[derive(Debug)]
pub struct PlanApkDexRequest {
    pub apk: PathBuf,
    pub out: PathBuf,
}

#[derive(Debug, Serialize, Deserialize)]
pub struct DexPlan {
    pub version: u32,
    pub apk: String,
    pub dex_entries: Vec<DexEntryPlan>,
}

#[derive(Debug, Serialize, Deserialize)]
pub struct DexEntryPlan {
    pub entry: String,
    pub planned: bool,
    pub signals: Vec<String>,
}

pub fn plan_apk_dex(request: PlanApkDexRequest) -> Result<DexPlan> {
    if !request.apk.is_file() {
        bail!("APK does not exist: {}", request.apk.display());
    }
    let plan = scan_apk(&request.apk)?;
    let json = serde_json::to_string_pretty(&plan)?;
    if let Some(parent) = request.out.parent() {
        std::fs::create_dir_all(parent)
            .with_context(|| format!("create dex plan dir {}", parent.display()))?;
    }
    std::fs::write(&request.out, json)
        .with_context(|| format!("write dex plan {}", request.out.display()))?;
    Ok(plan)
}

pub fn read_plan(path: &Path) -> Result<DexPlan> {
    let json = std::fs::read_to_string(path)
        .with_context(|| format!("read dex plan {}", path.display()))?;
    serde_json::from_str(&json).with_context(|| format!("parse dex plan {}", path.display()))
}

fn scan_apk(apk: &Path) -> Result<DexPlan> {
    let input = File::open(apk).with_context(|| format!("open APK {}", apk.display()))?;
    let mut archive = ZipArchive::new(input).context("read APK as zip archive")?;
    let mut dex_entries = Vec::new();

    for index in 0..archive.len() {
        let mut entry = archive.by_index(index)?;
        let entry_name = entry.name().to_string();
        if !is_classes_dex_entry(&entry_name) {
            continue;
        }

        let mut bytes = Vec::new();
        entry
            .read_to_end(&mut bytes)
            .with_context(|| format!("read {entry_name}"))?;
        let signals = collect_signals(&bytes);
        dex_entries.push(DexEntryPlan {
            entry: entry_name,
            planned: !signals.is_empty(),
            signals,
        });
    }

    dex_entries.sort_by_key(|entry| dex_sort_key(&entry.entry));
    Ok(DexPlan {
        version: PLANNER_VERSION,
        apk: apk
            .file_name()
            .and_then(|name| name.to_str())
            .unwrap_or_default()
            .to_string(),
        dex_entries,
    })
}

fn collect_signals(bytes: &[u8]) -> Vec<String> {
    let mut signals = Vec::new();
    if contains_any(bytes, SETTINGS_MARKERS) {
        signals.push("settings".to_string());
    }
    if contains_any(bytes, WATERMARK_MARKERS) {
        signals.push("watermark".to_string());
    }
    if has_region_invokes(bytes).unwrap_or(false) {
        signals.push("region-invoke".to_string());
    }
    if contains(bytes, b"LX/1Mn9;")
        && contains(bytes, b"Ljava/util/List;->add(Ljava/lang/Object;)Z")
    {
        signals.push("settings-list-add".to_string());
    }
    if contains(bytes, COMMENT_STICKER_QUICK_SAVE_CLASS_MARKER)
        && contains(bytes, COMMENT_STICKER_QUICK_SAVE_FIELD_MARKER)
    {
        signals.push("comment-sticker-quick-save".to_string());
    }
    if contains(bytes, COMMENT_STICKER_POPUP_MARKER)
        || contains(bytes, b"/im/sticker/api/model/GetStickerResp;")
        || contains(bytes, b"/im/sticker/api/model/GetStickerFavoritesResp;")
        || contains(
            bytes,
            b"/im/sticker/api/model/PopularStickerListResponseV2;",
        )
        || contains(
            bytes,
            b"/im/sticker/api/model/PhotoCommentStickerOnVideoResponse;",
        )
        || contains(bytes, b"/im/sticker/api/model/GetStickerSetsResp;")
        || (contains(bytes, COMMENT_STICKER_LONG_PRESS_MARKER)
            && contains(bytes, COMMENT_STICKER_UNSAVE_ACTION_MARKER))
        || [STICKER_SHEET_47, STICKER_SHEET_48, STICKER_SHEET_4842]
            .iter()
            .any(|(class, payload)| {
                contains(bytes, class.as_bytes()) && contains(bytes, payload.as_bytes())
            })
    {
        signals.push("comment-sticker-download".to_string());
    }
    if (contains(bytes, OFFLINE_COUNT_CLASS_MARKER)
        && contains(bytes, OFFLINE_COUNT_INITIALIZER_MARKER))
        || (contains(bytes, OFFLINE_ENUM_CLASS_MARKER)
            && contains(bytes, OFFLINE_ENUM_VALUE_MARKER))
    {
        signals.push("offline-limits".to_string());
    }
    if contains(bytes, MEDIA_DOWNLOAD_PANEL_MARKER)
        && contains(bytes, MEDIA_DOWNLOAD_ACTION_MARKER)
        && contains(bytes, MEDIA_DOWNLOAD_LONG_PRESS_MARKER)
    {
        signals.push("media-download-actions".to_string());
    }
    if contains(bytes, PRIVACY_TYPING_HOST_MARKER)
        || contains(bytes, PRIVACY_ACTIVITY_HOST_MARKER)
        || [
            b"LX/0H2t;".as_slice(),
            b"LX/0JDF;",
            b"LX/0mlG;",
            b"Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;",
        ]
        .iter()
        .any(|marker| contains(bytes, marker))
    {
        signals.push("privacy-controls".to_string());
    }
    if (contains(bytes, PRIVACY_READ_SINGLE_HOST_MARKER)
        && contains(bytes, PRIVACY_READ_BATCH_HOST_MARKER))
        || [b"LX/0GLU;".as_slice(), b"LX/0mQT;", b"LX/0NgJ;"]
            .iter()
            .any(|marker| contains(bytes, marker))
    {
        signals.push("privacy-read-receipts".to_string());
    }
    if contains(bytes, PRIVACY_STORY_VIEW_HOST_MARKER)
        || contains(bytes, b"Lcom/ss/android/ugc/aweme/story/api/StoryApi;")
    {
        signals.push("privacy-story-views".to_string());
    }
    if contains(bytes, PRIVACY_PROFILE_VIEW_HOST_MARKER) {
        signals.push("privacy-profile-views".to_string());
    }
    if contains(bytes, SCREEN_CAPTURE_API_MARKER)
        || contains(bytes, SCREEN_CAPTURE_CLEAR_MODE_MARKER)
    {
        signals.push("screen-capture-detection".to_string());
    }
    if contains(bytes, LONG_PRESS_SPEED_ENABLE_MARKER)
        || contains(bytes, LONG_PRESS_SPEED_LOCK_MARKER)
    {
        signals.push("long-press-speed-lock".to_string());
    }
    let profile = classes();
    if contains(bytes, &profile.feed_panel.as_bytes()[1..])
        || contains(bytes, &profile.player.as_bytes()[1..])
        || contains(bytes, b"swipe_up_lock_persist")
    {
        signals.push("playback-speed".to_string());
    }
    if contains_any(bytes, EXTERNAL_LINK_MARKERS) {
        signals.push("external-links".to_string());
    }
    let profile_hook_hosts = [
        profile.like_drawable.as_bytes(),
        profile.comment_like.as_bytes(),
        profile.compact_comment_like.as_bytes(),
        profile.photo_comment_like.as_bytes(),
        profile.resolve("Ls8;").as_bytes(),
    ];
    if contains_any(bytes, FOTOK_HOOK_MARKERS)
        || profile
            .photo_comment_like_v2
            .as_ref()
            .is_some_and(|host| contains_any(bytes, &[host.as_bytes()]))
        || contains_any(bytes, &profile_hook_hosts)
        || crate::class_profile::hook_classes()
            .values()
            .any(|name| contains(bytes, name.as_bytes()))
    {
        signals.push("fotok-hooks".to_string());
    }
    signals
}

fn contains_any(bytes: &[u8], markers: &[&[u8]]) -> bool {
    markers.iter().any(|marker| contains(bytes, marker))
}

fn contains(bytes: &[u8], needle: &[u8]) -> bool {
    memchr::memmem::find(bytes, needle).is_some()
}

pub(super) fn is_classes_dex_entry(entry: &str) -> bool {
    if !entry.starts_with("classes") || !entry.ends_with(".dex") {
        return false;
    }
    let suffix = &entry["classes".len()..entry.len() - ".dex".len()];
    suffix.is_empty() || suffix.chars().all(|ch| ch.is_ascii_digit())
}

fn dex_sort_key(entry: &str) -> u32 {
    let suffix = &entry["classes".len()..entry.len() - ".dex".len()];
    if suffix.is_empty() {
        1
    } else {
        suffix.parse().unwrap_or(u32::MAX)
    }
}

#[cfg(test)]
mod tests {
    use super::{collect_signals, dex_sort_key, is_classes_dex_entry};

    #[test]
    fn classes_dex_entries_are_detected_and_sorted() {
        assert!(is_classes_dex_entry("classes.dex"));
        assert!(is_classes_dex_entry("classes12.dex"));
        assert!(!is_classes_dex_entry("nested/classes.dex"));
        assert!(!is_classes_dex_entry("classesA.dex"));
        assert_eq!(dex_sort_key("classes.dex"), 1);
        assert_eq!(dex_sort_key("classes12.dex"), 12);
    }

    #[test]
    fn scan_signals_match_build_script_marker_groups() {
        let signals = collect_signals(
            b"getSimCountryIso com/ss/android/ugc/aweme/setting/ui/rvmpcompose/SettingsComposeRvmpFragment;",
        );
        assert!(signals.contains(&"settings".to_string()));
        assert!(!signals.contains(&"region-invoke".to_string()));
    }

    #[test]
    fn scan_signals_include_fotok_hook_markers() {
        let signals = collect_signals(
            b"com/ss/android/ugc/aweme/im/chatlist/impl/ui/viewholder/v2/SessionListBaseVH;",
        );
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_include_inner_push_resource_hosts() {
        for descriptor in [b"LX/0FDU;".as_slice(), b"LX/0ICi;".as_slice()] {
            assert!(collect_signals(descriptor).contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_comment_photo_saver() {
        let signals = collect_signals(b"[tiktok_logo]");

        assert!(signals.contains(&"watermark".to_string()));
    }

    #[test]
    fn scan_signals_include_dm_sticker_renderer() {
        let signals = collect_signals(b"typingRecommendStickerAnalytics");
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_include_feed_count_view_models() {
        for descriptor in [
            b"com/ss/android/ugc/aweme/feed/assem/digg/VideoDiggVM;".as_slice(),
            b"com/ss/android/ugc/aweme/feed/favorite/VideoFavoriteVM;".as_slice(),
        ] {
            let signals = collect_signals(descriptor);
            assert!(signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_current_ws_logger_host() {
        let signals = collect_signals(b"LX/03Pz;");
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_include_current_media_download_hosts() {
        let signals = collect_signals(b"panel_download_bar LX/0IFn; long_press_download");
        assert!(signals.contains(&"media-download-actions".to_string()));
    }

    #[test]
    fn scan_signals_include_privacy_hosts_independently() {
        let current_hosts = collect_signals(
            b"Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer; \
LX/0COr;",
        );
        let typing_only = collect_signals(
            b"Lcom/ss/android/ugc/aweme/im/typingindicator/timer/TypingStatusSenderTimer;",
        );
        let activity_only = collect_signals(b"LX/0COr;");
        let legacy_hosts = collect_signals(
            b"Lcom/ss/android/ugc/aweme/im/typingindicator/TypingStatusSender; LX/0c6O;",
        );

        assert!(current_hosts.contains(&"privacy-controls".to_string()));
        assert!(typing_only.contains(&"privacy-controls".to_string()));
        assert!(activity_only.contains(&"privacy-controls".to_string()));
        assert!(!legacy_hosts.contains(&"privacy-controls".to_string()));
    }

    #[test]
    fn scan_signals_include_only_colocated_read_receipt_hosts() {
        let current_hosts = collect_signals(b"LX/1ISH; LX/0C2J;");
        let single_only = collect_signals(b"LX/0C2J;");
        let batch_only = collect_signals(b"LX/1ISH;");

        assert!(current_hosts.contains(&"privacy-read-receipts".to_string()));
        assert!(!single_only.contains(&"privacy-read-receipts".to_string()));
        assert!(!batch_only.contains(&"privacy-read-receipts".to_string()));
    }

    #[test]
    fn scan_signals_include_separate_privacy_hosts_in_48_0_4() {
        for descriptor in [
            "LX/0H2t;",
            "LX/0JDF;",
            "LX/0mlG;",
            "Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;",
        ] {
            assert!(
                collect_signals(descriptor.as_bytes()).contains(&"privacy-controls".to_string())
            );
        }
        for descriptor in ["LX/0GLU;", "LX/0mQT;", "LX/0NgJ;"] {
            assert!(
                collect_signals(descriptor.as_bytes())
                    .contains(&"privacy-read-receipts".to_string())
            );
        }
    }

    #[test]
    fn scan_signals_include_stealth_view_hosts_independently() {
        let story = collect_signals(b"LX/07e2;");
        let profile = collect_signals(
            b"com/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;",
        );

        assert!(story.contains(&"privacy-story-views".to_string()));
        assert!(!story.contains(&"privacy-profile-views".to_string()));
        assert!(profile.contains(&"privacy-profile-views".to_string()));
        assert!(!profile.contains(&"privacy-story-views".to_string()));
        assert!(
            collect_signals(b"Lcom/ss/android/ugc/aweme/story/api/StoryApi;")
                .contains(&"privacy-story-views".to_string())
        );
    }

    #[test]
    fn scan_signals_include_screen_capture_detection_hosts() {
        for marker in [
            b"registerScreenCaptureCallback".as_slice(),
            b"[onDisplayAdded]".as_slice(),
        ] {
            let signals = collect_signals(marker);
            assert!(signals.contains(&"screen-capture-detection".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_long_press_speed_lock_hosts() {
        for marker in [
            b"long_press_speed_up_enable".as_slice(),
            b"long_press_speed_up_lock".as_slice(),
        ] {
            let signals = collect_signals(marker);
            assert!(signals.contains(&"long-press-speed-lock".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_playback_speed_hosts() {
        for marker in [
            b"com/ss/android/ugc/aweme/feed/panel/BaseListFragmentPanel;".as_slice(),
            b"com/ss/android/ugc/aweme/feed/controller/PlayerController;".as_slice(),
            b"swipe_up_lock_persist".as_slice(),
        ] {
            let signals = collect_signals(marker);
            assert!(signals.contains(&"playback-speed".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_external_link_hosts() {
        for marker in [
            b"Context_startActivity_1".as_slice(),
            b"external_website_security_pop_up_window_show".as_slice(),
            b"SparkContextContainerId".as_slice(),
        ] {
            let signals = collect_signals(marker);
            assert!(signals.contains(&"external-links".to_string()));
        }
    }

    #[test]
    fn scan_signals_ignore_legacy_ws_logger_hosts() {
        for descriptor in [b"LX/0w7l;".as_slice(), b"LX/180o;".as_slice()] {
            let signals = collect_signals(descriptor);
            assert!(!signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_ignore_retired_gecko_hosts() {
        for descriptor in [b"LX/0jvD;".as_slice(), b"LX/152M;".as_slice()] {
            let signals = collect_signals(descriptor);
            assert!(!signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_application_startup_hooks() {
        let signals = collect_signals(b"com/ss/android/ugc/aweme/app/host/AwemeHostApplication;");
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_include_comment_filter_models() {
        let signals = collect_signals(b"com/ss/android/ugc/aweme/comment/model/CommentItemList;");
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_include_current_accent_hosts() {
        for descriptor in [
            b"#FF4B80".as_slice(),
            b"LX/09TD;".as_slice(),
            b"LX/0H5B;".as_slice(),
            b"LX/1KbD;".as_slice(),
            b"Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssem;".as_slice(),
            b"Lcom/ss/android/ugc/aweme/comment/photocomment/CommentInnerDiggAssemV2;".as_slice(),
        ] {
            let signals = collect_signals(descriptor);
            assert!(signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_ignore_legacy_accent_hosts() {
        for descriptor in [
            b"LX/06C8;".as_slice(),
            b"LX/0exD;".as_slice(),
            b"LX/0RIj;".as_slice(),
        ] {
            let signals = collect_signals(descriptor);
            assert!(!signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_current_im_message_model() {
        let signals = collect_signals(b"LX/0BVO;");
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_include_current_rss_models() {
        for descriptor in [
            b"LX/1Dnz;".as_slice(),
            b"LX/0Bfh;".as_slice(),
            b"LX/0Bcu;".as_slice(),
            b"LX/0hSD;".as_slice(),
            b"LX/0Bgn;".as_slice(),
            b"LX/035h;".as_slice(),
        ] {
            let signals = collect_signals(descriptor);
            assert!(signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_current_profile_uid_action_host() {
        let signals = collect_signals(b"Ls8;");
        assert!(signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_ignore_legacy_profile_uid_action_host() {
        let signals = collect_signals(b"Lr8;");
        assert!(!signals.contains(&"fotok-hooks".to_string()));
    }

    #[test]
    fn scan_signals_ignore_reused_legacy_message_models() {
        for descriptor in [b"LX/0fat;".as_slice(), b"LX/0ydV;".as_slice()] {
            let signals = collect_signals(descriptor);
            assert!(!signals.contains(&"fotok-hooks".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_comment_sticker_quick_save_experiment() {
        let signals = collect_signals(
            b"Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp; stickerQuickSave",
        );

        assert!(signals.contains(&"comment-sticker-quick-save".to_string()));
    }

    #[test]
    fn scan_signals_include_comment_sticker_download_host() {
        let signals = collect_signals(
            b"CommentLongPressFragment$loadLongPressItems$2 save_sticker unsave_sticker",
        );

        assert!(signals.contains(&"comment-sticker-download".to_string()));
    }

    #[test]
    fn scan_signals_include_comment_sticker_download_quick_popup_host() {
        let signals = collect_signals(b"CommentImageComponent$onStickerLongPress$1$1$1");

        assert!(signals.contains(&"comment-sticker-download".to_string()));
    }

    #[test]
    fn scan_signals_include_sticker_sheet_download_host() {
        for markers in [b"LX/1DNw; LX/1DNv;", b"LX/17Ot; LX/17Oy;"] {
            let signals = collect_signals(markers);
            assert!(signals.contains(&"comment-sticker-download".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_offline_limit_hosts() {
        for markers in [
            b"LX/09zC; LX/18dC;".as_slice(),
            b"LX/0dh8; DOWNLOAD_480_VIDEOS".as_slice(),
        ] {
            let signals = collect_signals(markers);

            assert!(signals.contains(&"offline-limits".to_string()));
        }
    }

    #[test]
    fn scan_signals_ignore_offline_limit_callers() {
        for marker in [
            b"LX/09zC;".as_slice(),
            b"LX/0dh8;".as_slice(),
            b"DOWNLOAD_480_VIDEOS".as_slice(),
        ] {
            let signals = collect_signals(marker);

            assert!(!signals.contains(&"offline-limits".to_string()));
        }
    }

    #[test]
    fn scan_signals_ignore_incomplete_comment_sticker_download_hosts() {
        for markers in [
            b"CommentLongPressFragment$loadLongPressItems$2 save_sticker".as_slice(),
            b"save_sticker unsave_sticker".as_slice(),
        ] {
            let signals = collect_signals(markers);

            assert!(!signals.contains(&"comment-sticker-download".to_string()));
        }
    }

    #[test]
    fn scan_signals_include_fotok_settings_icon_hosts() {
        for marker in [
            b"OpenDebugCellState(eventSink=".as_slice(),
            b"com/bytedance/tux/drawable/TuxIconDrawable;".as_slice(),
        ] {
            let signals = collect_signals(marker);

            assert!(signals.contains(&"settings".to_string()));
        }
    }

    #[test]
    fn scan_signals_ignore_comment_sticker_quick_save_callers() {
        let signals = collect_signals(
            b"Lcom/ss/android/ugc/aweme/experiment/CommentStickerConsumptionSpecExp;",
        );

        assert!(!signals.contains(&"comment-sticker-quick-save".to_string()));
    }
}
