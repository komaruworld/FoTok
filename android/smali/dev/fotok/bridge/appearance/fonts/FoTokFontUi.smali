.class public final Ldev/fotok/bridge/FoTokFontUi;
.super Ljava/lang/Object;
.source "FoTokFontUi.java"

.method private constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static fontsPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 16

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    # Header / Toolbar
    # Since toolbar() expects a title from settings page, we customize the toolbar.
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFontUi;->fontToolbar(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    # CARD 1: УПРАВЛЕНИЕ
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0441\u0432\u043e\u0439 \u0448\u0440\u0438\u0444\u0442" # Загрузить свой шрифт

    const/4 v7, 0x0 # No subtitle

    new-instance v8, Ldev/fotok/bridge/FoTokFontPickClick;

    invoke-direct {v8, p0}, Ldev/fotok/bridge/FoTokFontPickClick;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v6, v7, v8, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0448\u0440\u0438\u0444\u0442" # Сбросить шрифт

    new-instance v8, Ldev/fotok/bridge/FoTokFontResetClick;

    invoke-direct {v8, p0}, Ldev/fotok/bridge/FoTokFontResetClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v6, v7, v8, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD 2: СВОИ ШРИФТЫ
    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v5

    const-string v6, "Свои шрифты"

    const/16 v8, 0xe

    invoke-static {p0, v6, v8, v5, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x8

    invoke-static {p0, v6}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v8, 0x4

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v9, 0xa

    invoke-static {p0, v9}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v5, v6, v8, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFont;->customFonts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v7

    array-length v8, v7

    if-lez v8, :no_custom_fonts

    const/4 v6, 0x0

    :custom_loop
    if-ge v6, v8, :custom_done

    aget-object v9, v7, v6

    check-cast v9, Ljava/lang/String;

    invoke-static {p0, v9}, Ldev/fotok/bridge/FoTokFontPreviewRow;->create(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v10

    invoke-static {p0, v10}, Ldev/fotok/bridge/FoTokUi;->styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V

    new-instance v11, Ldev/fotok/bridge/FoTokFontCustomClick;

    invoke-direct {v11, p0, v9}, Ldev/fotok/bridge/FoTokFontCustomClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10, v11}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v12, v8, -0x1

    if-ge v6, v12, :custom_add_div

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :custom_add_div
    add-int/lit8 v6, v6, 0x1

    goto :custom_loop

    :custom_done
    goto :custom_end

    :no_custom_fonts
    const-string v6, "Загрузите свой шрифт, чтобы добавить его сюда"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v7

    const/16 v8, 0xd

    invoke-static {p0, v6, v8, v7, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x8

    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xc

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v6, v7, v8, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :custom_end
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD 3: СИСТЕМНЫЕ ШРИФТЫ
    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v5

    const-string v6, "\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0435 \u0448\u0440\u0438\u0444\u0442\u044b" # Системные шрифты

    const/16 v8, 0xe

    invoke-static {p0, v6, v8, v5, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x8

    invoke-static {p0, v6}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v8, 0x4

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v9, 0xa

    invoke-static {p0, v9}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v5, v6, v8, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokFont;->systemFonts()Ljava/util/List;

    move-result-object v6

    if-nez v6, :load_list

    goto/16 :add_sys_card

    :load_list
    invoke-interface {v6}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v8

    array-length v9, v8

    if-lez v9, :fallback

    const/4 v10, 0x0

    :loop
    if-ge v10, v9, :done

    aget-object v11, v8, v10

    check-cast v11, Ljava/lang/String;

    invoke-static {p0, v11}, Ldev/fotok/bridge/FoTokFontPreviewRow;->create(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-static {p0, v12}, Ldev/fotok/bridge/FoTokUi;->styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V

    new-instance v13, Ldev/fotok/bridge/FoTokSystemFontClick;

    invoke-direct {v13, p0, v11}, Ldev/fotok/bridge/FoTokSystemFontClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v12, v9, -0x1

    if-ge v10, v12, :add_div

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :add_div
    add-int/lit8 v10, v10, 0x1

    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catch

    :catch
    # Fail-safe default rows if reading fonts fails
    # If system folder scan returns no rows, also show a single fallback font.
    goto :fallback

    :fallback
    const-string v9, "/system/fonts/NotoSans-Regular.ttf"

    invoke-static {p0, v9}, Ldev/fotok/bridge/FoTokFontPreviewRow;->create(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    invoke-static {p0, v6}, Ldev/fotok/bridge/FoTokUi;->styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V

    new-instance v8, Ldev/fotok/bridge/FoTokSystemFontClick;

    invoke-direct {v8, p0, v9}, Ldev/fotok/bridge/FoTokSystemFontClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :done
    :add_sys_card
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private static fontToolbar(Landroid/app/Activity;Z)Landroid/view/View;
    .registers 12

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->statusBarHeight(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x38

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v1, 0x4

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v4, 0x10

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v1, v2, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v4, "\u2039"

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v5

    const/16 v6, 0x24

    invoke-static {p0, v4, v6, v5, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x30

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumWidth(I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->applySelectableForeground(Landroid/content/Context;Landroid/view/View;)V

    new-instance v7, Ldev/fotok/bridge/FoTokActivityFinishClick;

    invoke-direct {v7, p0}, Ldev/fotok/bridge/FoTokActivityFinishClick;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "\u0428\u0440\u0438\u0444\u0442\u044b"

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v5

    const/16 v7, 0x14

    invoke-static {p0, v4, v7, v5, v6}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->toolbarDivider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method
