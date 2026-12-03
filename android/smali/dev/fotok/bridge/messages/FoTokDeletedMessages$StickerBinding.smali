.class final Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StickerBinding"
.end annotation

.field final expectedText:Ljava/lang/String;

.field final message:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final textView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.method constructor <init>(Landroid/widget/TextView;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 5

    .line 2668
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2669
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->textView:Ljava/lang/ref/WeakReference;

    .line 2670
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->message:Ljava/lang/ref/WeakReference;

    .line 2671
    iput-object p3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->expectedText:Ljava/lang/String;

    .line 2672
    return-void
.end method

.method public run()V
    .registers 5

    .line 2676
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->textView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 2677
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->message:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 2678
    if-eqz v0, :cond_27

    if-eqz v1, :cond_27

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->expectedText:Ljava/lang/String;

    .line 2679
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_23

    goto :goto_27

    .line 2682
    :cond_23
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->bindRecallInternal(Landroid/widget/TextView;Ljava/lang/Object;)V
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3300(Landroid/widget/TextView;Ljava/lang/Object;)V

    .line 2683
    return-void

    .line 2680
    :cond_27
    :goto_27
    return-void
.end method
