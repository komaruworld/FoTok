.class final Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;
.super Ljava/lang/Object;
.source "FoTokVideoEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokVideoEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EncoderState"
.end annotation

.field private started:Z

.field private trackIndex:I

.method constructor <init>()V
    .registers 2

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 280
    const/4 v0, -0x1

    iput v0, p0, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->trackIndex:I

    .line 282
    return-void
.end method

.method static synthetic access$000(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)Z
    .registers 1

    .line 278
    iget-boolean p0, p0, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z

    return p0
.end method

.method static synthetic access$002(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)Z
    .registers 2

    .line 278
    iput-boolean p1, p0, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z

    return p1
.end method

.method static synthetic access$100(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)I
    .registers 1

    .line 278
    iget p0, p0, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->trackIndex:I

    return p0
.end method

.method static synthetic access$102(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;I)I
    .registers 2

    .line 278
    iput p1, p0, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->trackIndex:I

    return p1
.end method
