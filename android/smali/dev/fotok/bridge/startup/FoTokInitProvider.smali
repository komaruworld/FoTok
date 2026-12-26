.class public final Ldev/fotok/bridge/FoTokInitProvider;
.super Landroid/content/ContentProvider;
.source "FoTokInitProvider.java"


.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private static initializeDefaultPreferences(Landroid/content/Context;)V
    .registers 6

    if-eqz p0, :done

    :try_start
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "fotok.quick.voice_comments"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-void

    :catchall
    move-exception v0

    const-string v1, "FOTOK"

    const-string v2, "Unable to initialize default preferences"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static initializeSystemTheme(Landroid/content/Context;)V
    .registers 6

    if-eqz p0, :done

    :try_start
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "fotok.stock_theme.system_initialized"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :done

    const-string v1, "sp_dark_mode"

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "dark_mode"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :mark_initialized

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v2, -0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :done

    :mark_initialized
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.stock_theme.system_initialized"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-void

    :catchall
    move-exception v0

    const-string v1, "FOTOK"

    const-string v2, "Unable to initialize system theme"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static snapshotPreferences(Landroid/content/Context;)V
    .registers 3

    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v0
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;
    move-result-object v1
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokSettingsSnapshot;->save(Ljava/lang/String;Ljava/io/File;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    return-void

    :failed
    move-exception p0
    const-string v0, "FOTOK"
    const-string v1, "Unable to save settings snapshot"
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public onCreate()Z
    .registers 4

    :try_load_start
    const-string v0, "__FOTOK_SO_NAME__"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_load_end
    .catchall {:try_load_start .. :try_load_end} :load_error

    goto :initialize

    :load_error
    move-exception v0

    const-string v1, "FOTOK"

    const-string v2, "FoTok native library load failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :initialize
    :try_init_start
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokInitProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :done

    invoke-static {v0}, Ldev/fotok/bridge/FoTokInitProvider;->snapshotPreferences(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAppIcon;->current(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAppIcon;->apply(Landroid/content/Context;I)Z

    invoke-static {v0}, Ldev/fotok/bridge/FoTokContentControls;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokLanguage;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDynamicColors;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPlayback;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokInitProvider;->initializeDefaultPreferences(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacy;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->schedule(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokInitProvider;->initializeSystemTheme(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCountOverride;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCrashHandler;->install(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokStreakScheduler;->start(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokViewInspector;->register(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokStickerModerationBypass;->init(Landroid/content/Context;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->init(Landroid/content/Context;)V

    # This provider is created once in the application's default process.
    invoke-static {v0}, Ldev/fotok/bridge/FoTokUpdates;->start(Landroid/content/Context;)V
    :try_init_end
    .catchall {:try_init_start .. :try_init_end} :init_error

    goto :done

    :init_error
    move-exception v0

    const-string v1, "FOTOK"

    const-string v2, "FoTok init provider failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    const/4 v0, 0x0

    return-object v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    const/4 v0, 0x0

    return v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    const/4 v0, 0x0

    return v0
.end method
