.class Ldev/fotok/bridge/FoTokSmartDispatcher$2;
.super Ljava/lang/Object;
.source "FoTokSmartDispatcher.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokSmartDispatcher;->showResult(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 464
    iput-object p1, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$2;->val$title:Ljava/lang/String;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$2;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public run()V
    .registers 4

    .line 467
    iget-object v0, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$2;->val$context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$2;->val$title:Ljava/lang/String;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$2;->val$message:Ljava/lang/String;

    # invokes: Ldev/fotok/bridge/FoTokSmartDispatcher;->showResultNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->access$100(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    return-void
.end method
