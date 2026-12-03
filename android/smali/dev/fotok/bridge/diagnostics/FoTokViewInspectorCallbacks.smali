.class public final Ldev/fotok/bridge/FoTokViewInspectorCallbacks;
.super Ljava/lang/Object;
.source "FoTokViewInspectorCallbacks.java"

.implements Landroid/app/Application$ActivityLifecycleCallbacks;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2
    if-eqz p1, :done
    invoke-static {p1}, Ldev/fotok/bridge/FoTokViewInspector;->install(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackRuntime;->apply(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/fotok/bridge/FoTokAvatarDownload;->attach(Landroid/app/Activity;)V
    :done
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2
    return-void
.end method
