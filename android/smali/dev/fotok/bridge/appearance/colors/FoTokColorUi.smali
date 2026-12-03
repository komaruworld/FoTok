.class public final Ldev/fotok/bridge/FoTokColorUi;
.super Ljava/lang/Object;
.source "FoTokColorUi.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static colorPage(Landroid/app/Activity;)Landroid/view/View;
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

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokColorUi;->colorToolbar(Landroid/app/Activity;Z)Landroid/view/View;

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

    # CARD 1: HEX color entry.
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "HEX \u0446\u0432\u0435\u0442"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v7

    const/16 v8, 0x10

    invoke-static {p0, v6, v8, v7, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xe

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v8, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "\u0412\u0432\u0435\u0434\u0438 \u0441\u0432\u043e\u0439 \u0446\u0432\u0435\u0442 \u0438\u043b\u0438 \u043e\u0441\u0442\u0430\u0432\u044c \u0433\u043e\u0442\u043e\u0432\u044b\u0439"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v7

    const/16 v8, 0xd

    invoke-static {p0, v6, v8, v7, v9}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v8, 0x4

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v10, 0xc

    invoke-static {p0, v10}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v6, v7, v8, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v7, "#FF2D55"

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->colorHex(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v7

    const/16 v8, 0x8

    invoke-static {p0, v7, v8}, Ldev/fotok/bridge/FoTokUi;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, 0xc

    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v6, v7, v8, v7, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x10

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 v8, 0x4

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v7, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u0446\u0432\u0435\u0442"

    const-string v8, "\u0424\u043e\u0440\u043c\u0430\u0442 #RRGGBB \u0438\u043b\u0438 RRGGBB"

    new-instance v10, Ldev/fotok/bridge/FoTokColorApplyClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorApplyClick;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD 2: preset colors.
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const v6, 0xffff3b30

    const-string v7, "\u041a\u0440\u0430\u0441\u043d\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FF3B30"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffff9500

    const-string v7, "\u041e\u0440\u0430\u043d\u0436\u0435\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FF9500"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff34c759

    const-string v7, "\u0417\u0435\u043b\u0435\u043d\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#34C759"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff00e5ff

    const-string v7, "\u0411\u0438\u0440\u044e\u0437\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#00E5FF"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffff4fd8

    const-string v7, "\u0420\u043e\u0437\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FF4FD8"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff5856d6

    const-string v7, "\u0418\u043d\u0434\u0438\u0433\u043e"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#5856D6"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff8e8e93

    const-string v7, "\u0413\u0440\u0430\u0444\u0438\u0442"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#8E8E93"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffff6f61

    const-string v7, "\u041a\u043e\u0440\u0430\u043b\u043b\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FF6F61"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffc2185b

    const-string v7, "\u041c\u0430\u043b\u0438\u043d\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#C2185B"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffb388ff

    const-string v7, "\u041b\u0430\u0432\u0430\u043d\u0434\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#B388FF"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffffd700

    const-string v7, "\u0417\u043e\u043b\u043e\u0442\u043e"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FFD700"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff80deea

    const-string v7, "\u041b\u0435\u0434\u044f\u043d\u043e\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#80DEEA"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffaeea00

    const-string v7, "\u041b\u0430\u0439\u043c"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#AEEA00"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffff2d55

    const-string v7, "TikTok \u0440\u043e\u0437\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FF2D55"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff7c4dff

    const-string v7, "\u0424\u0438\u043e\u043b\u0435\u0442\u043e\u0432\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#7C4DFF"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff1d9bf0

    const-string v7, "\u0421\u0438\u043d\u0438\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#1D9BF0"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xff00c896

    const-string v7, "\u041c\u044f\u0442\u043d\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#00C896"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, 0xffffc107

    const-string v7, "\u0416\u0435\u043b\u0442\u044b\u0439"

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokAccent;->labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "#FFC107"

    new-instance v10, Ldev/fotok/bridge/FoTokColorPresetClick;

    invoke-direct {v10, p0, v6}, Ldev/fotok/bridge/FoTokColorPresetClick;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v7, v8, v10, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD 3: color scope.
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    move-object v6, p0

    const-string v7, "\u041b\u0430\u0439\u043a\u0438"

    const-string v8, "\u0421\u0435\u0440\u0434\u0435\u0447\u043a\u0438 \u0432 \u043b\u0435\u043d\u0442\u0435 \u0438 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u044f\u0445"

    const-string v9, "fotok.accent.likes"

    const/4 v10, 0x1

    move v11, v0

    invoke-static/range {v6 .. v11}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v6, p0

    const-string v7, "\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0435"

    const-string v8, "\u0421\u0447\u0451\u0442\u0447\u0438\u043a \u043d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u0445 \u043d\u0430 \u043d\u0438\u0436\u043d\u0435\u0439 \u043f\u0430\u043d\u0435\u043b\u0438"

    const-string v9, "fotok.accent.inbox"

    const/4 v10, 0x0

    move v11, v0

    invoke-static/range {v6 .. v11}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v6, p0

    const-string v7, "\u041f\u043e\u0434\u043f\u0438\u0441\u043a\u0430"

    const-string v8, "\u041f\u043b\u044e\u0441 \u043d\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u0435 \u0430\u0432\u0442\u043e\u0440\u0430 \u0432 \u043b\u0435\u043d\u0442\u0435"

    const-string v9, "fotok.accent.follow"

    const/4 v10, 0x0

    move v11, v0

    invoke-static/range {v6 .. v11}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD 4: reset and restart.
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v6, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0446\u0432\u0435\u0442"

    const/4 v7, 0x0

    new-instance v8, Ldev/fotok/bridge/FoTokColorResetClick;

    invoke-direct {v8, p0}, Ldev/fotok/bridge/FoTokColorResetClick;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v6, v7, v8, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c TikTok"

    const-string v7, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u0446\u0432\u0435\u0442 \u0432\u043e \u0432\u0441\u0435\u043c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438"

    new-instance v8, Ldev/fotok/bridge/FoTokRestartClick;

    invoke-direct {v8, p0}, Ldev/fotok/bridge/FoTokRestartClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v6, v7, v8, v0}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x10

    invoke-static {p0, v4, v5}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v5, "* \u0414\u043b\u044f \u043b\u0430\u0439\u043a\u043e\u0432 \u0438 \u0447\u0430\u0441\u0442\u0438 TikTok-\u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 \u043d\u0443\u0436\u0435\u043d \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v0

    const/16 v6, 0xb

    const/4 v7, 0x0

    invoke-static {p0, v5, v6, v0, v7}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v5, 0x11

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private static colorToolbar(Landroid/app/Activity;Z)Landroid/view/View;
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

    const-string v4, "\u0426\u0432\u0435\u0442\u0430"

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
