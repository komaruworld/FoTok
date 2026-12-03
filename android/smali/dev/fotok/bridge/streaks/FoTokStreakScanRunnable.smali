.class public final Ldev/fotok/bridge/FoTokStreakScanRunnable;
.super Ljava/lang/Object;
.source "FoTokStreakScanRunnable.java"

.implements Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;
.field private final handler:Landroid/os/Handler;

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStreakScanRunnable;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokStreakScanRunnable;->handler:Landroid/os/Handler;

    return-void
.end method

# run() fires immediately, scans all sessions, then re-schedules itself 12h later.
.method public run()V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStreakScanRunnable;->context:Landroid/content/Context;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokStreakScheduler;->checkAll(Landroid/content/Context;)V

    # Re-schedule in 12 hours: 12 * 60 * 60 * 1000 = 43200000 = 0x2932E00
    iget-object v1, p0, Ldev/fotok/bridge/FoTokStreakScanRunnable;->handler:Landroid/os/Handler;

    const-wide v2, 0x2932E00L

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
