.class public final LX/17RS;
.super LX/03Vk;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation runtime LX/0AMS;
    c = "com.ss.android.ugc.aweme.comment.longpresspanel.ui.CommentLongPressFragment$loadLongPressItems$2"
.end annotation


# instance fields
.field public final synthetic LLJILLL:Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 24

    iget-object v7, v0, LX/17RV;->LIZJ:Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    new-instance v10, LX/16Va;

    invoke-direct {v10, v11}, LX/16Va;-><init>(Z)V

    const-string v1, "unsave_sticker"

    iput-object v1, v10, LX/16VK;->LIZIZ:Ljava/lang/String;

    iput-object v1, v10, LX/16VK;->LIZLLL:Ljava/lang/String;

    new-instance v9, Lkotlin/jvm/internal/AwS251S0300000_29_I1;

    invoke-direct {v9, v10, v3, v6, v1}, Lkotlin/jvm/internal/AwS251S0300000_29_I1;-><init>(LX/16Va;LX/17RY;Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;I)V

    iput-object v9, v10, LX/16VK;->LJ:Lkotlin/jvm/functions/Function0;

    move-object v1, v5

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :save_branch
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    new-instance v10, LX/16Va;

    invoke-direct {v10, v11}, LX/16Va;-><init>(Z)V

    const-string v1, "save_sticker"

    iput-object v1, v10, LX/16VK;->LIZIZ:Ljava/lang/String;

    iput-object v1, v10, LX/16VK;->LIZLLL:Ljava/lang/String;

    new-instance v9, Lkotlin/jvm/internal/AwS251S0300000_29_I1;

    invoke-direct {v9, v10, v3, v6, v1}, Lkotlin/jvm/internal/AwS251S0300000_29_I1;-><init>(LX/16Va;LX/17RY;Lcom/ss/android/ugc/aweme/comment/longpresspanel/ui/CommentLongPressFragment;I)V

    iput-object v9, v10, LX/16VK;->LJ:Lkotlin/jvm/functions/Function0;

    move-object v1, v5

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :done
    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method
