.class public final Ldev/fotok/bridge/FoTokUi;
.super Ljava/lang/Object;
.source "FoTokUi.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isDarkMode(Landroid/content/Context;)Z
    .registers 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static getBgColor(Z)I
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :stock
    if-eqz p0, :wallpaper_light
    sget v1, Landroid/R$color;->system_accent1_900:I
    goto :wallpaper
    :wallpaper_light
    sget v1, Landroid/R$color;->system_accent1_10:I
    :wallpaper
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    return v0
    :stock

    if-eqz p0, :light

    const/16 p0, 0xf

    const/16 v0, 0xf

    const/16 v1, 0x11

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0

    :light
    const/16 p0, 0xf5

    const/16 v0, 0xf5

    const/16 v1, 0xf8

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static getCardColor(Z)I
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :stock
    if-eqz p0, :wallpaper_light
    sget v1, Landroid/R$color;->system_accent1_800:I
    goto :wallpaper
    :wallpaper_light
    sget v1, Landroid/R$color;->system_accent1_50:I
    :wallpaper
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    return v0
    :stock

    if-eqz p0, :light

    const/16 p0, 0x1a

    const/16 v0, 0x1a

    const/16 v1, 0x1d

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0

    :light
    const/16 p0, 0xff

    const/16 v0, 0xff

    const/16 v1, 0xff

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static getTextPrimaryColor(Z)I
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :stock
    if-eqz p0, :wallpaper_light
    sget v1, Landroid/R$color;->system_neutral1_50:I
    goto :wallpaper
    :wallpaper_light
    sget v1, Landroid/R$color;->system_neutral1_900:I
    :wallpaper
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    return v0
    :stock

    if-eqz p0, :light

    const/16 p0, 0xf0

    const/16 v0, 0xf0

    const/16 v1, 0xf5

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0

    :light
    const/16 p0, 0x14

    const/16 v0, 0x14

    const/16 v1, 0x19

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static getTextSecondaryColor(Z)I
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :stock
    if-eqz p0, :wallpaper_light
    sget v1, Landroid/R$color;->system_neutral2_200:I
    goto :wallpaper
    :wallpaper_light
    sget v1, Landroid/R$color;->system_neutral2_700:I
    :wallpaper
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    return v0
    :stock

    if-eqz p0, :light

    const/16 p0, 0xa0

    const/16 v0, 0xa0

    const/16 v1, 0xaa

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0

    :light
    const/16 p0, 0x6e

    const/16 v0, 0x6e

    const/16 v1, 0x78

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static getAccentColor(Z)I
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :stock
    if-eqz p0, :wallpaper_light
    sget v1, Landroid/R$color;->system_accent1_200:I
    goto :wallpaper
    :wallpaper_light
    sget v1, Landroid/R$color;->system_accent1_600:I
    :wallpaper
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    return v0
    :stock

    if-eqz p0, :light

    const/16 p0, 0xc8

    const/16 v0, 0xb4

    const/16 v1, 0xff

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0

    :light
    const/16 p0, 0x64

    const/16 v0, 0x50

    const/16 v1, 0xb4

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static getDividerColor(Z)I
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :stock
    if-eqz p0, :wallpaper_light
    sget v1, Landroid/R$color;->system_neutral2_800:I
    goto :wallpaper
    :wallpaper_light
    sget v1, Landroid/R$color;->system_neutral2_100:I
    :wallpaper
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    return v0
    :stock

    if-eqz p0, :light

    const/16 p0, 0x28

    const/16 v0, 0x28

    const/16 v1, 0x2c

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0

    :light
    const/16 p0, 0xe6

    const/16 v0, 0xe6

    const/16 v1, 0xeb

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static rgb(III)I
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static dp(Landroid/content/Context;I)I
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static statusBarHeight(Landroid/content/Context;)I
    .registers 5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :zero

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :zero
    const/4 p0, 0x0

    return p0
.end method

.method public static background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method public static cardBackground(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getCardColor(Z)I

    move-result v0

    const/16 v1, 0xc

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokUi;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->resolveInterface(Landroid/content/Context;)I

    move-result v2

    if-eqz v2, :default_stroke

    move p0, v2

    goto :set_stroke

    :default_stroke
    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getDividerColor(Z)I

    move-result p0

    :set_stroke
    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method public static applySelectableForeground(Landroid/content/Context;Landroid/view/View;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x101030e

    aput v2, v0, v1

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public static styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->applySelectableForeground(Landroid/content/Context;Landroid/view/View;)V

    const/16 v0, 0x40

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setMinimumHeight(I)V

    return-void
.end method

.method public static styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 4

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->cardBackground(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    return-void
.end method

.method public static addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V
    .registers 6

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;
    .registers 6

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-eqz p4, :done

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :done
    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->apply(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public static toolbar(Landroid/app/Activity;Z)Landroid/view/View;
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

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x38

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v3, 0x4

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x4

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v3, "\u2039"

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    const/16 v6, 0x24

    invoke-static {p0, v3, v6, v4, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x30

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMinimumWidth(I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->applySelectableForeground(Landroid/content/Context;Landroid/view/View;)V

    new-instance v7, Ldev/fotok/bridge/FoTokActivityFinishClick;

    invoke-direct {v7, p0}, Ldev/fotok/bridge/FoTokActivityFinishClick;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "FoTok"

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    const/16 v7, 0x14

    invoke-static {p0, v3, v7, v4, v6}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Balance the fixed-width back button so the title stays centered on screen.
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x30

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->toolbarDivider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public static toolbarDivider(Landroid/content/Context;Z)Landroid/view/View;
    .registers 5

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->resolveInterface(Landroid/content/Context;)I

    move-result v1

    if-nez v1, :set_color

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getDividerColor(Z)I

    move-result v1

    :set_color
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-direct {p1, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static divider(Landroid/content/Context;Z)Landroid/view/View;
    .registers 6

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getDividerColor(Z)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x10

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    .registers 13

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xc

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x1

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p5}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    const/16 v5, 0x10

    invoke-static {p0, p1, v5, v4, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p5}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p1

    const/16 v4, 0xd

    invoke-static {p0, p2, v4, p1, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x4

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, p2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/Switch;

    invoke-direct {p1, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setClickable(Z)V

    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setFocusable(Z)V

    const-string p2, "fotok"

    invoke-virtual {p0, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2, p3, p4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Ldev/fotok/bridge/FoTokToggleClick;

    invoke-direct {p2, p0, p3, p4, p1}, Ldev/fotok/bridge/FoTokToggleClick;-><init>(Landroid/content/Context;Ljava/lang/String;ZLandroid/widget/Switch;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public static actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;
    .registers 11

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xc

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x1

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p4}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {p0, p1, v4, v3, v2}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :add_sub

    invoke-static {p4}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p1

    const/16 v3, 0xd

    invoke-static {p0, p2, v3, p1, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x4

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :add_sub
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string p1, "\u203a"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->resolveInterface(Landroid/content/Context;)I

    move-result v3

    if-eqz v3, :default_arrow_color

    move p2, v3

    goto :create_arrow

    :default_arrow_color
    invoke-static {p4}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p2

    :create_arrow
    const/16 p3, 0x18

    invoke-static {p0, p1, p3, p2, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p0

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static regionRow(Landroid/content/Context;Z)Landroid/view/View;
    .registers 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v2

    const-string v3, "Регион*"

    const/16 v4, 0x10

    invoke-static {p0, v3, v4, v2, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v2

    const-string v3, "ISO-код страны: UA, US, RU, DE, JP"

    const/16 v4, 0xd

    const/4 v5, 0x0

    invoke-static {p0, v3, v4, v2, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0xa

    invoke-static {p0, v0, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v3, "UA"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result p1

    const/16 v4, 0x8

    invoke-static {p0, p1, v4}, Ldev/fotok/bridge/FoTokUi;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0xc

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p1

    const/16 v4, 0xa

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, p1, v4, p1, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    const-string p1, "fotok"

    invoke-virtual {p0, p1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v4, "fotok.region"

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    new-instance p1, Ldev/fotok/bridge/FoTokRegionTextWatcher;

    invoke-direct {p1, p0}, Ldev/fotok/bridge/FoTokRegionTextWatcher;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static streakStickerIdRow(Landroid/content/Context;Z)Landroid/view/View;
    .registers 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v2

    const-string v3, "ID стикера"

    const/16 v4, 0x10

    invoke-static {p0, v3, v4, v2, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v2

    const-string v3, "Числовой ID стикера для автострика"

    const/16 v4, 0xd

    const/4 v5, 0x0

    invoke-static {p0, v3, v4, v2, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0xa

    invoke-static {p0, v0, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    const-string v3, "44538806787"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result p1

    const/16 v4, 0x8

    invoke-static {p0, p1, v4}, Ldev/fotok/bridge/FoTokUi;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0xc

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p1

    const/16 v4, 0xa

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, p1, v4, p1, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    const-string p1, "fotok"

    invoke-virtual {p0, p1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokStreakStickerId;->displayValue(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    new-instance p1, Ldev/fotok/bridge/FoTokStreakStickerId;

    invoke-direct {p1, p0}, Ldev/fotok/bridge/FoTokStreakStickerId;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static settingsPage(Landroid/app/Activity;)Landroid/view/View;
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
    const/16 v3, 0x10
    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual {v9, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    move-object v1, p0
    move v6, v0

    # CARD: ФИЛЬТР ЛЕНТЫ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть рекламу*"
    const-string v3, "Реклама в ленте"
    const-string v4, "fotok.ads"
    const/4 v5, 0x1
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v11
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть AI-кнопку*"
    const-string v3, "Кнопка чата AI в ленте"
    const-string v4, "fotok.ai_button"
    const/4 v5, 0x0
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v11
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть фото в ленте*"
    const-string v3, "Фото в ленте"
    const-string v4, "fotok.photo"
    const/4 v5, 0x0
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v11
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть видео*"
    const-string v3, "Видео в ленте"
    const-string v4, "fotok.video"
    const/4 v5, 0x0
    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;
    move-result-object v11
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # LIVE toggle (marked *)
    const-string v2, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c LIVE*"

    const-string v3, "LIVE \u0432 \u043b\u0435\u043d\u0442\u0435"

    const-string v4, "fotok.stream"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ФИЛЬТРАЦИЯ КОММЕНТАРИЕВ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Фильтрация комментариев"

    const-string v3, "Медиа отдельно; правила по словам, длине и счётчикам"

    new-instance v4, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: СЧЁТЧИКИ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Скрыть просмотры"

    const-string v3, "Число просмотров видео"

    const-string v4, "fotok.hide_count.views"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть лайки"

    const-string v3, "Число лайков видео и комментариев"

    const-string v4, "fotok.hide_count.likes"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть комментарии"

    const-string v3, "Число комментариев под видео"

    const-string v4, "fotok.hide_count.comments"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть ответы"

    const-string v3, "Число ответов на комментарии"

    const-string v4, "fotok.hide_count.replies"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть репосты"

    const-string v3, "Число репостов и отправок"

    const-string v4, "fotok.hide_count.reposts"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Скрыть сохранения"

    const-string v3, "Число добавлений видео в избранное"

    const-string v4, "fotok.hide_count.saves"

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ПРИВАТНОСТЬ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Приватность"

    const-string v3, "Онлайн-статус, сообщения, истории и профили"

    new-instance v4, Ldev/fotok/bridge/FoTokPrivacyOpenClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokPrivacyOpenClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: РЕГИОН
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->regionRow(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ЯЗЫК
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Язык"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokLanguage;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/fotok/bridge/FoTokLanguageClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokLanguageClick;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: АВТОСТРИК
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "\u0410\u0432\u0442\u043e\u0441\u0442\u0440\u0438\u043a*"

    const-string v3, "Автоматически продлевает серии"

    const-string v4, "fotok.autostreak"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ФУНКЦИИ TIKTOK
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "\u0410\u0432\u0442\u043e\u043f\u0435\u0440\u0435\u0432\u043e\u0434*"

    const-string v3, "\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438, \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f \u0438 DM"

    const-string v4, "fotok.quick.auto_translate"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ВЫБОР КАЧЕСТВА ВИДЕО
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Выбор качества видео"

    const-string v3, "Показывать варианты перед скачиванием"

    const-string v4, "fotok.download.ask_quality"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Статичные стикеры"

    const/4 v5, 0x0

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokStickerFormat;->summary(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/fotok/bridge/FoTokStickerFormatClick;

    invoke-direct {v4, p0, v5}, Ldev/fotok/bridge/FoTokStickerFormatClick;-><init>(Landroid/app/Activity;Z)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "Анимированные стикеры"

    const/4 v5, 0x1

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokStickerFormat;->summary(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/fotok/bridge/FoTokStickerFormatClick;

    invoke-direct {v4, p0, v5}, Ldev/fotok/bridge/FoTokStickerFormatClick;-><init>(Landroid/app/Activity;Z)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ИЗМЕНЕНИЕ ЦВЕТА
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0446\u0432\u0435\u0442 \u043b\u0430\u0439\u043a\u043e\u0432" # Изменить цвет лайков

    const-string v3, "\u0426\u0432\u0435\u0442\u0430 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430" # Цвета интерфейса

    new-instance v4, Ldev/fotok/bridge/FoTokColorMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokColorMenuClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10
    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ШРИФТЫ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "\u0428\u0440\u0438\u0444\u0442\u044b" # Шрифты

    const-string v3, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0438\u043b\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0448\u0440\u0438\u0444\u0442" # Выбрать или загрузить шрифт

    new-instance v4, Ldev/fotok/bridge/FoTokFontMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokFontMenuClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: БЕТА ФУНКЦИИ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "Beta"

    const-string v3, "RSS, A/B \u0438 \u043e\u0442\u043b\u0430\u0434\u043a\u0430" # RSS, A/B и отладка

    new-instance v4, Ldev/fotok/bridge/FoTokSmartMenuClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokSmartMenuClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # CARD: ПРИЛОЖЕНИЕ
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v10, v0}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    # Item: Перезапустить TikTok
    const-string v2, "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c TikTok" # Перезапустить TikTok

    const-string v3, "\u0427\u0442\u043e\u0431\u044b \u043f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438" # Чтобы применить настройки

    new-instance v4, Ldev/fotok/bridge/FoTokRestartClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokRestartClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Item: Логи приложения
    const-string v2, "\u041b\u043e\u0433\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    const-string v3, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 300 \u0441\u0442\u0440\u043e\u043a TikTok + FoTok"

    new-instance v4, Ldev/fotok/bridge/FoTokOpenLogsClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokOpenLogsClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Item: Инфо об устройстве
    const-string v2, "\u0418\u043d\u0444\u043e \u043e\u0431 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    const-string v3, "\u041c\u043e\u0434\u0435\u043b\u044c, Android \u0438 \u0432\u0435\u0440\u0441\u0438\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    new-instance v4, Ldev/fotok/bridge/FoTokDeviceInfoClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokDeviceInfoClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Item: Благодарности
    const-string v2, "\u0411\u043b\u0430\u0433\u043e\u0434\u0430\u0440\u043d\u043e\u0441\u0442\u0438"

    const/4 v3, 0x0

    new-instance v4, Ldev/fotok/bridge/FoTokCreditsClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokCreditsClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;
    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    # Item: Новости FoTok
    const-string v2, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438 FoTok"

    const-string v3, "\u041f\u043e\u0434\u043f\u0438\u0441\u044b\u0432\u0430\u0439\u0442\u0435\u0441\u044c"

    new-instance v4, Ldev/fotok/bridge/FoTokNewsClick;

    invoke-direct {v4, p0}, Ldev/fotok/bridge/FoTokNewsClick;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v2, v3, v4, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x10

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    # Notice text
    const-string v2, "* \u0422\u0440\u0435\u0431\u0443\u0435\u0442 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430 TikTok"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v0

    const/16 v3, 0xb

    const/4 v4, 0x0

    invoke-static {p0, v2, v3, v0, v4}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v2, 0x8

    invoke-static {p0, v9, v2}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    const-string v2, ""

    invoke-static {v6}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v3

    const/16 v4, 0xb

    const/4 v5, 0x0

    invoke-static {p0, v2, v4, v3, v5}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokVersionText;->setFooterLabel(Landroid/widget/TextView;)V

    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v7
.end method
