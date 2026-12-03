.class public final Ldev/fotok/bridge/FoTokIconPackUi;
.super Ljava/lang/Object;
.source "FoTokIconPackUi.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addChoice(Landroid/widget/LinearLayout;Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Ldev/fotok/bridge/FoTokIconPackClick;

    invoke-direct {v0, p1, p5}, Ldev/fotok/bridge/FoTokIconPackClick;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-static {p1, p3, p4, v0, p2}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static iconCard(Landroid/app/Activity;Z)Landroid/view/View;
    .registers 12

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const/16 v1, 0x10

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v2

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v7

    const-string v3, "\u0418\u043a\u043e\u043d\u043a\u0438"

    const/4 v4, 0x1

    invoke-static {p0, v3, v1, v2, v4}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    const/16 v8, 0xe

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v9, 0x0

    invoke-virtual {v1, v6, v2, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u043d\u043e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xd

    invoke-static {p0, v1, v2, v7, v9}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    nop

    const/4 v2, 0x6

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x8

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v6, v2, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "\u0428\u0442\u0430\u0442\u043d\u044b\u0435 \u0438\u043a\u043e\u043d\u043a\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    const-string v5, "default"

    const-string v3, "\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u044b\u0435 TikTok-\u0438\u043a\u043e\u043d\u043a\u0438"

    move-object v1, p0

    move v2, p1

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokIconPackUi;->addChoice(Landroid/widget/LinearLayout;Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Rounded SVG-\u0438\u043a\u043e\u043d\u043a\u0438 Material Design 3"

    const-string v5, "material"

    const-string v3, "Material Symbols"

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokIconPackUi;->addChoice(Landroid/widget/LinearLayout;Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "TikTok SVG \u0438\u0437 Simple Icons, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 UI-\u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f \u0432 \u0435\u0434\u0438\u043d\u043e\u043c \u0441\u0442\u0438\u043b\u0435 Material"

    const-string v5, "simple"

    const-string v3, "Simple Icons + Material UI"

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokIconPackUi;->addChoice(Landroid/widget/LinearLayout;Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "\u041d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u044b\u0435 SVG-\u0438\u043a\u043e\u043d\u043a\u0438 Font Awesome Free"

    const-string v5, "fontawesome"

    const-string v3, "Font Awesome"

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokIconPackUi;->addChoice(Landroid/widget/LinearLayout;Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Solar Outline \u043e\u0442 480 Design \u00b7 \u0430\u043a\u043a\u0443\u0440\u0430\u0442\u043d\u044b\u0435 \u043a\u043e\u043d\u0442\u0443\u0440\u043d\u044b\u0435 SVG-\u0438\u043a\u043e\u043d\u043a\u0438"

    const-string v5, "solar"

    const-string v3, "Solar Icons (480 Design)"

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokIconPackUi;->addChoice(Landroid/widget/LinearLayout;Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "Material Symbols \u2014 Apache 2.0 \u00b7 Simple Icons \u2014 CC0 \u00b7 Font Awesome Free \u2014 CC BY 4.0 \u00b7 Solar Icons by 480 Design \u2014 CC BY 4.0"

    const/16 p1, 0xc

    invoke-static {v1, p0, p1, v7, v9}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p0

    nop

    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {v1, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v6, p1, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public static iconPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 6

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

    move-result v2

    invoke-virtual {v4, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackUi;->iconCard(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {p0, v4, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method
