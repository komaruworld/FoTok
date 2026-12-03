.class public final Ldev/fotok/bridge/FoTokSmartUi;
.super Ljava/lang/Object;
.source "FoTokSmartUi.java"

.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static smartPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 10

    .line 14
    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    .line 15
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 16
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 17
    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 18
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartUi;->smartToolbar(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 20
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 21
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 23
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 24
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 25
    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 26
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 28
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    new-instance v6, Ldev/fotok/bridge/FoTokBetaFlagsClick;

    invoke-direct {v6, p0}, Ldev/fotok/bridge/FoTokBetaFlagsClick;-><init>(Landroid/content/Context;)V

    const-string v7, "A/B flags"

    const-string v8, "Test selected SettingsManager default=false switches"

    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Ldev/fotok/bridge/FoTokTokenNotice;
    invoke-direct {v6}, Ldev/fotok/bridge/FoTokTokenNotice;-><init>()V
    const-string v7, "Скопировать токен"
    const-string v8, "JSON текущей сессии"
    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 31
    new-instance v6, Ldev/fotok/bridge/FoTokSmartClick;

    invoke-direct {v6, p0}, Ldev/fotok/bridge/FoTokSmartClick;-><init>(Landroid/content/Context;)V

    const-string v7, "JSON-\u0445\u0443\u043a\u0438"

    const/4 v8, 0x0

    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartUi;->jsonMenuToggleRow(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 33
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartUi;->inspectorToggleRow(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartUi;->httpLogToggleRow(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartUi;->rssToggleRow(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    new-instance v6, Ldev/fotok/bridge/FoTokRssUiClick;

    const/4 v7, 0x0

    invoke-direct {v6, p0, v7}, Ldev/fotok/bridge/FoTokRssUiClick;-><init>(Landroid/content/Context;I)V

    const-string v7, "\u0418\u0441\u0442\u043e\u0447\u043d\u0438\u043a\u0438 RSS"

    const-string v8, "\u0421\u0441\u044b\u043b\u043a\u0438 \u0447\u0435\u0440\u0435\u0437 \u0437\u0430\u043f\u044f\u0442\u0443\u044e. \u041f\u0443\u0441\u0442\u043e: FoTok news"

    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 36
    new-instance v6, Ldev/fotok/bridge/FoTokRssUiClick;

    const/4 v7, 0x1

    invoke-direct {v6, p0, v7}, Ldev/fotok/bridge/FoTokRssUiClick;-><init>(Landroid/content/Context;I)V

    const-string v7, "FoTok news"

    const-string v8, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u043e\u0432\u043e\u0441\u0442\u0435\u0439 \u0447\u0435\u0440\u0435\u0437 RSS"

    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 39
    new-instance v6, Ldev/fotok/bridge/FoTokRssCheckClick;

    invoke-direct {v6, p0}, Ldev/fotok/bridge/FoTokRssCheckClick;-><init>(Landroid/content/Context;)V

    const-string v7, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043d\u043e\u0432\u043e\u0441\u0442\u0438"

    const-string v8, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c RSS \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-static {p0, v7, v8, v6, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 46
    invoke-static {p0, v4, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 47
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 48
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {p0, v4, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    return-object v1
.end method

.method private static httpLogToggleRow(Landroid/content/Context;Z)Landroid/view/View;
    .registers 8

    move-object v0, p0

    const-string v1, "HTTP/WS logcat"

    const-string v2, "URL, headers and payload in logcat"

    const-string v3, "fotok.http_log.enabled"

    const/4 v4, 0x0

    move v5, p1

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static jsonMenuToggleRow(Landroid/content/Context;Z)Landroid/view/View;
    .registers 8

    move-object v0, p0

    const-string v1, "JSON \u0432 \u043c\u0435\u043d\u044e"

    const-string v2, "\u041a\u043d\u043e\u043f\u043a\u0430 JSON \u0432 \u043c\u0435\u043d\u044e \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439, \u043a\u043e\u043f\u0438\u0440\u0443\u0435\u0442 full debug object"

    const-string v3, "fotok.json_menu.enabled"

    const/4 v4, 0x1

    move v5, p1

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static inspectorToggleRow(Landroid/content/Context;Z)Landroid/view/View;
    .registers 8

    move-object v0, p0

    const-string v1, "UI \u0438\u043d\u0441\u043f\u0435\u043a\u0442\u043e\u0440"

    const-string v2, "\u041a\u043e\u043f\u0438\u0440\u0443\u0435\u0442 smali, id \u0438 \u043a\u043e\u043e\u0440\u0434\u0438\u043d\u0430\u0442\u044b \u043a\u0430\u0441\u0430\u043d\u0438\u044f"

    const-string v3, "fotok.view_inspector"

    const/4 v4, 0x0

    move v5, p1

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static rssToggleRow(Landroid/content/Context;Z)Landroid/view/View;
    .registers 8

    move-object v0, p0

    const-string v1, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438 RSS"

    const-string v2, "\u0418\u043d\u0431\u043e\u043a\u0441 \u0438 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f FoTok news"

    const-string v3, "fotok.rss.enabled"

    const/4 v4, 0x0

    move v5, p1

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static smartToolbar(Landroid/app/Activity;Z)Landroid/view/View;
    .registers 9

    .line 56
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 57
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 59
    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->statusBarHeight(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 64
    const/16 v5, 0x38

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 65
    const/4 v5, 0x4

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v5, v3, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 67
    const/16 v4, 0x24

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v5

    const-string v6, "\u2039"

    invoke-static {p0, v6, v4, v5, v3}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 68
    const/16 v5, 0x30

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 69
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumWidth(I)V

    .line 70
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 71
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 73
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 74
    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->applySelectableForeground(Landroid/content/Context;Landroid/view/View;)V

    .line 75
    new-instance v5, Ldev/fotok/bridge/FoTokActivityFinishClick;

    invoke-direct {v5, p0}, Ldev/fotok/bridge/FoTokActivityFinishClick;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    const/16 v4, 0x14

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v5

    const-string v6, "Beta \u0438 \u043e\u0442\u043b\u0430\u0434\u043a\u0430"

    invoke-static {p0, v6, v4, v5, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 79
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->toolbarDivider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    return-object v0
.end method
