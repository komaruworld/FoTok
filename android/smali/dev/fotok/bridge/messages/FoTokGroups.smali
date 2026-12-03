.class public final Ldev/fotok/bridge/FoTokGroups;
.super Ljava/lang/Object;
.source "FoTokGroups.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEnabled()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method public static isEnabledOrOriginal(Z)Z
    .registers 2

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    invoke-static {}, Ldev/fotok/bridge/FoTokGroups;->isEnabled()Z

    move-result v0

    return v0
.end method
