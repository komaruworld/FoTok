.class Ldev/fotok/bridge/FoTokSmartDispatcher$1;
.super Ljava/lang/Object;
.source "FoTokSmartDispatcher.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokSmartDispatcher;->invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic val$callName:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$rawPayload:Ljava/lang/String;

.field final synthetic val$request:Lorg/json/JSONObject;

.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$request:Lorg/json/JSONObject;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$callName:Ljava/lang/String;

    iput-object p4, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$rawPayload:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public run()V
    .registers 5

    .line 40
    iget-object v0, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$request:Lorg/json/JSONObject;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$callName:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokSmartDispatcher$1;->val$rawPayload:Ljava/lang/String;

    # invokes: Ldev/fotok/bridge/FoTokSmartDispatcher;->invokeAndReport(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2, v3}, Ldev/fotok/bridge/FoTokSmartDispatcher;->access$000(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    return-void
.end method
