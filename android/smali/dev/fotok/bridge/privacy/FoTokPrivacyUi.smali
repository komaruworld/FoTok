.class public final Ldev/fotok/bridge/FoTokPrivacyUi;
.super Ljava/lang/Object;
.source "FoTokPrivacyUi.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static privacyPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 15

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->toolbar(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const-string v4, "Приватность"

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/ScrollView;

    invoke-direct {v8, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v9, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    move-object v1, p0

    const-string v2, "Скрывать онлайн-статус"

    const-string v3, "Не отправлять свой статус, но видеть статус друзей"

    const-string v4, "fotok.privacy.hide_activity_status"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/Switch;

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v13, Ldev/fotok/bridge/FoTokPrivacyToggleClick;

    const/4 v1, 0x0

    invoke-direct {v13, p0, v1, v12}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;-><init>(Landroid/content/Context;ILandroid/widget/Switch;)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, p0

    const-string v2, "Не показывать прочтение"

    const-string v3, "Не отправлять своё прочтение, но видеть чужие отметки"

    const-string v4, "fotok.privacy.hide_read_receipts"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/Switch;

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v13, Ldev/fotok/bridge/FoTokPrivacyToggleClick;

    const/4 v1, 0x1

    invoke-direct {v13, p0, v1, v12}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;-><init>(Landroid/content/Context;ILandroid/widget/Switch;)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, p0

    const-string v2, "Не показывать набор текста"

    const-string v3, "Не показывать собеседнику, что вы печатаете"

    const-string v4, "fotok.privacy.hide_typing"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/Switch;

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping()Z

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v13, Ldev/fotok/bridge/FoTokPrivacyToggleClick;

    const/4 v1, 0x2

    invoke-direct {v13, p0, v1, v12}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;-><init>(Landroid/content/Context;ILandroid/widget/Switch;)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, p0

    const-string v2, "Скрытно смотреть истории"

    const-string v3, "Не сообщать автору о просмотре истории"

    const-string v4, "fotok.privacy.hide_story_views"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/Switch;

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews()Z

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v13, Ldev/fotok/bridge/FoTokPrivacyToggleClick;

    const/4 v1, 0x3

    invoke-direct {v13, p0, v1, v12}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;-><init>(Landroid/content/Context;ILandroid/widget/Switch;)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, p0

    const-string v2, "Скрытно смотреть профили"

    const-string v3, "Не добавлять просмотр в историю посещений профиля"

    const-string v4, "fotok.privacy.hide_profile_views"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/Switch;

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews()Z

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v13, Ldev/fotok/bridge/FoTokPrivacyToggleClick;

    const/4 v1, 0x4

    invoke-direct {v13, p0, v1, v12}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;-><init>(Landroid/content/Context;ILandroid/widget/Switch;)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, p0

    const-string v2, "Сохранять удалённые сообщения"

    const-string v3, "Только личные чаты · голосовые и стикеры в кэше"

    const-string v4, "fotok.deleted.enabled"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v7
.end method
