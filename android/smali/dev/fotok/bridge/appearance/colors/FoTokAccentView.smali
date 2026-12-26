.class public final Ldev/fotok/bridge/FoTokAccentView;
.super Ljava/lang/Object;
.source "FoTokAccentView.java"


# static fields
.field private static final layerColors:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static likeFrameColor:I

.field private static likeFramePaint:Landroid/graphics/Paint;

.field private static repostAccent:I

.field private static repostColors:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokAccentView;->layerColors:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyBrandLayer(Landroid/view/View;I)V
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokAccentView;->layerColors:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez p1, :cond_17

    if-eqz v0, :cond_16

    sget-object p1, Ldev/fotok/bridge/FoTokAccentView;->layerColors:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_16
    return-void

    :cond_17
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_20

    return-void

    :cond_20
    const/4 v0, 0x2

    invoke-static {p1}, Ldev/fotok/bridge/FoTokAccentView;->brandPaint(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    sget-object v0, Ldev/fotok/bridge/FoTokAccentView;->layerColors:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static applyCommentLike(Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 3

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_2f

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2f

    :cond_d
    move-object p1, p0

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result p1

    if-nez p1, :cond_1b

    return-void

    :cond_1b
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_25

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_2e

    :cond_25
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_2e

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2e
    :goto_2e
    return-void

    :cond_2f
    :goto_2f
    return-void
.end method

.method public static applyCommentSend(Landroid/view/View;)V
    .registers 2

    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_13

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAccent;->elementColor(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAccentView;->applyBrandLayer(Landroid/view/View;I)V

    :cond_13
    return-void
.end method

.method public static applyCompactCommentLikeChild(Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 2

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentLike(Ljava/lang/Object;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static applyDoubleTapLikeDrawable(Landroid/widget/ImageView;)V
    .registers 3

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Landroid/widget/ImageView;->clearColorFilter()V

    goto :goto_13

    :cond_e
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :goto_13
    return-void
.end method

.method public static applyFollowBadge(Landroid/view/View;)V
    .registers 2

    if-eqz p0, :cond_b

    const-string v0, "fotok.accent.follow"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAccentView;->optionalColor(Landroid/view/View;Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAccentView;->applyBrandLayer(Landroid/view/View;I)V

    :cond_b
    return-void
.end method

.method public static applyFriendsDot(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 3

    const-string v0, "FRIENDS_TAB"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    sget-object p1, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;

    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokAccent;->elementColor(Landroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_1d

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_1d
    return-void
.end method

.method public static applyInboxBadge(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4

    if-eqz p0, :cond_3f

    const-string v0, "NOTIFICATION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    sget-object p1, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    if-eqz p1, :cond_1c

    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAccent;->elementColor(Landroid/content/Context;)I

    move-result v0

    goto :goto_22

    :cond_1c
    const-string v0, "fotok.accent.inbox"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAccentView;->optionalColor(Landroid/view/View;Ljava/lang/String;)I

    move-result v0

    :goto_22
    if-eqz v0, :cond_3f

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    if-eqz p1, :cond_3f

    invoke-static {v0}, Landroid/graphics/Color;->luminance(I)F

    move-result p1

    const v0, 0x3e374bc7    # 0.179f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_3b

    const/high16 p1, -0x1000000

    goto :goto_3c

    :cond_3b
    const/4 p1, -0x1

    :goto_3c
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3f
    return-void
.end method

.method public static applyLikeDrawablePairAfterStock(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result p0

    if-eqz p1, :cond_11

    if-eqz p0, :cond_11

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p0, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_11
    return-void
.end method

.method public static applyMainCommentLikeChild(Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 2

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentLike(Ljava/lang/Object;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static applyPhotoCommentLikeChild(Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 2

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentLike(Ljava/lang/Object;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static applyPhotoCommentLikeChildV2(Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 2

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentLike(Ljava/lang/Object;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static beginLikeFrame(Landroid/widget/ImageView;Landroid/graphics/Canvas;)I
    .registers 9

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, -0x1

    return p0

    :cond_c
    sget v1, Ldev/fotok/bridge/FoTokAccentView;->likeFrameColor:I

    if-eq v0, v1, :cond_18

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAccentView;->brandPaint(I)Landroid/graphics/Paint;

    move-result-object v1

    sput-object v1, Ldev/fotok/bridge/FoTokAccentView;->likeFramePaint:Landroid/graphics/Paint;

    sput v0, Ldev/fotok/bridge/FoTokAccentView;->likeFrameColor:I

    :cond_18
    invoke-virtual {p0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getHeight()I

    move-result p0

    int-to-float v5, p0

    sget-object v6, Ldev/fotok/bridge/FoTokAccentView;->likeFramePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p0

    return p0
.end method

.method private static brandPaint(I)Landroid/graphics/Paint;
    .registers 11

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    add-int/lit16 v0, v0, -0xfe

    int-to-float v0, v0

    const/high16 v1, 0x43520000    # 210.0f

    div-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x2c

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    add-int/lit8 p0, p0, -0x55

    int-to-float p0, p0

    div-float/2addr p0, v1

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v5, v0, v4

    neg-float v0, v0

    sub-float v6, v4, v2

    neg-float v7, p0

    const/16 v8, 0x14

    new-array v8, v8, [F

    const/4 v9, 0x0

    aput v5, v8, v9

    const/4 v5, 0x1

    aput v0, v8, v5

    const/4 v0, 0x2

    const/4 v5, 0x0

    aput v5, v8, v0

    const/4 v0, 0x3

    aput v5, v8, v0

    const/4 v0, 0x4

    aput v5, v8, v0

    const/4 v0, 0x5

    aput v2, v8, v0

    const/4 v0, 0x6

    aput v6, v8, v0

    const/4 v0, 0x7

    aput v5, v8, v0

    const/16 v0, 0x8

    aput v5, v8, v0

    const/16 v0, 0x9

    aput v5, v8, v0

    const/16 v0, 0xa

    aput p0, v8, v0

    const/16 p0, 0xb

    aput v7, v8, p0

    const/16 p0, 0xc

    aput v4, v8, p0

    const/16 p0, 0xd

    aput v5, v8, p0

    const/16 p0, 0xe

    aput v5, v8, p0

    const/16 p0, 0xf

    aput v5, v8, p0

    const/16 p0, 0x10

    aput v5, v8, p0

    const/16 p0, 0x11

    aput v5, v8, p0

    const/16 p0, 0x12

    aput v4, v8, p0

    const/16 p0, 0x13

    aput v5, v8, p0

    invoke-direct {v3, v8}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-object v1
.end method

.method public static doubleTapLikeColor(Landroid/view/View;I)I
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result p0

    if-nez p0, :cond_b

    goto :goto_c

    :cond_b
    move p1, p0

    :goto_c
    return p1
.end method

.method public static endLikeFrame(Landroid/graphics/Canvas;I)V
    .registers 2

    if-ltz p1, :cond_5

    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_5
    return-void
.end method

.method private static isLightRepostColor(I)Z
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_16

    invoke-static {p0}, Landroid/graphics/Color;->luminance(I)F

    move-result p0

    const v0, 0x3e3851ec

    cmpl-float p0, p0, v0

    if-lez p0, :cond_14

    goto :goto_15

    :cond_14
    move v2, v3

    :goto_15
    return v2

    :cond_16
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x12b

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x24b

    add-int/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x72

    add-int/2addr v0, p0

    const p0, 0x1c520

    if-le v0, p0, :cond_30

    goto :goto_31

    :cond_30
    move v2, v3

    :goto_31
    return v2
.end method

.method private static optionalColor(Landroid/view/View;Ljava/lang/String;)I
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_16

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->elementColor(Landroid/content/Context;)I

    move-result v1

    goto :goto_17

    :cond_16
    nop

    :goto_17
    return v1
.end method

.method public static repostGradient(Landroid/view/View;[I)[I
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result p0

    if-eqz p0, :cond_3a

    array-length v0, p1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_f

    goto :goto_3a

    :cond_f
    sget p1, Ldev/fotok/bridge/FoTokAccentView;->repostAccent:I

    if-eq p0, p1, :cond_37

    const/high16 p1, -0x1000000

    or-int/2addr p1, p0

    :goto_16
    invoke-static {p1}, Ldev/fotok/bridge/FoTokAccentView;->isLightRepostColor(I)Z

    move-result v0

    if-eqz v0, :cond_23

    const/16 v0, 0x5a

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokAccentView;->shade(II)I

    move-result p1

    goto :goto_16

    :cond_23
    const/16 v0, 0x58

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokAccentView;->shade(II)I

    move-result v0

    const/16 v1, 0x60

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokAccentView;->shade(II)I

    move-result v1

    filled-new-array {v0, v1, p1}, [I

    move-result-object p1

    sput-object p1, Ldev/fotok/bridge/FoTokAccentView;->repostColors:[I

    sput p0, Ldev/fotok/bridge/FoTokAccentView;->repostAccent:I

    :cond_37
    sget-object p0, Ldev/fotok/bridge/FoTokAccentView;->repostColors:[I

    return-object p0

    :cond_3a
    :goto_3a
    return-object p1
.end method

.method private static shade(II)I
    .registers 4

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x64

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    mul-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x64

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    mul-int/2addr p0, p1

    div-int/lit8 p0, p0, 0x64

    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static resolveInboxRowBadgeBackground(Landroid/content/Context;I)I
    .registers 3

    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;

    if-nez v0, :cond_5

    return p1

    :cond_5
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->elementColor(Landroid/content/Context;)I

    move-result p0

    if-nez p0, :cond_c

    goto :goto_d

    :cond_c
    move p1, p0

    :goto_d
    return p1
.end method

.method public static resolveInboxRowBadgeContent(Landroid/content/Context;I)I
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAccentView;->resolveInboxRowBadgeBackground(Landroid/content/Context;I)I

    move-result p0

    if-nez p0, :cond_8

    goto :goto_17

    :cond_8
    invoke-static {p0}, Landroid/graphics/Color;->luminance(I)F

    move-result p0

    const p1, 0x3e374bc7    # 0.179f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_16

    const/high16 p1, -0x1000000

    goto :goto_17

    :cond_16
    const/4 p1, -0x1

    :goto_17
    return p1
.end method
