.class public final Ldev/fotok/bridge/FoTokAbOverrides;
.super Ljava/lang/Object;
.source "FoTokAbOverrides.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static customBooleanValue(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :done

    const-string v2, "fotok.enabled"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :done

    const-string v2, "fotok.ab.custom.boolean"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :done

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :done

    :try_start
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    new-instance v3, Ljava/io/StringReader;

    invoke-direct {v3, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/Properties;->load(Ljava/io/Reader;)V

    invoke-virtual {v2, p0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :try_done

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :false_check

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :false_check
    const-string v2, "false"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :try_done

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    :try_done
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v1

    :done
    return-object v0
.end method

.method private static abFlagEnabled(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :done

    const-string v2, "fotok.enabled"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :done

    const-string v2, "fotok.ab."

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    :done
    return v0
.end method

.method public static uploadQualityBooleanValue(Z)Z
    .registers 3

    const-string v0, "fotok.quick.upload_quality"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :done

    const/4 p0, 0x1

    :done
    return p0
.end method

.method public static camera2Enabled()Z
    .locals 2

    const-string v0, "fotok.quick.camera2"
    const/4 v1, 0x1
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method public static booleanValue(Ljava/lang/String;Z)Z
    .registers 4

    if-eqz p0, :done

    const-string v0, "ve_is_in_camera2_blocklist"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :camera2_detect

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z
    move-result v0
    if-eqz v0, :done

    const/4 p1, 0x0

    return p1

    :camera2_detect
    const-string v0, "ve_enable_camera_api2_detect"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :camera60_record

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z
    move-result v0
    if-eqz v0, :done

    const/4 p1, 0x1

    return p1

    :camera60_record
    const-string v0, "avtools_enable_hd_record_resolution"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :camera60_true

    const-string v0, "avtools_enable_hd_import_resolution"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :custom

    :camera60_true
    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z
    move-result v0
    if-eqz v0, :custom

    const/4 p1, 0x1

    return p1

    :custom

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->customBooleanValue(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :profile_presets

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :profile_presets
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->profileBooleanValue(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :watermark

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :watermark
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isSaveLocalWatermarkKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :ads

    const-string v0, "fotok.watermark.remove"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :ads

    const/4 p1, 0x0

    return p1

    :ads
    const-string v0, "fotok.ads"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :quick_flags

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isAdBooleanKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :quick_flags

    const/4 p1, 0x0

    return p1

    :quick_flags
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isUploadQualityBooleanKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :video_speed

    const-string v0, "fotok.quick.upload_quality"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :video_speed

    const-string v0, "FoTokAB"

    const-string v1, "boolean upload quality -> true"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :video_speed
    const-string v0, "feed_support_3x_speed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :translate_comment

    const-string v0, "fotok.quick.video_3x_speed"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :translate_comment

    const-string v0, "FoTokAB"

    const-string v1, "boolean feed_support_3x_speed -> true"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :translate_comment
    const-string v0, "comment_auto_translation_not_translate_by_default"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :translation_enable_flags

    const-string v0, "fotok.quick.auto_translate"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/lit8 p1, v0, 0x1

    return p1

    :translation_enable_flags
    const-string v0, "comment_auto_translation_btn_avoid_like_btn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :auto_translate

    const-string v0, "comment_auto_translation_display_button_under_dnt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :auto_translate

    const-string v0, "comment_auto_translation_enabled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :auto_translate

    const-string v0, "enable_translate_desc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :auto_translate

    const-string v0, "bio_translation_change_circuit_breaker"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :beta_flags

    :auto_translate
    const-string v0, "fotok.quick.auto_translate"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :beta_flags

    const-string v0, "FoTokAB"

    const-string v1, "boolean translation -> true"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :default_true
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isDefaultTrueBooleanKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :beta_flags

    const-string v0, "fotok.quick.default_booleans"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :beta_flags

    const/4 p1, 0x1

    return p1

    :beta_flags
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->abFlagEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :done

    const/4 p1, 0x1

    :done
    return p1
.end method

.method private static context()Landroid/content/Context;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :done

    check-cast v1, Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_21

    return-object v0

    :catchall_21
    move-exception v1

    :done
    return-object v0
.end method

.method private static defaultIntegerValue(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :done

    const-string v1, "feed_title_comment_panel_oom_fix"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_zero

    const-string v1, "im_chat_no_hint_experiment"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_zero

    const-string v1, "inbox_bb_archive_rollback"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "studio_publish_hashtag_max_limit"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :done

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :value_zero
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :value_one
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static newThemeIntegerValue(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :done

    const-string v1, "new_bottom_tab_icon2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_two

    const-string v1, "tux_dialog_style_upgrade"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "tux_profile_icon_update"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "long_press_profile_aweme_gesture_exp"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_three

    const-string v1, "enable_favorite_long_click"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_two

    const-string v1, "dm_customize_message_bubble"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "photo_comment_new_anim"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "comment_sort_opt_style"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "auchor_with_new_sort"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "anchor_with_new_sort"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "comment_hate_opt"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "tt_comment_hate_animation_opt"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_two

    const-string v1, "inbox_request_filter_icon_exp"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "enable_inbox_activity_classification"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "inbox_filter_unread_count_opt"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "inbox_bb_archive_enable"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "creator_inbox_follower_activity_merge"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "creator_inbox_dm_tab"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "creator_inbox_dm_tab_name"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "creator_inbox_experiment"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "professional_creator_inbox"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "add_comments_to_favorites"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_three

    const-string v1, "audio_comment_publish"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :value_one

    const-string v1, "comment_auto_translation_consumer_style"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :done

    goto :value_one

    :value_one
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :value_two
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :value_three
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :done
    return-object v0
.end method

.method public static uploadQualityIntegerValue(I)I
    .registers 3

    const-string v0, "fotok.quick.upload_quality"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :done

    const/4 p0, 0x1

    :done
    return p0
.end method

.method private static newProfileEnabled()Z
    .registers 2

    const-string v0, "fotok.quick.new_profile"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static profileBannerEnabled()Z
    .registers 2

    const-string v0, "fotok.quick.profile_banner"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

# Style options of the left-aligned profile with the avatar on the right.
.method private static isNewProfileBooleanKey(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "profile_left_align_avatar_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_avatar_at_right_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_right_avatar_nickname_opt_v2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_right_avatar_nickname_wordbreak_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_advance_feature_style_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_cta_style_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_playlist_style_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_tab_icon_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "profile_left_align_relation_info_font_size_opt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method

.method private static profileBooleanValue(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isNewProfileBooleanKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->newProfileEnabled()Z

    move-result v1

    if-eqz v1, :done

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :done
    return-object v0
.end method

# Returns null to keep TikTok's value. The server picks the profile layout and
# the banner data from these values, so an existing experiment group is kept.
.method private static profileIntegerValue(Ljava/lang/String;I)Ljava/lang/Integer;
    .registers 5

    const/4 v0, 0x0

    const-string v1, "profile_left_align"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :new_profile_on

    const-string v1, "profile_left_align_avatar_and_info_merge"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :new_profile_on

    const-string v1, "profile_left_align_ab_group"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :new_profile_group

    const-string v1, "profile_bg_in_allow_list"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :banner_on

    const-string v1, "profile_bg_enable_consumption_group"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :done

    # Group 1 hides other users' banners; every other group shows them.
    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->profileBannerEnabled()Z

    move-result v1

    if-eqz v1, :done

    const/4 v1, 0x1

    if-ne p1, v1, :done

    const/4 v2, 0x2

    goto :value

    :banner_on
    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->profileBannerEnabled()Z

    move-result v1

    if-eqz v1, :done

    const/4 v2, 0x1

    goto :value

    :new_profile_group
    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->newProfileEnabled()Z

    move-result v1

    if-eqz v1, :done

    if-nez p1, :done

    const/4 v2, 0x1

    goto :value

    :new_profile_on
    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->newProfileEnabled()Z

    move-result v1

    if-eqz v1, :done

    const/4 v2, 0x1

    :value
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :done
    return-object v0
.end method

.method public static profileLeftAlignValue(I)I
    .registers 2

    const-string v0, "profile_left_align"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static profileBannerConsumptionGroupValue(I)I
    .registers 2

    const-string v0, "profile_bg_enable_consumption_group"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static profileAvatarAndInfoMergeValue(I)I
    .registers 2

    const-string v0, "profile_left_align_avatar_and_info_merge"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static inboxActivityClassificationValue(I)I
    .registers 2

    const-string v0, "enable_inbox_activity_classification"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static professionalCreatorInboxValue(I)I
    .registers 2

    const-string v0, "professional_creator_inbox"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static intValue(Ljava/lang/String;I)I
    .registers 5

    if-eqz p0, :done

    const-string v0, "ve_camera_fps_max"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :camera_type

    # This is a hardware-dependent ceiling supplied by the recording pipeline.
    return p1

    :camera_type
    const-string v0, "ve_camera_type"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :profile_presets

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z
    move-result v0
    if-eqz v0, :done
    const/4 p1, 0x1

    return p1

    :profile_presets
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAbOverrides;->profileIntegerValue(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :new_theme

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :new_theme

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->newThemeIntegerValue(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :upload_quality

    const-string v1, "fotok.quick.new_theme"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :upload_quality

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :upload_quality
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isUploadQualityIntegerKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :watermark_int

    const-string v0, "fotok.quick.upload_quality"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :watermark_int

    const-string v0, "FoTokAB"

    const-string v1, "integer upload quality -> 1"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :watermark_int
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->isSaveLocalWatermarkKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :voice_comments

    const-string v0, "fotok.watermark.remove"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :voice_comments

    const/4 p1, 0x0

    return p1

    :voice_comments
    const-string v0, "audio_comment_publish"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :voice_comments_one

    const-string v0, "add_comments_to_favorites"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :fyp_scroll

    const-string v0, "fotok.quick.voice_comments"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :fyp_scroll

    const-string v0, "FoTokAB"

    const-string v1, "int add_comments_to_favorites -> 3"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x3

    return p1

    :voice_comments_one
    const-string v0, "fotok.quick.voice_comments"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :fyp_scroll

    const-string v0, "FoTokAB"

    const-string v1, "int audio_comment_publish -> 1"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :fyp_scroll
    const-string v0, "fyp_auto_scroll"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :background_play

    const-string v0, "fotok.quick.fyp_auto_scroll"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :background_play

    const-string v0, "FoTokAB"

    const-string v1, "int fyp_auto_scroll -> 1"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :background_play
    const-string v0, "background_play_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :translation_style

    const-string v0, "fotok.quick.background_play"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :translation_style

    const-string v0, "FoTokAB"

    const-string v1, "int background_play_enable -> 1"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :translation_style
    const-string v0, "comment_auto_translation_consumer_style"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :dm_translation

    const-string v0, "fotok.quick.auto_translate"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :dm_translation

    const-string v0, "FoTokAB"

    const-string v1, "int comment_auto_translation_consumer_style -> 1"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x1

    return p1

    :dm_translation
    const-string v0, "im_translation_in_dm"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :default_ints

    const-string v0, "fotok.quick.auto_translate"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAbOverrides;->isEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :default_ints

    const-string v0, "FoTokAB"

    const-string v1, "int im_translation_in_dm -> 3"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 p1, 0x3

    return p1

    :default_ints
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAbOverrides;->defaultIntegerValue(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :done

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :done
    return p1
.end method

.method private static isUploadQualityBooleanKey(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "enable_high_quality_video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_default_open_hd_video_switch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "avtools_enable_hd_import_resolution"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "avtools_enable_hd_record_resolution"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_1080p_photo_to_video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_4k_import_benchmark"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_android_hw_hdr_compile_support"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_catch_bean_high_bitrate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_creative_edit_hdr_v2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_fix_hw_hdr_compile"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_hq_vframe"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "hdr_enable_in_business"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_2k_4k_remus_video_res_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_enable_HDR_full_link"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_enable_force_fast_import_hdr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_enable_hdr_full_link"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_is_enable_record_hdr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "ve_enable_record_hevc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method

.method private static isUploadQualityIntegerKey(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "enable_4k_import"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_2k_4k_remus_video_res_value"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method

.method private static isSaveLocalWatermarkKey(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "studio_save_local_image_with_aiself_watermark"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_save_local_with_watermark_in_edit"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "creation_ai_live_photo_save_local_add_watermark"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "consumption_ai_live_photo_save_local_add_watermark"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "consumption_other_ai_live_photo_save_local_add_watermark"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "ug_download_remove_play_addr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :yes
    const/4 p0, 0x1

    return p0
.end method

.method private static isAdBooleanKey(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "enable_normal_splash_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_normal_splash_ad_ab"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "splash_ad_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_live_splash"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "aweme_splash_first_launch_enabled"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_splash_show_count_for_empty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "is_enable_splash_first_show_retrieval"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "splash_show"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_splash_valid_time_check"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_feed_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "feed_ad_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "aweme_ad_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_aweme_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_video_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_post_roll_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_mid_roll_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_pre_roll_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_ad_banner"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "ad_banner_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_in_feed_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_ecommerce_card"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_commerce_anchor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_shopping_anchor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_product_anchor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "enable_live_commerce"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "commerce_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "ec_live_check_region_when_provide_slot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "studio_publish_limit_hashtag_switch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method

.method private static isDefaultTrueBooleanKey(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "ec_fyp_register_no_limit"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "offline_mode_count_expand"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method

.method private static isEnabled(Ljava/lang/String;Z)Z
    .registers 5

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :done

    const-string v1, "fotok.enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :disabled

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :disabled
    const/4 p1, 0x0

    :done
    return p1
.end method

.method public static objectValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :int_check

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAbOverrides;->booleanValue(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :int_check
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :done

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAbOverrides;->intValue(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :done
    return-object p1
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->context()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :none

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :none
    const/4 v0, 0x0

    return-object v0
.end method
