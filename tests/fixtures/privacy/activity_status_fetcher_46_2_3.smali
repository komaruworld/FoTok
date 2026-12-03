# Synthetic 46.2.3 patch fixture.

.class public final LX/0IZ7;
.super Ljava/lang/Object;

.implements LX/0IZ6;
.field public final LIZ:LX/0COs;

.method public final LIZIZ(ZLjava/util/List;ZLX/03Vg;)Ljava/lang/Object;
    .locals 3
    const/4 v2, 0x0
    const-string v1, "regular_fetch"
    if-eqz p3, :fetch
    const-string v1, "combined"
    :fetch
    iget-object v0, p0, LX/0IZ7;->LIZ:LX/0COs;
    invoke-interface {v0, v1, v1, v2, p4}, LX/0COs;->LIZ(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;LX/03Vg;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public final LIZ(ZLjava/util/List;ZLX/03Vg;)Ljava/lang/Object;
    .locals 0
    invoke-virtual {p0, p1, p2, p3, p4}, LX/0IZ7;->LIZIZ(ZLjava/util/List;ZLX/03Vg;)Ljava/lang/Object;
    move-result-object p2
    return-object p2
.end method
