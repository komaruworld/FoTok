.class public final Ldev/fotok/bridge/FoTokUrlClick;
.super Ljava/lang/Object;
.source "FoTokUrlClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final url:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokUrlClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokUrlClick;->url:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    :try_start
    iget-object v0, p0, Ldev/fotok/bridge/FoTokUrlClick;->context:Landroid/content/Context;

    if-nez v0, :context_ready

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :context_ready
    if-eqz v0, :done

    iget-object v1, p0, Ldev/fotok/bridge/FoTokUrlClick;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-void

    :catchall
    move-exception v0

    const-string v1, "FoTokCredits"

    const-string v2, "Unable to open contributor link"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
