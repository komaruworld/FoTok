.class public final Ldev/fotok/bridge/FoTokAppIcon;
.super Ljava/lang/Object;
.source "FoTokAppIcon.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;I)Z
    .registers 10

    if-eqz p0, :failed

    if-ltz p1, :failed

    const/4 v7, 0x2

    if-gt p1, v7, :failed

    :try_start_9
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.ss.android.ugc.aweme.splash.SplashActivity"

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "dev.fotok.bridge.FoTokLauncher"

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "dev.fotok.bridge.FoTokGitLabLauncher"

    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz p1, :use_default

    const/4 v7, 0x1

    if-eq p1, v7, :use_fotok

    invoke-virtual {v0, v3, v4, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    invoke-virtual {v0, v1, v5, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    invoke-virtual {v0, v2, v5, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    goto :success

    :use_fotok
    invoke-virtual {v0, v2, v4, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    invoke-virtual {v0, v1, v5, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    invoke-virtual {v0, v3, v5, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    goto :success

    :use_default
    invoke-virtual {v0, v1, v4, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    invoke-virtual {v0, v2, v5, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    invoke-virtual {v0, v3, v5, v6}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_31
    .catchall {:try_start_9 .. :try_end_31} :catchall_34

    :success
    const/4 p0, 0x1

    return p0

    :catchall_34
    move-exception v0

    const-string v1, "FoTokAppIcon"

    const-string v2, "Could not switch launcher icon"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :failed
    const/4 p0, 0x0

    return p0
.end method

.method public static current(Landroid/content/Context;)I
    .registers 6

    if-eqz p0, :default_icon

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "dev.fotok.bridge.FoTokGitLabLauncher"

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :check_fotok

    const/4 p0, 0x2

    return p0

    :check_fotok
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "dev.fotok.bridge.FoTokLauncher"

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v3
    :try_end_26
    .catchall {:try_start_2 .. :try_end_26} :catchall_2c

    if-ne v3, v4, :default_icon

    return v4

    :catchall_2c
    move-exception p0

    :default_icon
    const/4 p0, 0x0

    return p0
.end method
