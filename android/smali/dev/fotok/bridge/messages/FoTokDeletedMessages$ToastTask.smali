.class final Ldev/fotok/bridge/FoTokDeletedMessages$ToastTask;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ToastTask"
.end annotation

.field final message:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 2735
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2736
    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$ToastTask;->message:Ljava/lang/String;

    .line 2737
    return-void
.end method

.method public run()V
    .registers 3

    .line 2741
    # getter for: Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3600()Landroid/content/Context;

    move-result-object v0

    .line 2742
    if-eqz v0, :cond_b

    .line 2743
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$ToastTask;->message:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 2745
    :cond_b
    return-void
.end method
