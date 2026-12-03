.class public final Ldev/fotok/bridge/FoTokAccentView;
.super Ljava/lang/Object;
.source "FoTokAccentView.java"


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
    .registers 13

    sget-object v0, Ldev/fotok/bridge/FoTokAccentView;->layerColors:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez p1, :cond_17

    if-eqz v0, :cond_16

    sget-object p1, Ldev/fotok/bridge/FoTokAccentView;->layerColors:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-virtual {p0, v1, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_16
    return-void

    :cond_17
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_20

    return-void

    :cond_20
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    add-int/lit16 v0, v0, -0xfe

    int-to-float v0, v0

    const/high16 v2, 0x43520000

    div-float/2addr v0, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    add-int/lit8 v3, v3, -0x2c

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    add-int/lit8 v4, v4, -0x55

    int-to-float v4, v4

    div-float/2addr v4, v2

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    new-instance v5, Landroid/graphics/ColorMatrixColorFilter;

    const/high16 v6, 0x3f800000

    add-float v7, v0, v6

    neg-float v0, v0

    sub-float v8, v6, v3

    neg-float v9, v4

    const/16 v10, 0x14

    new-array v10, v10, [F

    aput v7, v10, v1

    const/4 v1, 0x1

    aput v0, v10, v1

    const/4 v0, 0x2

    const/4 v1, 0x0

    aput v1, v10, v0

    const/4 v7, 0x3

    aput v1, v10, v7

    const/4 v7, 0x4

    aput v1, v10, v7

    const/4 v7, 0x5

    aput v3, v10, v7

    const/4 v3, 0x6

    aput v8, v10, v3

    const/4 v3, 0x7

    aput v1, v10, v3

    const/16 v3, 0x8

    aput v1, v10, v3

    const/16 v3, 0x9

    aput v1, v10, v3

    const/16 v3, 0xa

    aput v4, v10, v3

    const/16 v3, 0xb

    aput v9, v10, v3

    const/16 v3, 0xc

    aput v6, v10, v3

    const/16 v3, 0xd

    aput v1, v10, v3

    const/16 v3, 0xe

    aput v1, v10, v3

    const/16 v3, 0xf

    aput v1, v10, v3

    const/16 v3, 0x10

    aput v1, v10, v3

    const/16 v3, 0x11

    aput v1, v10, v3

    const/16 v3, 0x12

    aput v6, v10, v3

    const/16 v3, 0x13

    aput v1, v10, v3

    invoke-direct {v5, v10}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0, v0, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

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

.method public static applyCompactCommentLikeChild(Ljava/lang/Object;Ljava/lang/Boolean;)V
    .registers 2

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyCommentLike(Ljava/lang/Object;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static applyCurrentLikeLottie(Landroid/widget/ImageView;Z)V
    .registers 2

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokAccent;->resolveLikes(Landroid/content/Context;)I

    move-result p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->applyBrandLayer(Landroid/view/View;I)V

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

.method public static applyInboxBadge(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_19

    const-string v0, "NOTIFICATION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    const-string p1, "fotok.accent.inbox"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccentView;->optionalColor(Landroid/view/View;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_19

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :cond_19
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

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v1

    goto :goto_17

    :cond_16
    nop

    :goto_17
    return v1
.end method
