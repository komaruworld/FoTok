.class final Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;
.super Ljava/lang/Object;
.source "FoTokGifEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokGifEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ColorPoint"
.end annotation

.field private final blue:I

.field private final count:I

.field private final green:I

.field private final red:I

.method constructor <init>(IIII)V
    .registers 5

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    iput p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->red:I

    .line 260
    iput p2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->green:I

    .line 261
    iput p3, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->blue:I

    .line 262
    iput p4, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I

    .line 263
    return-void
.end method

.method static synthetic access$000(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I
    .registers 1

    .line 252
    iget p0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->red:I

    return p0
.end method

.method static synthetic access$100(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I
    .registers 1

    .line 252
    iget p0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I

    return p0
.end method

.method static synthetic access$200(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I
    .registers 1

    .line 252
    iget p0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->green:I

    return p0
.end method

.method static synthetic access$300(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I
    .registers 1

    .line 252
    iget p0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->blue:I

    return p0
.end method

.method public channel(I)I
    .registers 3

    .line 266
    if-nez p1, :cond_5

    .line 267
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->red:I

    return p1

    .line 269
    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    .line 270
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->green:I

    return p1

    .line 272
    :cond_b
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->blue:I

    return p1
.end method
