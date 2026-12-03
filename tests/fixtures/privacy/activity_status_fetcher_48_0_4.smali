# Synthetic 48.0.4 patch fixture.

.class public final LX/0JDF;
.super Ljava/lang/Object;

.field public final LIZ:LX/0H21;

.method public final LIZIZ(Ljava/util/List;LX/03CZ;ZZ)Ljava/lang/Object;
    .locals 3
    const/4 v2, 0x0
    const-string v1, "regular_fetch"
    if-eqz p4, :fetch
    const-string v1, "combined"
    :fetch
    iget-object v0, p0, LX/0JDF;->LIZ:LX/0H21;
    invoke-interface {v0, v1, v1, v2, p2}, LX/0H21;->LIZIZ(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;LX/03CZ;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public static localValue(I)I
    .locals 0
    return p0
.end method
