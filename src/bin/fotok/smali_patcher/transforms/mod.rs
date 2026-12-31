mod appearance;
mod avatar;
mod bubbles;
mod camera;
mod camera_session;
mod comment_images;
mod comments;
mod compatibility;
mod content_controls;
mod downloads;
mod dynamic_colors;
mod external_links;
mod feature_flags;
mod feed;
pub(super) mod feed_date;
mod google_auth;
mod json_actions;
mod message_time;
mod messaging;
mod network;
mod notifications;
mod offline_limits;
mod playback;
mod privacy;
mod profile;
mod regex;
mod resource_safety;
mod rss;
mod screen_capture;
mod settings;
mod share_links;
mod startup;
mod sticker_download;
mod stickers;
mod streak;
mod support;
mod uid;
mod wallpaper;

#[cfg(test)]
mod tests;

use std::borrow::Cow;

use anyhow::{Context, Result};

pub(in crate::smali_patcher) use appearance::*;
pub(in crate::smali_patcher) use avatar::*;
pub(in crate::smali_patcher) use bubbles::*;
pub(in crate::smali_patcher) use camera::*;
pub(in crate::smali_patcher) use comment_images::*;
pub(in crate::smali_patcher) use comments::*;
pub(in crate::smali_patcher) use content_controls::*;
pub(in crate::smali_patcher) use downloads::*;
pub(in crate::smali_patcher) use external_links::*;
pub(in crate::smali_patcher) use feature_flags::*;
pub(in crate::smali_patcher) use feed::*;
pub(in crate::smali_patcher) use google_auth::*;
pub(in crate::smali_patcher) use json_actions::*;
pub(in crate::smali_patcher) use messaging::*;
pub(in crate::smali_patcher) use network::*;
pub(in crate::smali_patcher) use notifications::*;
pub(in crate::smali_patcher) use offline_limits::*;
pub(in crate::smali_patcher) use playback::*;
pub(in crate::smali_patcher) use privacy::*;
pub(in crate::smali_patcher) use profile::*;
pub(in crate::smali_patcher) use resource_safety::*;
pub(in crate::smali_patcher) use rss::*;
pub(in crate::smali_patcher) use screen_capture::*;
pub(in crate::smali_patcher) use settings::*;
pub(in crate::smali_patcher) use startup::*;
pub(in crate::smali_patcher) use sticker_download::*;
pub(in crate::smali_patcher) use stickers::*;
pub(in crate::smali_patcher) use streak::*;
pub(in crate::smali_patcher) use support::*;
pub(in crate::smali_patcher) use uid::*;
pub(in crate::smali_patcher) use wallpaper::*;

const ENABLE_RSS_INBOX_SURFACE_PATCHES: bool = true;

type TransformResult<'a> = Result<(Cow<'a, str>, usize)>;
type PatchFunction = fn(&str) -> TransformResult<'_>;

// A borrowed result retains the entire input. Keep its original owner when chaining rules.
fn chain_patch<'a>(
    (text, count): (Cow<'a, str>, usize),
    next: impl FnOnce(&str) -> TransformResult<'_>,
) -> TransformResult<'a> {
    let (result, added) = next(&text)?;
    let result = match result {
        Cow::Borrowed(_) => text,
        Cow::Owned(changed) => Cow::Owned(changed),
    };
    Ok((result, count + added))
}

pub(crate) struct PatchOutcome {
    pub content: String,
    pub replacements: usize,
    pub applied: Vec<(&'static str, usize)>,
}

trait SmaliTransform {
    fn name(&self) -> &'static str;
    fn apply<'a>(&self, content: &'a str) -> TransformResult<'a>;
}

struct RegexTransform;

impl SmaliTransform for RegexTransform {
    fn name(&self) -> &'static str {
        "baseline regex rules"
    }

    fn apply<'a>(&self, content: &'a str) -> TransformResult<'a> {
        Ok(regex::apply_regex_rules(content))
    }
}

struct FunctionTransform {
    name: &'static str,
    function: PatchFunction,
}

impl FunctionTransform {
    fn new(name: &'static str, function: PatchFunction) -> Self {
        Self { name, function }
    }
}

impl SmaliTransform for FunctionTransform {
    fn name(&self) -> &'static str {
        self.name
    }

    fn apply<'a>(&self, content: &'a str) -> TransformResult<'a> {
        (self.function)(content)
    }
}

pub(crate) struct PatchPipeline {
    transforms: Vec<Box<dyn SmaliTransform>>,
}

impl PatchPipeline {
    pub(crate) fn standard() -> Self {
        let mut transforms: Vec<Box<dyn SmaliTransform>> = vec![
            Box::new(RegexTransform),
            transform(
                "respect system brightness",
                appearance::patch_window_brightness,
            ),
            transform(
                "apply Android wallpaper colors",
                dynamic_colors::patch_fotok_dynamic_colors,
            ),
            transform("remove obsolete stats hooks", remove_obsolete_stats_hooks),
            transform(
                "theme the DM send button",
                messaging::patch_dm_send_button_color,
            ),
            transform("override count getters", patch_fotok_count_getters),
            transform("format zero feed counts", patch_fotok_zero_count_labels),
            transform("add settings entry", patch_fotok_settings_list),
            transform("apply experiment overrides", patch_fotok_ab_overrides),
            transform("show all chat bubbles", patch_fotok_all_bubbles),
            transform(
                "attach avatar download on the avatar activities",
                patch_fotok_avatar_activity,
            ),
            transform(
                "restore own-profile editor navigation",
                patch_fotok_profile_navigation,
            ),
            transform(
                "register native profile statistics",
                profile::patch_profile_stats,
            ),
            transform("select Camera2 for recording", patch_fotok_camera_type),
            transform(
                "submit Camera2 video bursts",
                camera_session::patch_camera_session,
            ),
            transform(
                "apply Camera2 quality to every recorder path",
                patch_fotok_recording_quality,
            ),
            transform("preserve story source quality", camera::patch_story_quality),
            transform(
                "enable hold-and-slide 2x lock",
                patch_fotok_long_press_speed_lock,
            ),
            transform("remember playback speed", patch_fotok_playback_speed),
            transform("keep clear display on swipe", patch_clear_display_lock),
            transform("open external links directly", patch_fotok_external_links),
            transform("use direct share links", share_links::patch),
            transform("extend offline limits", patch_fotok_offline_limits),
            transform(
                "disable save-local watermarks",
                patch_fotok_save_local_watermark_flags,
            ),
            transform("disable watermark ability", patch_fotok_watermark_ability),
            transform(
                "select clean download source",
                patch_fotok_aweme_download_source_selector,
            ),
            transform(
                "add media download actions",
                patch_fotok_media_download_actions,
            ),
            transform("install HTTP logger", patch_fotok_http_logger),
            transform(
                "select original comment image",
                patch_fotok_comment_image_crop_url,
            ),
            transform(
                "remove comment image text overlay",
                patch_fotok_comment_image_text_bitmap_overlay,
            ),
            transform(
                "disable comment image watermark",
                patch_fotok_comment_photo_saver_watermark,
            ),
            transform("install WebSocket logger", patch_fotok_ws_logger),
            transform("install privacy guards", patch_fotok_privacy_guards),
            transform(
                "disable screen capture detection",
                patch_fotok_screen_capture_detection,
            ),
            transform("apply Google login fix", patch_fotok_google_login),
            transform(
                "guard missing inner-push string",
                patch_fotok_missing_inner_push_string,
            ),
        ];

        if ENABLE_RSS_INBOX_SURFACE_PATCHES {
            transforms.extend([
                transform(
                    "add RSS fallback conversations",
                    patch_fotok_rss_fallback_conversation_list,
                ),
                transform("add RSS sessions", patch_fotok_rss_session_list),
                transform("add RSS session snapshot", patch_fotok_rss_session_snapshot),
                transform(
                    "install RSS inbox bridge",
                    patch_fotok_rss_common_inbox_bridge,
                ),
                transform("attach RSS inbox row", patch_fotok_rss_inbox_fragment_view),
            ]);
        }

        transforms.extend([
            transform("add FoTok support menu", patch_fotok_compose_support_menu),
            transform("enable group chats", patch_fotok_group_chat_visibility),
            transform(
                "restore block-user toast",
                patch_missing_block_user_toast_strings,
            ),
            transform(
                "add FoTok Compose version footer",
                patch_fotok_compose_version_footer,
            ),
            transform("filter comment lists", patch_fotok_comment_item_lists),
            transform("format comment timestamps", patch_fotok_comment_timestamps),
            transform("filter feed lists", patch_fotok_feed_aweme_lists),
            transform("show publication date in For You", feed_date::patch),
            transform(
                "hide popular search queries",
                patch_fotok_popular_search_queries,
            ),
            transform(
                "hide typing sticker suggestions",
                patch_fotok_sticker_suggestions,
            ),
            transform(
                "filter notification likes",
                patch_fotok_notification_like_lists,
            ),
            transform(
                "tint like-state drawables",
                patch_fotok_like_state_drawables,
            ),
            transform("tint comment-like widget", patch_fotok_comment_like_widget),
            transform(
                "remove clipboard attribution",
                patch_fotok_comment_clipboard_attribution,
            ),
            transform("tint inbox and follow badges", patch_fotok_badge_colors),
            transform("tint like animation", patch_fotok_like_lottie_animation),
            transform(
                "add profile UID action",
                patch_fotok_profile_uid_copy_action,
            ),
            transform("add chat UID title", patch_fotok_chat_detail_copy_uid_title),
            transform(
                "remove streak loading dialog",
                patch_story_streak_loading_dialog,
            ),
            transform(
                "forward streak parameters",
                patch_open_edit_page_handler_streak_params,
            ),
            transform("disable Tako feed icon", patch_fotok_tako_feed_icon),
            transform("start RSS scheduler", patch_fotok_rss_scheduler_start),
            transform("bind streak session", patch_fotok_streak_session_bind),
            transform(
                "register RSS fake messages",
                patch_fotok_rss_fake_message_registry,
            ),
            transform(
                "show RSS fake messages",
                patch_fotok_rss_fake_message_model_visible_list,
            ),
            transform("add native JSON actions", patch_fotok_native_json_actions),
            transform(
                "capture message media info",
                patch_fotok_message_media_info_capture,
            ),
            transform("display message time", message_time::patch_message_time),
            transform("capture message JSON", patch_fotok_message_json_capture),
            transform(
                "restore recalled direct messages",
                patch_fotok_deleted_message_recall_row,
            ),
            transform(
                "enable sticker quick save",
                patch_fotok_comment_sticker_quick_save,
            ),
            transform(
                "add sticker download action",
                patch_fotok_comment_sticker_download,
            ),
            transform(
                "bypass sticker moderation",
                patch_fotok_sticker_moderation_bypass,
            ),
            transform(
                "add unified sticker sheet download",
                patch_fotok_unified_sticker_sheet_download,
            ),
            transform("add FoTok version footer", patch_fotok_version_footer),
        ]);

        Self { transforms }
    }

    /// Transforms for TikTok's dynamic feature DEX files, which only need their
    /// own hooks and must not receive base-APK rewrites.
    pub(crate) fn dynamic_feature() -> Self {
        Self {
            transforms: vec![
                transform(
                    "add sticker download action",
                    patch_fotok_comment_sticker_download,
                ),
                transform("show all chat bubbles", patch_fotok_all_bubbles),
                transform(
                    "respect system brightness",
                    appearance::patch_window_brightness,
                ),
                transform(
                    "apply Android wallpaper colors",
                    dynamic_colors::patch_fotok_dynamic_colors,
                ),
                transform("install privacy guards", patch_fotok_privacy_guards),
                transform(
                    "add unified sticker sheet download",
                    patch_fotok_unified_sticker_sheet_download,
                ),
                transform(
                    "log wallpaper album permission verdicts",
                    patch_fotok_wallpaper_diagnostics,
                ),
            ],
        }
    }

    pub(crate) fn names(&self) -> impl Iterator<Item = &'static str> + '_ {
        self.transforms.iter().map(|transform| transform.name())
    }

    pub(crate) fn apply(&self, content: &str) -> Result<PatchOutcome> {
        let mut patched_content = content.to_owned();
        let mut replacements = 0;
        let mut applied = Vec::new();

        let mut legacy = false;
        for transform in &self.transforms {
            let needs_legacy = compatibility::uses_legacy(transform.name());
            if needs_legacy != legacy {
                patched_content = if needs_legacy {
                    compatibility::normalize(&patched_content)
                } else {
                    compatibility::restore(&patched_content)
                };
                legacy = needs_legacy;
            }
            let (candidate, transform_replacements) = transform
                .apply(&patched_content)
                .with_context(|| format!("apply {}", transform.name()))?;
            if transform_replacements == 0 {
                continue;
            }
            patched_content = candidate.into_owned();
            replacements += transform_replacements;
            applied.push((transform.name(), transform_replacements));
        }

        if legacy {
            patched_content = compatibility::restore(&patched_content);
        }
        Ok(PatchOutcome {
            content: patched_content,
            replacements,
            applied,
        })
    }
}

fn transform(name: &'static str, function: PatchFunction) -> Box<dyn SmaliTransform> {
    Box::new(FunctionTransform::new(name, function))
}
