# Synthetic 48.0.4 patch fixture.

.class public final LX/0GLU;
.super Ljava/lang/Object;

.field public final LIZ:LX/0C11;

.method public final LJIILJJIL(Lcom/bytedance/im/core/proto/Request;LX/03CZ;)Ljava/lang/Object;
    .locals 12
    const-string v0, "MarkConversationReadUseCase"
    iget-object v0, p0, LX/0GLU;->LIZ:LX/0C11;
    const/4 v1, 0x0
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2, p2}, LX/0C11;->LLJJJ(LX/0Gjl;ZLX/03CZ;)Ljava/lang/Object;
    new-instance v8, LX/0YbD;
    const-string v11, "fixture"
    const/4 v10, 0x0
    const/4 v7, 0x0
    invoke-direct {v8, v2, v11, v10, v7}, LX/0YbD;-><init>(ZLjava/lang/String;ILjava/lang/Exception;)V
    return-object v8
.end method

.method public static localValue(I)I
    .locals 0
    return p0
.end method
