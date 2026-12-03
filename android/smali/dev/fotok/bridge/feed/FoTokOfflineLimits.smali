.class public final Ldev/fotok/bridge/FoTokOfflineLimits;
.super Ljava/lang/Object;
.source "FoTokOfflineLimits.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendIfMissing(Ljava/util/ArrayList;I)V
    .registers 4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :done

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :done
    return-void
.end method

.method public static extendCounts(Ljava/util/List;)Ljava/util/List;
    .registers 3

    if-eqz p0, :empty

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :append

    :empty
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :append
    const/16 v1, 0x3e8

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const/16 v1, 0x7d0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const/16 v1, 0x2710

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const/16 v1, 0x4e20

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const/16 v1, 0x7530

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const v1, 0x9c40

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    const v1, 0xc350

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokOfflineLimits;->appendIfMissing(Ljava/util/ArrayList;I)V

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v0
.end method
