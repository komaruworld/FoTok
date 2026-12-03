.class Ldev/fotok/bridge/FoTokMediaDownloader$1;
.super Ljava/lang/Object;
.source "FoTokMediaDownloader.java"

.implements Ljava/util/Comparator;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokMediaDownloader;->collectVideoVariants(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ldev/fotok/bridge/FoTokMediaVariant;",
        ">;"
    }
.end annotation

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public compare(Ldev/fotok/bridge/FoTokMediaVariant;Ldev/fotok/bridge/FoTokMediaVariant;)I
    .registers 5

    iget v0, p2, Ldev/fotok/bridge/FoTokMediaVariant;->resolution:I

    iget v1, p1, Ldev/fotok/bridge/FoTokMediaVariant;->resolution:I

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader$1$0;->m(II)I

    move-result v0

    if-eqz v0, :cond_b

    return v0

    :cond_b
    iget v0, p2, Ldev/fotok/bridge/FoTokMediaVariant;->bitRate:I

    iget v1, p1, Ldev/fotok/bridge/FoTokMediaVariant;->bitRate:I

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader$1$0;->m(II)I

    move-result v0

    if-eqz v0, :cond_16

    return v0

    :cond_16
    iget-object p1, p1, Ldev/fotok/bridge/FoTokMediaVariant;->codec:Ljava/lang/String;

    iget-object p2, p2, Ldev/fotok/bridge/FoTokMediaVariant;->codec:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    check-cast p1, Ldev/fotok/bridge/FoTokMediaVariant;

    check-cast p2, Ldev/fotok/bridge/FoTokMediaVariant;

    invoke-virtual {p0, p1, p2}, Ldev/fotok/bridge/FoTokMediaDownloader$1;->compare(Ldev/fotok/bridge/FoTokMediaVariant;Ldev/fotok/bridge/FoTokMediaVariant;)I

    move-result p1

    return p1
.end method
