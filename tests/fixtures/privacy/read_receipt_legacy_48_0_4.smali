# Synthetic 48.0.4 patch fixture.

.class public final LX/0NgJ;
.super LX/0G9R;

.field public builder:LX/0GfU;

.method public final LJIIJJI(ILcom/bytedance/im/core/proto/MarkConversationReadRequestBody;Ljava/lang/String;I)V
    .locals 2
    sget-object v0, LX/0F0Q;->MARK_CONVERSATION_READ_V3:LX/0F0Q;
    iget-object v0, p0, LX/0NgJ;->builder:LX/0GfU;
    iput-object p2, v0, LX/0GfU;->LJIIZILJ:Lcom/bytedance/im/core/proto/MarkConversationReadRequestBody;
    const/4 v1, 0x0
    invoke-virtual {p0, p1, v1, v1, v1}, LX/0G9R;->LJIIIZ(ILcom/bytedance/im/core/proto/RequestBody;LX/0H2n;[Ljava/lang/Object;)J
    return-void
.end method
