.class public final Ldev/fotok/bridge/FoTokJsonMenuScanRunnable;
.super Ljava/lang/Object;
.source "FoTokJsonMenuScanRunnable.java"

.implements Ljava/lang/Runnable;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokJsonMenuScanRunnable;->activity:Landroid/app/Activity;

    return-void
.end method

.method public run()V
    .registers 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokJsonMenuScanRunnable;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokJsonMenu;->inject(Landroid/app/Activity;)V

    return-void
.end method
