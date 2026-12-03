# Synthetic 48.0.4 patch fixture.

.class public final LX/0H2t;
.super Ljava/lang/Object;

.implements LX/0H2s;
.field public api:LX/0H21;

.method public final LIZ(Ljava/lang/String;Ljava/lang/String;LX/03CZ;)Ljava/lang/Object;
    .locals 3
    const/4 v0, 0x0
    invoke-static {v0}, Lcom/bytedance/pumbaa/utility/method_id/MethodIDManager;->push(I)Z
    const-string v1, "app_launch"
    const-string v1, "enter_foreground"
    const-string v1, "enter_background"
    const-string v1, "app_kill"
    invoke-virtual {p0, p1, v0, p2, p3}, LX/0H2t;->LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;LX/03CZ;)Ljava/lang/Object;
    new-instance v2, LX/0IBC;
    invoke-direct {v2, v0}, LX/0IBC;-><init>(Ljava/util/List;)V
    return-object v2
.end method

.method public final LIZIZ(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;LX/03CZ;)Ljava/lang/Object;
    .locals 1
    iget-object v0, p0, LX/0H2t;->api:LX/0H21;
    invoke-interface {v0, p1, p2, p4}, LX/0H21;->LIZ(Ljava/lang/String;Ljava/lang/Integer;LX/03CZ;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
