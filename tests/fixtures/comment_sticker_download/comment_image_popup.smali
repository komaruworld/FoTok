.class public final LX/17YG;
.super Ljava/lang/Object;

.field public final synthetic LLJJIJIL:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

.annotation runtime LX/1ApK;
    c = "com.ss.android.ugc.aweme.comment.keyboard.component.CommentImageComponent$onStickerLongPress$1$1$1"
.end annotation

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    move-object v9, p1

    new-instance v3, Lcom/bytedance/tux/input/TuxTextView;

    iget-object v2, v5, LX/1Bqi;->LLILLL:LX/0HSt;

    iput-object v3, v2, LX/0HSt;->LJIIZILJ:Landroid/view/View;

    const/4 v0, 0x0

    return-object v0
.end method
