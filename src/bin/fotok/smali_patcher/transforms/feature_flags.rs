use crate::smali_patcher::transforms::TransformResult;
use aho_corasick::AhoCorasick;
use regex::{Captures, Regex};
use std::sync::LazyLock;

const FOTOK_AB_BOOLEAN_KEYS: &[&str] = &[
    "enable_normal_splash_ad",
    "enable_normal_splash_ad_ab",
    "splash_ad_enable",
    "enable_live_splash",
    "aweme_splash_first_launch_enabled",
    "enable_splash_show_count_for_empty",
    "is_enable_splash_first_show_retrieval",
    "splash_show",
    "enable_splash_valid_time_check",
    "enable_feed_ad",
    "feed_ad_enable",
    "aweme_ad_enable",
    "enable_aweme_ad",
    "enable_video_ad",
    "enable_post_roll_ad",
    "enable_mid_roll_ad",
    "enable_pre_roll_ad",
    "enable_ad_banner",
    "ad_banner_enable",
    "enable_in_feed_ad",
    "enable_ecommerce_card",
    "enable_commerce_anchor",
    "enable_shopping_anchor",
    "enable_product_anchor",
    "enable_live_commerce",
    "commerce_enable",
    "ec_fyp_register_no_limit",
    "ec_live_check_region_when_provide_slot",
    "feed_support_3x_speed",
    "comment_auto_translation_btn_avoid_like_btn",
    "comment_auto_translation_display_button_under_dnt",
    "comment_auto_translation_enabled",
    "comment_auto_translation_not_translate_by_default",
    "enable_translate_desc",
    "bio_translation_change_circuit_breaker",
    "offline_mode_count_expand",
    "studio_publish_limit_hashtag_switch",
    "allow_long_video",
    "enable_arcore",
    "studio_editor_pro_add_magic_tab_in_pugc",
    "studio_editor_pro_enable_caption_bulk_edit",
    "studio_editor_pro_is_auto_open_bulk_edit_after_recognition",
    "studio_enable_caption_editable_wrapper",
    "enable_upload_ugc_template_user",
    "enable_create_new_ugc_template_in_time_for_game",
    "pugc_async_task_experiment",
    "pugc_template_swing_switch",
    "non_ec_creator_sv_should_enable_schedule_post",
    "enable_aigc_switch",
    "ec_sv_ai_dubbing_enable",
    "enable_stream_tts",
    "visual_search_ai_card_report_refine",
    "show_allow_visual_search_in_publish_page_settings",
    "im_message_request_priority_client_ai_enable",
    "tako_enable_inbox_update",
    "smart_reply_debug_enable_setting",
    "enable_im_everyone_popup",
    "enable_t_im_chat_everyone",
    "enable_social_avatar_animated_story",
    "social_avatar_entrance_control_improvement",
    "im_enable_quick_dm_box_draft",
    "tt_im_animated_webp_resize_enabled",
    "minis_share_to_dm_android_enabled",
    "story_pet_use_keva_cache",
    "tt_story_use_loop_mode",
    "story_viewer_list_popup_show_in_country",
    "live_event_permission",
    "video_gifts_improv",
    "live_share_panel_channel_sort_opt",
    "enable_replay_preload",
    "enable_replay_reuse",
    "drama_fyp_auto_play_next_enable",
    "mini_drama_tab_video_preload",
    "series_inner_feed_api_preload_enable",
    "mini_drama_innerfeed_video_play_enable",
    "studio_save_local_image_with_aiself_watermark",
    "studio_save_local_with_watermark_in_edit",
    "creation_ai_live_photo_save_local_add_watermark",
    "consumption_ai_live_photo_save_local_add_watermark",
    "consumption_other_ai_live_photo_save_local_add_watermark",
    "ug_download_remove_play_addr",
    "profile_left_align_avatar_opt",
    "profile_left_align_avatar_at_right_opt",
    "profile_left_align_right_avatar_nickname_opt_v2",
    "profile_left_align_right_avatar_nickname_wordbreak_opt",
    "profile_left_align_advance_feature_style_opt",
    "profile_left_align_cta_style_opt",
    "profile_left_align_playlist_style_opt",
    "profile_left_align_tab_icon_opt",
    "profile_left_align_relation_info_font_size_opt",
];

const FOTOK_AB_INT_KEYS: &[&str] = &[
    "audio_comment_publish",
    "add_comments_to_favorites",
    "dm_customize_message_bubble",
    "comment_sort_opt_style",
    "auchor_with_new_sort",
    "anchor_with_new_sort",
    "tux_profile_icon_update",
    "enable_inbox_activity_classification",
    "inbox_request_filter_icon_exp",
    "inbox_filter_unread_count_opt",
    "inbox_bb_archive_enable",
    "inbox_bb_archive_rollback",
    "creator_inbox_follower_activity_merge",
    "new_bottom_tab_icon2",
    "long_press_profile_aweme_gesture_exp",
    "photo_comment_new_anim",
    "tux_dialog_style_upgrade",
    "comment_hate_opt",
    "tt_comment_hate_animation_opt",
    "enable_favorite_long_click",
    "creator_inbox_dm_tab",
    "creator_inbox_dm_tab_name",
    "creator_inbox_experiment",
    "professional_creator_inbox",
    "feed_title_comment_panel_oom_fix",
    "studio_publish_hashtag_max_limit",
    "im_chat_no_hint_experiment",
    "fyp_auto_scroll",
    "background_play_enable",
    "comment_auto_translation_consumer_style",
    "im_translation_in_dm",
    "studio_save_local_with_watermark_in_edit",
    "creation_ai_live_photo_save_local_add_watermark",
    "consumption_ai_live_photo_save_local_add_watermark",
    "consumption_other_ai_live_photo_save_local_add_watermark",
    "ug_download_remove_play_addr",
    "profile_left_align",
    "profile_left_align_avatar_and_info_merge",
    "profile_left_align_ab_group",
    "profile_bg_in_allow_list",
    "profile_bg_enable_consumption_group",
];

const FOTOK_CAMERA_BOOLEAN_KEYS: &[&str] =
    &["ve_is_in_camera2_blocklist", "ve_enable_camera_api2_detect"];

const FOTOK_CAMERA_INT_KEYS: &[&str] = &["ve_camera_fps_max", "ve_camera_type"];

const FOTOK_UPLOAD_QUALITY_BOOLEAN_KEYS: &[&str] = &[
    "enable_high_quality_video",
    "enable_default_open_hd_video_switch",
    "avtools_enable_hd_import_resolution",
    "avtools_enable_hd_record_resolution",
    "enable_1080p_photo_to_video",
    "enable_4k_import_benchmark",
    "enable_android_hw_hdr_compile_support",
    "enable_catch_bean_high_bitrate",
    "enable_creative_edit_hdr_v2",
    "enable_fix_hw_hdr_compile",
    "enable_hq_vframe",
    "hdr_enable_in_business",
    "studio_2k_4k_remus_video_res_enable",
    "studio_enable_HDR_full_link",
    "studio_enable_force_fast_import_hdr",
    "studio_enable_hdr_full_link",
    "studio_is_enable_record_hdr",
    "ve_enable_record_hevc",
];

const FOTOK_UPLOAD_QUALITY_INT_KEYS: &[&str] =
    &["enable_4k_import", "studio_2k_4k_remus_video_res_value"];

pub(in crate::smali_patcher) fn patch_fotok_ab_overrides(content: &str) -> TransformResult<'_> {
    if content.contains("Ldev/fotok/bridge/FoTokAbOverrides;") {
        return Ok((content.into(), 0));
    }
    if !content.contains("const-string") || !contains_fotok_ab_key(content) {
        return Ok((content.into(), 0));
    }

    let mut patched = content.to_string();
    let mut total = 0;

    for key in FOTOK_AB_BOOLEAN_KEYS
        .iter()
        .chain(FOTOK_CAMERA_BOOLEAN_KEYS.iter())
        .chain(FOTOK_UPLOAD_QUALITY_BOOLEAN_KEYS.iter())
    {
        if !patched.contains(key) {
            continue;
        }
        let (next, count) =
            patch_ab_primitive_getter(&patched, key, "Z", "booleanValue(Ljava/lang/String;Z)Z")?;
        if count > 0 {
            patched = next.into_owned();
        }
        total += count;

        let (next, count) = patch_ab_map_put(&patched, key, "Ljava/lang/Boolean;")?;
        if count > 0 {
            patched = next.into_owned();
        }
        total += count;
    }

    for key in FOTOK_AB_INT_KEYS
        .iter()
        .chain(FOTOK_CAMERA_INT_KEYS.iter())
        .chain(FOTOK_UPLOAD_QUALITY_INT_KEYS.iter())
    {
        if !patched.contains(key) {
            continue;
        }
        let (next, count) =
            patch_ab_primitive_getter(&patched, key, "I", "intValue(Ljava/lang/String;I)I")?;
        if count > 0 {
            patched = next.into_owned();
        }
        total += count;

        let (next, count) = patch_ab_map_put(&patched, key, "Ljava/lang/Integer;")?;
        if count > 0 {
            patched = next.into_owned();
        }
        total += count;
    }

    Ok((patched.into(), total))
}

pub(in crate::smali_patcher) fn patch_fotok_save_local_watermark_flags(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains("watermark") && !content.contains("Watermark") {
        return Ok((content.into(), 0));
    }

    let mut patched = content.to_string();
    let mut total = 0;
    for key in [
        "studio_save_local_with_watermark_in_edit",
        "studio_save_local_image_with_aiself_watermark",
        "creation_ai_live_photo_save_local_add_watermark",
        "consumption_ai_live_photo_save_local_add_watermark",
        "consumption_other_ai_live_photo_save_local_add_watermark",
    ] {
        if !patched.contains(key) {
            continue;
        }
        let (next, count) = patch_boolean_method_containing_key(&patched, key)?;
        if count > 0 {
            patched = next.into_owned();
        }
        total += count;
    }

    Ok((patched.into(), total))
}

pub(in crate::smali_patcher) fn patch_boolean_method_containing_key<'a>(
    content: &'a str,
    key: &str,
) -> TransformResult<'a> {
    let pattern = Regex::new(r#"(?s)\.method [^\n]*\)Z\s*\.registers\s+\d+.*?\.end method"#)?;
    let header_pattern = Regex::new(r#"(?m)^\.method [^\n]*\)Z"#)?;
    let mut replacements = 0usize;
    let patched = pattern
        .replace_all(content, |captures: &Captures<'_>| {
            let method = captures.get(0).expect("boolean method").as_str();
            if !method.contains(key) {
                return method.to_string();
            }
            replacements += 1;
            let header = header_pattern
                .find(method)
                .expect("boolean method header")
                .as_str();
            format!("{header}\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n.end method")
        })
        .to_string();

    if replacements == 0 {
        return Ok((content.into(), 0));
    }

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn contains_fotok_ab_key(content: &str) -> bool {
    static KEYS: LazyLock<AhoCorasick> = LazyLock::new(|| {
        AhoCorasick::new(
            FOTOK_AB_BOOLEAN_KEYS
                .iter()
                .chain(FOTOK_CAMERA_BOOLEAN_KEYS.iter())
                .chain(FOTOK_UPLOAD_QUALITY_BOOLEAN_KEYS.iter())
                .chain(FOTOK_AB_INT_KEYS.iter())
                .chain(FOTOK_CAMERA_INT_KEYS.iter())
                .chain(FOTOK_UPLOAD_QUALITY_INT_KEYS.iter()),
        )
        .expect("valid experiment keys")
    });
    KEYS.is_match(content)
}

// Getters whose result overwrites the key register need a bridge that already
// knows the key.
const FOTOK_SAME_REGISTER_INT_BRIDGES: &[(&str, &str)] = &[
    (
        "enable_inbox_activity_classification",
        "inboxActivityClassificationValue(I)I",
    ),
    (
        "professional_creator_inbox",
        "professionalCreatorInboxValue(I)I",
    ),
    ("profile_left_align", "profileLeftAlignValue(I)I"),
    (
        "profile_left_align_avatar_and_info_merge",
        "profileAvatarAndInfoMergeValue(I)I",
    ),
    (
        "profile_bg_enable_consumption_group",
        "profileBannerConsumptionGroupValue(I)I",
    ),
];

fn same_register_bridge_method(key: &str, value_type: &str) -> Option<&'static str> {
    match value_type {
        "Z" if FOTOK_UPLOAD_QUALITY_BOOLEAN_KEYS.contains(&key) => {
            Some("uploadQualityBooleanValue(Z)Z")
        }
        "I" if FOTOK_UPLOAD_QUALITY_INT_KEYS.contains(&key) => {
            Some("uploadQualityIntegerValue(I)I")
        }
        "I" => FOTOK_SAME_REGISTER_INT_BRIDGES
            .iter()
            .find(|(bridge_key, _)| *bridge_key == key)
            .map(|(_, method)| *method),
        _ => None,
    }
}

pub(in crate::smali_patcher) fn patch_ab_primitive_getter<'a>(
    content: &'a str,
    key: &str,
    value_type: &str,
    bridge_method: &str,
) -> TransformResult<'a> {
    let pattern = Regex::new(&format!(
        r#"(?s)(const-string(?:/jumbo)? (?P<key_reg>[vp]\d+), "{}".{{0,900}}?invoke-(?:static|virtual|interface)(?:/range)?\s+\{{(?P<args>[^}}]+)\}},\s+(?P<class>L[^;]+;)->\S+\([^)]*Ljava/lang/String;[^)]*\){}\s*\n\s*move-result (?P<result>[vp]\d+))"#,
        regex::escape(key),
        value_type
    ))?;
    let mut output = String::with_capacity(content.len());
    let mut last = 0;
    let mut count = 0;

    for captures in pattern.captures_iter(content) {
        let whole = captures.get(0).expect("whole primitive AB match");
        let matched = whole.as_str();
        if matched.contains("Ldev/fotok/bridge/FoTokAbOverrides;") {
            continue;
        }
        if captures
            .name("class")
            .is_some_and(|class| class.as_str() == "Landroid/content/SharedPreferences;")
        {
            continue;
        }

        let key_reg = captures.name("key_reg").expect("key register").as_str();
        let args = captures.name("args").expect("invoke args").as_str();
        let registers = args.split(',').map(str::trim).collect::<Vec<_>>();
        if !registers.contains(&key_reg) {
            continue;
        }

        let result_match = captures.name("result").expect("result register");
        let result = result_match.as_str();
        let same_register_bridge = if key_reg == result {
            let result_offset = result_match.start() - whole.start();
            if register_is_reassigned_after_const_string(&matched[..result_offset], key_reg) {
                continue;
            }
            let Some(method) = same_register_bridge_method(key, value_type) else {
                continue;
            };
            Some(method)
        } else {
            if register_is_reassigned_after_const_string(matched, key_reg) {
                continue;
            }
            None
        };

        output.push_str(&content[last..whole.end()]);
        output.push_str("\n\n    invoke-static {");
        if let Some(method) = same_register_bridge {
            output.push_str(result);
            output.push_str("}, Ldev/fotok/bridge/FoTokAbOverrides;->");
            output.push_str(method);
        } else {
            output.push_str(key_reg);
            output.push_str(", ");
            output.push_str(result);
            output.push_str("}, Ldev/fotok/bridge/FoTokAbOverrides;->");
            output.push_str(bridge_method);
        }
        output.push('\n');
        output.push_str("\n    move-result ");
        output.push_str(result);
        last = whole.end();
        count += 1;
    }

    if count == 0 {
        return Ok((content.into(), 0));
    }

    output.push_str(&content[last..]);
    Ok((output.into(), count))
}

pub(in crate::smali_patcher) fn patch_ab_map_put<'a>(
    content: &'a str,
    key: &str,
    cast_descriptor: &str,
) -> TransformResult<'a> {
    let pattern = Regex::new(&format!(
        r#"(?s)(?P<before>const-string (?P<key_reg>[vp]\d+), "{}".{{0,700}}?)(?P<invoke>invoke-(?:interface|virtual)\s+\{{(?P<args>[^}}]+)\}},\s+L(?:java/util/Map|java/util/HashMap|java/util/LinkedHashMap);->put\(Ljava/lang/Object;Ljava/lang/Object;\)Ljava/lang/Object;)"#,
        regex::escape(key)
    ))?;
    let mut output = String::with_capacity(content.len());
    let mut last = 0;
    let mut count = 0;

    for captures in pattern.captures_iter(content) {
        let whole = captures.get(0).expect("whole map put match");
        let matched = whole.as_str();
        if matched.contains("Ldev/fotok/bridge/FoTokAbOverrides;") {
            continue;
        }

        let key_reg = captures.name("key_reg").expect("key register").as_str();
        let args = captures.name("args").expect("put args").as_str();
        let registers = args.split(',').map(str::trim).collect::<Vec<_>>();
        let Some(key_index) = registers.iter().position(|register| *register == key_reg) else {
            continue;
        };
        let Some(value_reg) = registers.get(key_index + 1).copied() else {
            continue;
        };

        let before = captures.name("before").expect("before put").as_str();
        if register_is_reassigned_after_const_string(before, key_reg)
            || !before_has_boxed_value(before, cast_descriptor)
        {
            continue;
        }

        let invoke = captures.name("invoke").expect("put invoke").as_str();
        output.push_str(&content[last..whole.start()]);
        output.push_str(before);
        output.push_str("\n    invoke-static {");
        output.push_str(key_reg);
        output.push_str(", ");
        output.push_str(value_reg);
        output.push_str("}, Ldev/fotok/bridge/FoTokAbOverrides;->objectValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;\n\n");
        output.push_str("    move-result-object ");
        output.push_str(value_reg);
        output.push_str("\n\n    check-cast ");
        output.push_str(value_reg);
        output.push_str(", ");
        output.push_str(cast_descriptor);
        output.push_str("\n\n    ");
        output.push_str(invoke.trim_start());
        last = whole.end();
        count += 1;
    }

    if count == 0 {
        return Ok((content.into(), 0));
    }

    output.push_str(&content[last..]);
    Ok((output.into(), count))
}

pub(in crate::smali_patcher) fn register_is_reassigned_after_const_string(
    block: &str,
    register: &str,
) -> bool {
    let Some(first_newline) = block.find('\n') else {
        return false;
    };
    let tail = &block[first_newline + 1..];
    tail.lines().any(|line| {
        let line = line.trim_start();
        line.starts_with(&format!("const/4 {register},"))
            || line.starts_with(&format!("const/16 {register},"))
            || line.starts_with(&format!("const {register},"))
            || line.starts_with(&format!("const-string {register},"))
            || line.starts_with(&format!("const-string/jumbo {register},"))
            || line.starts_with(&format!("move {register},"))
            || line.starts_with(&format!("move-object {register},"))
            || line.starts_with(&format!("move-result {register}"))
            || line.starts_with(&format!("move-result-object {register}"))
            || line.starts_with(&format!("iget-object {register},"))
            || line.starts_with(&format!("sget-object {register},"))
            || line.starts_with(&format!("new-instance {register},"))
    })
}

pub(in crate::smali_patcher) fn before_has_boxed_value(block: &str, cast_descriptor: &str) -> bool {
    match cast_descriptor {
        "Ljava/lang/Boolean;" => {
            block.contains("Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;")
                || block.contains("Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;")
                || block.contains("Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;")
        }
        "Ljava/lang/Integer;" => {
            block.contains("Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;")
        }
        _ => false,
    }
}
