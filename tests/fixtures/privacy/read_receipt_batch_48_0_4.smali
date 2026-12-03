# Synthetic 48.0.4 patch fixture.

.class public final LX/0mQT;
.super Ljava/lang/Object;

.field public api:LX/0C11;
.field public request:LX/0mQc;

.method public final LIZIZ(Ljava/util/List;LX/03CZ;)Ljava/lang/Object;
    .locals 3
    sget-object v0, LX/0F0Q;->BATCH_MARK_CONVERSATION_READ:LX/0F0Q;
    iget-object v0, p0, LX/0mQT;->request:LX/0mQc;
    invoke-virtual {v0}, LX/0mQc;->LIZIZ()Lcom/bytedance/im/core/proto/BatchMarkConversationReadRequestBody;
    iget-object v0, p0, LX/0mQT;->api:LX/0C11;
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2, p2}, LX/0C11;->LLJJJ(LX/0Gjl;ZLX/03CZ;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public static localValue(I)I
    .locals 0
    return p0
.end method
