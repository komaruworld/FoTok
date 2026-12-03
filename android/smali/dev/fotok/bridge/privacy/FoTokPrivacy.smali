.class public final Ldev/fotok/bridge/FoTokPrivacy;
.super Ljava/lang/Object;
.source "FoTokPrivacy.java"

.field private static volatile context:Landroid/content/Context;

.field private static volatile hideActivityStatus:Z

.field private static volatile hideReadReceipts:Z

.field private static volatile hideStoryViews:Z

.field private static volatile hideProfileViews:Z

.field private static volatile hideTyping:Z

.field private static volatile initialized:Z

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_input

    move-object p0, v0

    :use_input
    sput-object p0, Ldev/fotok/bridge/FoTokPrivacy;->context:Landroid/content/Context;

    const/4 v0, 0x0

    sput-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->initialized:Z

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    :done
    return-void
.end method

.method private static ensureInitialized()V
    .registers 8

    sget-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->initialized:Z

    if-nez v0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->runtimeContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :done

    :try_start
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "fotok.privacy.hide_activity_status"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v1, "fotok.privacy.hide_read_receipts"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v1, "fotok.privacy.hide_typing"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const-string v1, "fotok.privacy.hide_story_views"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v1, "fotok.privacy.hide_profile_views"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v3, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus:Z

    sput-boolean v4, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts:Z

    sput-boolean v5, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping:Z

    sput-boolean v6, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews:Z

    sput-boolean v7, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews:Z

    const/4 v0, 0x1

    sput-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->initialized:Z
    :try_end
    .catchall {:try_start .. :try_end} :initialization_error

    return-void

    :initialization_error
    move-exception v0

    :done
    return-void
.end method

.method private static runtimeContext()Landroid/content/Context;
    .registers 5

    sget-object v0, Ldev/fotok/bridge/FoTokPrivacy;->context:Landroid/content/Context;

    if-nez v0, :done

    const/4 v0, 0x0

    :try_start
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :done

    check-cast v1, Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokPrivacy;->context:Landroid/content/Context;
    :try_end
    .catchall {:try_start .. :try_end} :runtime_error

    goto :done

    :runtime_error
    move-exception v1

    :done
    return-object v0
.end method

.method private static store(Ljava/lang/String;Z)Z
    .registers 5

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->runtimeContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :failed

    :try_start
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :store_error

    return v0

    :store_error
    move-exception v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static hideActivityStatus()Z
    .registers 1

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus:Z

    return v0
.end method

.method public static hideReadReceipts()Z
    .registers 1

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts:Z

    return v0
.end method

.method public static hideTyping()Z
    .registers 1

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping:Z

    return v0
.end method

.method public static hideStoryViews()Z
    .registers 1

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews:Z

    return v0
.end method

.method public static hideProfileViews()Z
    .registers 1

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews:Z

    return v0
.end method

.method public static setHideActivityStatus(Z)Z
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    const-string v0, "fotok.privacy.hide_activity_status"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokPrivacy;->store(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :failed

    sput-boolean p0, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus:Z

    const/4 v0, 0x1

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static setHideReadReceipts(Z)Z
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    const-string v0, "fotok.privacy.hide_read_receipts"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokPrivacy;->store(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :failed

    sput-boolean p0, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts:Z

    const/4 v0, 0x1

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static setHideTyping(Z)Z
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    const-string v0, "fotok.privacy.hide_typing"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokPrivacy;->store(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :failed

    sput-boolean p0, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping:Z

    const/4 v0, 0x1

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static setHideStoryViews(Z)Z
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    const-string v0, "fotok.privacy.hide_story_views"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokPrivacy;->store(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :failed

    sput-boolean p0, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews:Z

    const/4 v0, 0x1

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static setHideProfileViews(Z)Z
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->ensureInitialized()V

    const-string v0, "fotok.privacy.hide_profile_views"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokPrivacy;->store(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :failed

    sput-boolean p0, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews:Z

    const/4 v0, 0x1

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method
