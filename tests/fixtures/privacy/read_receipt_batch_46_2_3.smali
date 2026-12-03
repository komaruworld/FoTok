# Synthetic 46.2.3 patch fixture.

.class public final LX/1ISH;
.super Ljava/lang/Object;

.field public api:LX/0BOS;
.field public request:LX/1ISw;

.field public final LIZLLL:I
.field public context:LX/0BKX;

.method public final LIZ(Ljava/util/List;LX/18Xq;LX/03Vg;)Ljava/lang/Object;
    .locals 1
    iget-object v0, p0, LX/1ISH;->context:LX/0BKX;
    invoke-static {v0, p1}, LX/0gF9;->LJI(LX/0BKX;Ljava/util/List;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public final LIZIZ(Ljava/util/List;LX/03Vg;)Ljava/lang/Object;
    .locals 12
    sget-object v0, LX/0Beo;->BATCH_MARK_CONVERSATION_READ:LX/0Beo;
    iget-object v11, p0, LX/1ISH;->request:LX/1ISw;
    invoke-virtual {v11}, LX/1ISw;->LIZIZ()Lcom/bytedance/im/core/proto/BatchMarkConversationReadRequestBody;
    iget-object v0, p0, LX/1ISH;->api:LX/0BOS;
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2, p2}, LX/0BOS;->LLJIJIL(LX/0C80;ZLX/03Vg;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
