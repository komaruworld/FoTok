.class public final Ldev/fotok/bridge/FoTokSectionUi;
.super Ljava/lang/Object;
.source "FoTokSectionUi.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 4

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 3

    const/16 v0, 0x10

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    return-void
.end method

.method private static card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;
    .registers 3

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    return-object v0
.end method

.method private static content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private static createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 10

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v1}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->toolbar(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/LinearLayout;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    invoke-static {p0, v6}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual screens
.method public static mainPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 14

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "FoTok"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSectionUi;->createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSectionUi;->content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "general"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Общие"

    const-string v3, "Язык, регион и перезапуск"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "feed"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Лента и видео"

    const-string v3, "Контент, воспроизведение и счётчики"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "messages"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Комментарии и сообщения"

    const-string v3, "Фильтры, серии и голосовые комментарии"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "privacy"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Приватность"

    const-string v3, "Статусы, просмотры и удалённые сообщения"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "downloads"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Скачивание"

    const-string v3, "Папки, качество видео и форматы стикеров"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "appearance"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Оформление"

    const-string v3, "Иконки, цвета и шрифты"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokSectionClick;

    const-string v11, "smart"

    invoke-direct {v10, p0, v11}, Ldev/fotok/bridge/FoTokSectionClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "Beta и отладка"

    const-string v3, "A/B, RSS, JSON и инструменты"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v10, Ldev/fotok/bridge/FoTokNewsClick;

    invoke-direct {v10, p0}, Ldev/fotok/bridge/FoTokNewsClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Новости FoTok"

    const-string v3, "Подписывайтесь"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokUpdatesClick;

    invoke-direct {v10}, Ldev/fotok/bridge/FoTokUpdatesClick;-><init>()V

    const-string v2, "Проверить обновления"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokOpenLogsClick;

    invoke-direct {v10, p0}, Ldev/fotok/bridge/FoTokOpenLogsClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Логи приложения"

    const-string v3, "Последние 300 строк TikTok + FoTok"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokDeviceInfoClick;

    invoke-direct {v10, p0}, Ldev/fotok/bridge/FoTokDeviceInfoClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Инфо об устройстве"

    const-string v3, "Устройство, версии и настройки FoTok"

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v10, Ldev/fotok/bridge/FoTokCreditsClick;

    invoke-direct {v10, p0}, Ldev/fotok/bridge/FoTokCreditsClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Благодарности"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    const-string v2, "* Требует перезапуска TikTok"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v3

    const/16 v4, 0xb

    const/4 v5, 0x0

    invoke-static {p0, v2, v4, v3, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v12

    const/16 v11, 0x11

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v11, 0x8

    invoke-static {p0, v8, v11}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v2, ""

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v3

    invoke-static {p0, v2, v4, v3, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v12

    const/16 v11, 0x11

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setGravity(I)V

    invoke-static {v12}, Ldev/fotok/bridge/FoTokVersionText;->setFooterLabel(Landroid/widget/TextView;)V

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v7
.end method

.method public static generalPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 12

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "Общие"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSectionUi;->createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSectionUi;->content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->regionRow(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v4, Ldev/fotok/bridge/FoTokLanguageClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokLanguageClick;-><init>(Landroid/app/Activity;)V

    const-string v2, "Язык"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokLanguage;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    move-object v1, p0

    const-string v2, "Открывать внешние ссылки напрямую"

    const-string v3, "Ссылки профилей и историй — в системном браузере"

    const-string v4, "fotok.links.open_external_directly"

    const/4 v5, 0x1

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Ссылки без трекинга"
    const-string v3, "Копировать и отправлять прямые ссылки TikTok без рекламных трекеров"
    const-string v4, "fotok.links.clean_share"
    const/4 v5, 0x0
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v10
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Использовать системную яркость"
    const-string v3, "Сохранять яркость экрана при открытии камеры, видео и LIVE"
    const-string v4, "fotok.display.system_brightness"
    const/4 v5, 0x1
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v10
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v4, Ldev/fotok/bridge/FoTokRestartClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokRestartClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Перезапустить TikTok"

    const-string v3, "Чтобы применить настройки"

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v7
.end method

.method public static downloadsPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 13

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "Скачивание"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSectionUi;->createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSectionUi;->content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    const-string v2, "Папки сохранения"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v3

    const/16 v4, 0xe

    const/4 v5, 0x1

    invoke-static {p0, v2, v4, v3, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v4, 0x8

    invoke-static {p0, v8, v4}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    const/4 v5, 0x0

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokFolderPicker;->row(Landroid/app/Activity;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const/4 v5, 0x1

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokFolderPicker;->row(Landroid/app/Activity;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    move-object v1, p0

    const-string v2, "Выбор качества видео"

    const-string v3, "Показывать варианты перед скачиванием"

    const-string v4, "fotok.download.ask_quality"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Статичные стикеры"

    const/4 v5, 0x0

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokStickerFormat;->summary(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/fotok/bridge/FoTokStickerFormatClick;

    invoke-direct {v4, p0, v5}, Ldev/fotok/bridge/FoTokStickerFormatClick;-><init>(Landroid/app/Activity;Z)V

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Анимированные стикеры"

    const/4 v5, 0x1

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokStickerFormat;->summary(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/fotok/bridge/FoTokStickerFormatClick;

    invoke-direct {v4, p0, v5}, Ldev/fotok/bridge/FoTokStickerFormatClick;-><init>(Landroid/app/Activity;Z)V

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v7
.end method

.method public static appearancePage(Landroid/app/Activity;)Landroid/view/View;
    .registers 12

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "Оформление"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSectionUi;->createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSectionUi;->content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAppIconUi;->iconCard(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v4, Ldev/fotok/bridge/FoTokIconPackOpenClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokIconPackOpenClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Иконки интерфейса"

    const-string v3, "Material Symbols, Simple Icons, Font Awesome и Solar Icons"

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x1f
    if-lt v1, v2, :show_manual_colors

    move-object v1, p0
    const-string v2, "Material You"
    const-string v3, "Подбирать цвета TikTok под обои телефона"
    const-string v4, "fotok.appearance.wallpaper_colors"
    const/4 v5, 0x0
    move v6, v0
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v10
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->createRow(Landroid/app/Activity;Z)Landroid/view/View;
    move-result-object v10
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    :show_manual_colors
    new-instance v4, Ldev/fotok/bridge/FoTokColorMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokColorMenuClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Цвета"

    const-string v3, "Цвета интерфейса и лайков"

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v4, Ldev/fotok/bridge/FoTokFontMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokFontMenuClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Шрифты"

    const-string v3, "Выбрать или загрузить шрифт"

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v7
.end method

.method public static feedPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 13

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "Лента и видео"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSectionUi;->createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSectionUi;->content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    move-object v1, p0

    const-string v2, "Скрыть рекламу*"

    const-string v3, "Реклама в ленте"

    const-string v4, "fotok.ads"

    const/4 v5, 0x1

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть контент TikTok You"

    const-string v3, "Видео по названию и описанию, а также стикеры"

    const-string v4, "fotok.tiktok_you"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть популярные запросы"

    const-string v3, "Блок рекомендаций на экране поиска"

    const-string v4, "fotok.search.hide_popular_queries"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть AI-кнопку*"

    const-string v3, "Кнопка чата AI в ленте"

    const-string v4, "fotok.ai_button"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть фото в ленте*"

    const-string v3, "Фото в ленте"

    const-string v4, "fotok.photo"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть видео*"

    const-string v3, "Видео в ленте"

    const-string v4, "fotok.video"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрывать LIVE*"

    const-string v3, "LIVE в ленте"

    const-string v4, "fotok.stream"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    move-object v1, p0

    const-string v2, "Автоперевод*"

    const-string v3, "Комментарии, описания и DM"

    const-string v4, "fotok.quick.auto_translate"

    const/4 v5, 0x1

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Автопрокрутка FYP*"

    const-string v3, "Автоматически листает видео"

    const-string v4, "fotok.quick.fyp_auto_scroll"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "3× скорость видео*"

    const-string v3, "Добавляет 3× в меню скорости"

    const-string v4, "fotok.quick.video_3x_speed"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Фиксация 2× удержанием"

    const-string v3, "Удерживайте видео, сдвиньте вниз и отпустите"

    const-string v4, "fotok.playback.hold_slide_2x_lock"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Фоновое воспроизведение*"

    const-string v3, "Продолжать воспроизведение вне TikTok"

    const-string v4, "fotok.quick.background_play"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Фиксация чистого экрана"

    const-string v3, "Сохранять чистый экран при перелистывании видео"

    const-string v4, "fotok.playback.clear_display_lock"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokFeedDate;->addRows(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    move-object v1, p0

    const-string v2, "Скрыть просмотры"

    const-string v3, "Число просмотров видео"

    const-string v4, "fotok.hide_count.views"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть лайки"

    const-string v3, "Число лайков видео и комментариев"

    const-string v4, "fotok.hide_count.likes"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть комментарии"

    const-string v3, "Число комментариев под видео"

    const-string v4, "fotok.hide_count.comments"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть ответы"

    const-string v3, "Число ответов на комментарии"

    const-string v4, "fotok.hide_count.replies"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть репосты"

    const-string v3, "Число репостов и отправок"

    const-string v4, "fotok.hide_count.reposts"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть сохранения"

    const-string v3, "Число добавлений видео в избранное"

    const-string v4, "fotok.hide_count.saves"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v7
.end method

.method public static messagesPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 13

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "Комментарии и сообщения"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSectionUi;->createPage(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSectionUi;->content(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v4, Ldev/fotok/bridge/FoTokCommentTimeClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokCommentTimeClick;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x0

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    move-object v1, p0

    const/4 v2, 0x1

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "fotok.comment_time.previous_year_date"

    const/4 v5, 0x1

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v4, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;-><init>(Landroid/content/Context;)V

    const-string v2, "Фильтрация комментариев"

    const-string v3, "Медиа отдельно; правила по словам, длине и счётчикам"

    invoke-static {p0, v2, v3, v4, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    move-object v1, p0

    const-string v2, "Скрывать фото"

    const-string v3, "Работает отдельно от фильтра правил"

    const-string v4, "fotok.comment_photo"

    const/4 v5, 0x0

    move v6, v0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрывать стикеры"

    const-string v3, "Работает отдельно от фильтра правил"

    const-string v4, "fotok.comment_sticker"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    move-object v1, p0

    const/4 v5, 0x0

    const-string v2, "Автострик*"

    const-string v3, "Автоматически продлевает серии"

    const-string v4, "fotok.autostreak"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->streakStickerIdRow(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть подсказки стикеров"

    const-string v3, "При вводе текста в комментариях и личных сообщениях"

    const-string v4, "fotok.composer.hide_sticker_suggestions"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Время в сообщениях"

    const-string v3, "Показывать время отправки после текста, как в Telegram"

    const-string v4, "fotok.messages.inline_time"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Голосовые комментарии*"

    const-string v3, "Публикация и сохранение голосовых комментариев"

    const-string v4, "fotok.quick.voice_comments"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Показывать все баблы"

    const-string v3, "Все стили в меню выбора, включая скрытые и просроченные"

    const-string v4, "fotok.messages.show_all_bubbles"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokSectionUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSectionUi;->card(Landroid/content/Context;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    move-object v1, p0

    const/4 v5, 0x0

    move v6, v0

    const-string v2, "Скрыть уведомления о лайках видео"

    const-string v3, "«Понравилось ваше видео»"

    const-string v4, "fotok.notifications.hide_video_likes"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть уведомления о лайках репостов"

    const-string v3, "«Понравился ваш репост»"

    const-string v4, "fotok.notifications.hide_repost_likes"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokSectionUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть уведомления о лайках комментариев"

    const-string v3, "«Понравился ваш комментарий»"

    const-string v4, "fotok.notifications.hide_comment_likes"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v9, v0}, Ldev/fotok/bridge/FoTokNoticeRules;->addRows(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v7
.end method
