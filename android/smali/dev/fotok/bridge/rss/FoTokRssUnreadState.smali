.class public final Ldev/fotok/bridge/FoTokRssUnreadState;
.super Ljava/lang/Object;
.source "FoTokRssUnreadState.java"

.field private final background:I

.field private final num:I

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldev/fotok/bridge/FoTokRssUnreadState;->num:I

    const v0, 0x7f060398

    iput v0, p0, Ldev/fotok/bridge/FoTokRssUnreadState;->background:I

    return-void
.end method

.method public getBackground()I
    .registers 2

    iget v0, p0, Ldev/fotok/bridge/FoTokRssUnreadState;->background:I

    return v0
.end method

.method public getNum()I
    .registers 2

    iget v0, p0, Ldev/fotok/bridge/FoTokRssUnreadState;->num:I

    return v0
.end method
