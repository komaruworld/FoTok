# Synthetic 46.2.3 patch fixture.

.class public final LX/0COr;
.super Ljava/lang/Object;

.implements LX/0COq;
.field public final LIZ:LX/0COs;

.method public final LIZ(Ljava/lang/String;Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;
    .locals 3
    .annotation runtime Lfixture/Reporter;
    .end annotation
    const/4 v0, 0x0
    invoke-static {v0}, Lcom/bytedance/pumbaa/utility/method_id/MethodIDManager;->LJI(I)Z
    const-string v1, "app_launch"
    const-string v1, "enter_foreground"
    const-string v1, "enter_background"
    const-string v1, "app_kill"
    invoke-virtual {p0, p1, v0, p2, p3}, LX/0COr;->LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;
    new-instance v2, LX/0CwS;
    invoke-direct {v2, v0}, LX/0CwS;-><init>(Ljava/util/List;)V
    return-object v2
.end method

.method public final LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;
    .locals 1
    iget-object v0, p0, LX/0COr;->LIZ:LX/0COs;
    invoke-interface {v0, p1, p2, p4}, LX/0COs;->LIZIZ(Ljava/lang/String;Ljava/lang/Integer;LX/03Vg;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
