.class public final Ldev/fotok/bridge/FoTokSettingsHook;
.super Ljava/lang/Object;
.source "FoTokSettingsHook.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendIfSupported(Ljava/lang/Object;Ljava/util/List;)V
    .registers 4

    const-string v0, "FoTokSettings"

    const-string v1, "appendIfSupported called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_2d

    if-eqz p1, :cond_2d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.ss.android.ugc.aweme.setting.ui.rvmpcompose.group.support.SupportGroupVM"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    :try_start_4
    const-string v0, "FoTokSettings"

    const-string v1, "appendIfSupported: appending FoTokSettingsCellState"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ldev/fotok/bridge/FoTokSettingsCellState;

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsCellState;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1d

    goto :goto_2d

    :catchall_1d
    move-exception p0

    const-string v0, "FoTokSettings"

    const-string v1, "Exception in appendIfSupported"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2d
    :goto_2d
    return-void
.end method
