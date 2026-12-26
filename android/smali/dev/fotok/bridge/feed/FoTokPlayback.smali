.class public final Ldev/fotok/bridge/FoTokPlayback;
.super Ljava/lang/Object;
.source "FoTokPlayback.java"

.field private static applicationContext:Landroid/content/Context;

.field private static volatile rememberedSpeed:F

.method static constructor <clinit>()V
    .registers 1

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Ldev/fotok/bridge/FoTokPlayback;->rememberedSpeed:F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static featureEnabled(Ljava/lang/String;Z)Z
    .registers 5

    invoke-static {}, Ldev/fotok/bridge/FoTokPlayback;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :done

    const-string v1, "fotok.enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :disabled

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    :disabled
    const/4 p1, 0x0

    :done
    return p1
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :store

    move-object v0, p0

    :store
    sput-object v0, Ldev/fotok/bridge/FoTokPlayback;->applicationContext:Landroid/content/Context;

    :done
    return-void
.end method

.method public static getPlaybackSpeed()F
    .registers 4

    sget v0, Ldev/fotok/bridge/FoTokPlayback;->rememberedSpeed:F

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokPlayback;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :done

    const-string v2, "fotok.playback.remembered_speed"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-eqz v2, :done

    move v0, v1
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return v0

    :catchall
    move-exception v1

    return v0
.end method

.method public static clearDisplayLockEnabled()Z
    .registers 2

    const-string v0, "fotok.playback.clear_display_lock"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPlayback;->featureEnabled(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static keepClearDisplayOnSwipe(Z)Z
    .registers 1

    if-nez p0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokPlayback;->clearDisplayLockEnabled()Z

    move-result p0

    :done
    return p0
.end method

.method public static overrideLongPressSpeedUpEnabled(Z)Z
    .registers 3

    const-string v0, "fotok.playback.hold_slide_2x_lock"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPlayback;->featureEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :done

    const/4 p0, 0x1

    :done
    return p0
.end method

.method public static overrideLongPressSpeedUpLockDistance(I)I
    .registers 3

    const-string v0, "fotok.playback.hold_slide_2x_lock"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPlayback;->featureEnabled(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :done

    if-gtz p0, :done

    const/16 p0, 0x8c

    :done
    return p0
.end method

.method public static rememberPlaybackSpeed(F)V
    .registers 4

    sput p0, Ldev/fotok/bridge/FoTokPlayback;->rememberedSpeed:F

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokPlayback;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.playback.remembered_speed"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-void

    :catchall
    move-exception v0

    return-void
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    sget-object v0, Ldev/fotok/bridge/FoTokPlayback;->applicationContext:Landroid/content/Context;

    if-eqz v0, :none

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :none
    const/4 v0, 0x0

    return-object v0
.end method
