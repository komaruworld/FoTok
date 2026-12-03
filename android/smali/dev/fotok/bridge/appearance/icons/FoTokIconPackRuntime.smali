.class public final Ldev/fotok/bridge/FoTokIconPackRuntime;
.super Ljava/lang/Object;
.source "FoTokIconPackRuntime.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .registers 2

    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_27

    :cond_f
    :try_start_f
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_17

    const/4 v0, 0x0

    goto :goto_1f

    :cond_17
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :goto_1f
    if-eqz v0, :cond_24

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyToTree(Landroid/app/Activity;Landroid/view/View;)V
    :try_end_24
    .catchall {:try_start_f .. :try_end_24} :catchall_25

    :cond_24
    goto :goto_26

    :catchall_25
    move-exception p0

    :goto_26
    return-void

    :cond_27
    :goto_27
    return-void
.end method
