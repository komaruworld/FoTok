.class public final Ldev/fotok/bridge/FoTokRssPollRunnable;
.super Ljava/lang/Object;
.source "FoTokRssPollRunnable.java"

.implements Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private final handler:Landroid/os/Handler;

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokRssPollRunnable;->context:Landroid/content/Context;
    iput-object p2, p0, Ldev/fotok/bridge/FoTokRssPollRunnable;->handler:Landroid/os/Handler;

    return-void
.end method

.method public run()V
    .registers 7

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssPollRunnable;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokRssPollRunnable;->handler:Landroid/os/Handler;

    if-eqz v1, :worker

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokRssScheduler;->checkNow(Landroid/content/Context;Z)V

    goto :reschedule

    :worker
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssScheduler;->runCheckNow(Landroid/content/Context;)V

    :reschedule
    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssPollRunnable;->handler:Landroid/os/Handler;

    if-eqz v0, :done

    const-wide v2, 0x36ee80L

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :done
    return-void
.end method
