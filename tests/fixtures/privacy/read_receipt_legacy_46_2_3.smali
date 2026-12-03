# Synthetic 46.2.3 patch fixture.

.class public final LX/1IOD;
.super LX/0BzU;

.field public builder:LX/0C7k;

.method public final LJIIJJI(ILcom/bytedance/im/core/proto/MarkConversationReadRequestBody;Ljava/lang/String;I)V
    .locals 2
    sget-object v0, LX/0Beo;->MARK_CONVERSATION_READ_V3:LX/0Beo;
    iget-object v0, p0, LX/1IOD;->builder:LX/0C7k;
    iput-object p2, v0, LX/0C7k;->LJIJJ:Lcom/bytedance/im/core/proto/MarkConversationReadRequestBody;
    const/4 v1, 0x0
    invoke-virtual {p0, p1, v1, v1, v1}, LX/0BzU;->LJIIIZ(ILcom/bytedance/im/core/proto/RequestBody;LX/18Xz;[Ljava/lang/Object;)J
    return-void
.end method
