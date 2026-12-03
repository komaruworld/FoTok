.class public final Ldev/fotok/bridge/FoTokViewInspectorInstallRunnable;
.super Ljava/lang/Object;
.source "FoTokViewInspectorInstallRunnable.java"

.implements Ljava/lang/Runnable;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokViewInspectorInstallRunnable;->activity:Landroid/app/Activity;

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorInstallRunnable;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokViewInspector;->install(Landroid/app/Activity;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokJsonMenu;->schedule(Landroid/app/Activity;)V

    return-void
.end method
