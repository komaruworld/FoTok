.class public final Ldev/fotok/bridge/FoTokBetaFlagsUi;
.super Ljava/lang/Object;
.source "FoTokBetaFlagsUi.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V
    .registers 10

    const-string v0, "fotok.ab."

    invoke-virtual {v0, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v0, p0

    move-object v1, p3

    move-object v2, p3

    const/4 v4, 0x0

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V
    .registers 8

    invoke-static {p2}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v0

    const/16 v1, 0xd

    const/4 v2, 0x1

    invoke-static {p0, p3, v1, v0, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xc

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0x8

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addNewThemeToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 9

    move-object v0, p0

    const-string v1, "Новая тема TikTok*"

    const-string v2, "Навигация, диалоги, профиль, комментарии и входящие"

    const-string v3, "fotok.quick.new_theme"

    const/4 v4, 0x1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addNewProfileToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 9

    move-object v0, p0

    const-string v1, "Новый профиль TikTok*"

    const-string v2, "Имя слева, аватар справа и новые кнопки профиля"

    const-string v3, "fotok.quick.new_profile"

    const/4 v4, 0x1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addProfileBannerToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 9

    move-object v0, p0

    const-string v1, "Баннеры профиля*"

    const-string v2, "Обложка в шапке профиля; работает вместе с новым профилем"

    const-string v3, "fotok.quick.profile_banner"

    const/4 v4, 0x1

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addUploadQualityToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 9

    move-object v0, p0

    const-string v1, "Upload 2K/4K High Quality"

    const-string v2, "Maximum HDR/HEVC quality; TikTok may still re-encode"

    const-string v3, "fotok.quick.upload_quality"

    const/4 v4, 0x0

    move v5, p2

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static betaFlagsPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 14

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->toolbar(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "FoTok presets"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addNewThemeToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addNewProfileToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addProfileBannerToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    move-object v6, p0
    const-string v7, "Camera2"
    const-string v8, "Автовыбор качества до 4K/60 при записи видео в TikTok"
    const-string v9, "fotok.quick.camera2"
    const/4 v10, 0x1
    move v11, v0
    invoke-static/range {v6 .. v11}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "Запись Camera2"
    const-string v7, "4K и высокие частоты кадров"
    new-instance v8, Ldev/fotok/bridge/FoTokSectionClick;
    const-string v9, "camera"
    invoke-direct {v8, p0, v9}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p0, v6, v7, v8, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "Custom overrides"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    new-instance v6, Ldev/fotok/bridge/FoTokAbCustomClick;

    invoke-direct {v6, p0}, Ldev/fotok/bridge/FoTokAbCustomClick;-><init>(Landroid/content/Context;)V

    const-string v7, "Custom boolean flags"

    const-string v8, "flag=true or flag=false, one per line"

    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "Video / quality"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addUploadQualityToggle(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "enable_high_quality_video"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_default_open_hd_video_switch"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "avtools_enable_hd_import_resolution"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "avtools_enable_hd_record_resolution"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_1080p_photo_to_video"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_hq_vframe"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "allow_long_video"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_arcore"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "Studio / editor"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "studio_editor_pro_add_magic_tab_in_pugc"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "studio_editor_pro_enable_caption_bulk_edit"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "studio_editor_pro_is_auto_open_bulk_edit_after_recognition"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "studio_enable_caption_editable_wrapper"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_upload_ugc_template_user"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_create_new_ugc_template_in_time_for_game"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "pugc_async_task_experiment"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "pugc_template_swing_switch"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "non_ec_creator_sv_should_enable_schedule_post"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "AI / voice"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_aigc_switch"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "ec_sv_ai_dubbing_enable"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_stream_tts"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "visual_search_ai_card_report_refine"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "show_allow_visual_search_in_publish_page_settings"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "im_message_request_priority_client_ai_enable"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "tako_enable_inbox_update"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "smart_reply_debug_enable_setting"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "Stories / IM"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_im_everyone_popup"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_t_im_chat_everyone"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_social_avatar_animated_story"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "social_avatar_entrance_control_improvement"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "im_enable_quick_dm_box_draft"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "tt_im_animated_webp_resize_enabled"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "minis_share_to_dm_android_enabled"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "story_pet_use_keva_cache"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "tt_story_use_loop_mode"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "story_viewer_list_popup_show_in_country"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "Live / replay"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addHeader(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "live_event_permission"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "video_gifts_improv"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "live_share_panel_channel_sort_opt"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_replay_preload"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "enable_replay_reuse"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "drama_fyp_auto_play_next_enable"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "mini_drama_tab_video_preload"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "series_inner_feed_api_preload_enable"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    const-string v6, "mini_drama_innerfeed_video_play_enable"

    invoke-static {p0, v5, v0, v6}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->addFlag(Landroid/content/Context;Landroid/widget/LinearLayout;ZLjava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {p0, v4, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method
