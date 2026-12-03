# Synthetic 46.2.3 patch fixture.

.class public final LX/0C2J;
.super Ljava/lang/Object;

.field public final LIZ:LX/0BOS;

.field public final LIZIZ:LX/0BKX;

.method public final LIZ(Ljava/lang/Long;Ljava/lang/String;LX/03Vg;)Ljava/lang/Object;
    .locals 1
    iget-object v0, p0, LX/0C2J;->LIZIZ:LX/0BKX;
    invoke-virtual {v0}, LX/0BKX;->LJI()LX/0Zk4;
    move-result-object v0
    return-object v0
.end method

.method public final LJFF(Lcom/bytedance/im/core/proto/Request;LX/03Vg;)Ljava/lang/Object;
    .locals 7
    const-string v4, "MarkConversationReadUseCase"
    iget-object v0, p0, LX/0C2J;->LIZ:LX/0BOS;
    const/4 v1, 0x0
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2, p2}, LX/0BOS;->LLJIJIL(LX/0C80;ZLX/03Vg;)Ljava/lang/Object;
    new-instance v5, LX/0bir;
    const/4 v6, 0x1
    const-string v2, "fixture"
    const/4 v0, 0x0
    const/4 v1, 0x0
    invoke-direct {v5, v6, v2, v0, v1}, LX/0bir;-><init>(ZLjava/lang/String;ILjava/lang/Exception;)V
    return-object v5
.end method
