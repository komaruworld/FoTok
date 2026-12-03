.class public final Ldev/fotok/bridge/FoTokSettingsIconDrawable;
.super Landroid/graphics/drawable/DrawableWrapper;
.source "FoTokSettingsIconDrawable.java"

.field private final bitmapBounds:Landroid/graphics/Rect;

.field private final bitmapPaint:Landroid/graphics/Paint;

.field private colorFilter:Landroid/graphics/ColorFilter;

.field private final context:Landroid/content/Context;

.field private currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

.field private currentPack:Ljava/lang/String;

.field private final hasFilledState:Z

.field private final maxSourceSize:F

.field private final slot:Ljava/lang/String;

.field private sourceBitmap:Landroid/graphics/Bitmap;

.field private tint:Landroid/content/res/ColorStateList;

.field private tintMode:Landroid/graphics/PorterDuff$Mode;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 6

    invoke-direct {p0, p3}, Landroid/graphics/drawable/DrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tintMode:Landroid/graphics/PorterDuff$Mode;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->bitmapPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->bitmapBounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1d

    move-object v0, p1

    :cond_1d
    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->slot:Ljava/lang/String;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokIconRoles;->filledSlot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_29

    const/4 p2, 0x1

    goto :goto_2a

    :cond_29
    const/4 p2, 0x0

    :goto_2a
    iput-boolean p2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->hasFilledState:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41c00000    # 24.0f

    mul-float/2addr p1, p2

    iput p1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->maxSourceSize:F

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->colorFilter:Landroid/graphics/ColorFilter;

    return-void
.end method

.method private drawSourceGlyph(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V
    .registers 11

    invoke-virtual {p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->maxSourceSize:F

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_56

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentPack:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_56

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v1, :cond_56

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v0, :cond_87

    :cond_56
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float v4, v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    int-to-float v5, v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Canvas;->scale(FF)V

    iget v4, p2, Landroid/graphics/Rect;->left:I

    neg-int v4, v4

    int-to-float v4, v4

    iget v5, p2, Landroid/graphics/Rect;->top:I

    neg-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-super {p0, v3}, Landroid/graphics/drawable/DrawableWrapper;->draw(Landroid/graphics/Canvas;)V

    invoke-static {v2, p3}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->styleContour(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentPack:Ljava/lang/String;

    :cond_87
    invoke-virtual {p2}, Landroid/graphics/Rect;->exactCenterX()F

    move-result p3

    int-to-float v2, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    sub-float/2addr p3, v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p2

    int-to-float v2, v0

    mul-float/2addr v2, v3

    sub-float/2addr p2, v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->bitmapBounds:Landroid/graphics/Rect;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3, v1, v0}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    iget-object p3, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->bitmapBounds:Landroid/graphics/Rect;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method private static styleContour(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 18

    move-object/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const/4 v9, 0x3

    if-lt v3, v9, :cond_118

    if-ge v7, v9, :cond_11

    goto/16 :goto_118

    :cond_11
    mul-int v10, v3, v7

    new-array v2, v10, [I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v4, v3

    const/4 v3, 0x0

    move v8, v7

    move v7, v4

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    nop

    nop

    const/4 v1, 0x0

    move v3, v1

    move v5, v3

    move v6, v5

    :goto_26
    if-ge v3, v10, :cond_39

    aget v7, v2, v3

    invoke-static {v7}, Landroid/graphics/Color;->alpha(I)I

    move-result v11

    if-le v11, v5, :cond_36

    nop

    invoke-static {v7}, Landroid/graphics/Color;->alpha(I)I

    move-result v5

    move v6, v7

    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    :cond_39
    if-nez v5, :cond_3c

    return-void

    :cond_3c
    nop

    :goto_3d
    const/4 v3, 0x1

    if-ge v1, v10, :cond_83

    aget v7, v2, v1

    invoke-static {v7}, Landroid/graphics/Color;->alpha(I)I

    move-result v11

    div-int/lit8 v12, v5, 0x3

    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-ge v11, v3, :cond_4f

    goto :goto_7f

    :cond_4f
    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v11

    sub-int/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v11, 0xc

    if-gt v3, v11, :cond_82

    invoke-static {v7}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v12

    sub-int/2addr v3, v12

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v11, :cond_82

    invoke-static {v7}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    sub-int/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-le v3, v11, :cond_7f

    goto :goto_82

    :cond_7f
    :goto_7f
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_82
    :goto_82
    return-void

    :cond_83
    const-string v1, "solar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "fontawesome"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_94

    const/16 v0, 0x60

    goto :goto_9b

    :cond_94
    if-eqz v1, :cond_99

    const/16 v0, 0x48

    goto :goto_9b

    :cond_99
    const/16 v0, 0x28

    :goto_9b
    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    move v7, v3

    :goto_a2
    add-int/lit8 v9, v8, -0x1

    if-ge v7, v9, :cond_10b

    move v9, v3

    :goto_a7
    add-int/lit8 v10, v4, -0x1

    if-ge v9, v10, :cond_108

    mul-int v10, v7, v4

    add-int/2addr v10, v9

    aget v11, v2, v10

    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v11

    add-int/lit8 v12, v10, -0x1

    aget v12, v2, v12

    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    add-int/lit8 v13, v10, 0x1

    aget v13, v2, v13

    invoke-static {v13}, Landroid/graphics/Color;->alpha(I)I

    move-result v13

    sub-int v14, v10, v4

    aget v14, v2, v14

    invoke-static {v14}, Landroid/graphics/Color;->alpha(I)I

    move-result v14

    add-int v15, v10, v4

    aget v15, v2, v15

    invoke-static {v15}, Landroid/graphics/Color;->alpha(I)I

    move-result v15

    if-eqz v1, :cond_e3

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    goto :goto_ef

    :cond_e3
    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    :goto_ef
    if-eqz v1, :cond_f3

    if-lt v12, v11, :cond_f7

    :cond_f3
    if-nez v1, :cond_105

    if-le v12, v11, :cond_105

    :cond_f7
    const v13, 0xffffff

    and-int/2addr v13, v6

    sub-int/2addr v12, v11

    mul-int/2addr v12, v0

    div-int/lit16 v12, v12, 0x100

    add-int/2addr v11, v12

    shl-int/lit8 v11, v11, 0x18

    or-int/2addr v11, v13

    aput v11, v5, v10

    :cond_105
    add-int/lit8 v9, v9, 0x1

    goto :goto_a7

    :cond_108
    add-int/lit8 v7, v7, 0x1

    goto :goto_a2

    :cond_10b
    move v3, v4

    const/4 v4, 0x0

    move-object v1, v5

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object/from16 v0, p0

    move v7, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void

    :cond_118
    :goto_118
    return-void
.end method

.method private updateColor()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    if-nez v0, :cond_8

    return-void

    :cond_8
    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->colorFilter:Landroid/graphics/ColorFilter;

    if-nez v0, :cond_2c

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_2c

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tintMode:Landroid/graphics/PorterDuff$Mode;

    if-eqz v1, :cond_2c

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->getState()[I

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tintMode:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v0, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    move-object v0, v1

    :cond_2c
    iget-object v1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-virtual {v1, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->invalidateSelf()V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->context:Landroid/content/Context;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedPack(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_12
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    const-string v2, "original_glyph"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->slot:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-direct {p0, p1, v1, v0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->drawSourceGlyph(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V

    return-void

    :cond_24
    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentPack:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    new-instance v2, Ldev/fotok/bridge/FoTokIconDrawable;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->slot:Ljava/lang/String;

    invoke-direct {v2, v0, v3}, Ldev/fotok/bridge/FoTokIconDrawable;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentPack:Ljava/lang/String;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->getAlpha()I

    move-result v2

    invoke-virtual {v0, v2}, Ldev/fotok/bridge/FoTokIconDrawable;->setAlpha(I)V

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->updateColor()V

    :cond_43
    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-virtual {v0, v1}, Ldev/fotok/bridge/FoTokIconDrawable;->setBounds(Landroid/graphics/Rect;)V

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->hasFilledState:Z

    if-eqz v0, :cond_64

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->getState()[I

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconRoles;->isActive([I)Z

    move-result v0

    if-nez v0, :cond_62

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->slot:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokIconRoles;->activeTab(Landroid/graphics/drawable/Drawable$Callback;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    :cond_62
    const/4 v0, 0x1

    goto :goto_65

    :cond_64
    const/4 v0, 0x0

    :goto_65
    iget-object v1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-virtual {v1, p1, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->drawForState(Landroid/graphics/Canvas;Z)V

    return-void
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public isStateful()Z
    .registers 2

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->hasFilledState:Z

    if-nez v0, :cond_19

    invoke-super {p0}, Landroid/graphics/drawable/DrawableWrapper;->isStateful()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 v0, 0x0

    goto :goto_1a

    :cond_19
    :goto_19
    const/4 v0, 0x1

    :goto_1a
    return v0
.end method

.method protected onStateChange([I)Z
    .registers 4

    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->onStateChange([I)Z

    move-result p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->updateColor()V

    move p1, v1

    :cond_15
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->hasFilledState:Z

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->invalidateSelf()V

    :cond_1c
    if-nez p1, :cond_24

    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->hasFilledState:Z

    if-eqz p1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :cond_24
    :goto_24
    return v1
.end method

.method public setAlpha(I)V
    .registers 3

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->getAlpha()I

    move-result v0

    if-ne v0, p1, :cond_7

    return-void

    :cond_7
    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->setAlpha(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->sourceBitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    if-eqz v0, :cond_16

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->currentIcon:Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-virtual {v0, p1}, Ldev/fotok/bridge/FoTokIconDrawable;->setAlpha(I)V

    :cond_16
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->colorFilter:Landroid/graphics/ColorFilter;

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->setColorFilter(Landroid/graphics/ColorFilter;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->colorFilter:Landroid/graphics/ColorFilter;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->updateColor()V

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->setTintList(Landroid/content/res/ColorStateList;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tint:Landroid/content/res/ColorStateList;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->updateColor()V

    return-void
.end method

.method public setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->tintMode:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;->updateColor()V

    return-void
.end method
