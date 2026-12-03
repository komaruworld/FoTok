.class public final Ldev/fotok/bridge/FoTokCountOverride;
.super Ljava/lang/Object;
.source "FoTokCountOverride.java"

.field private static volatile hideComments:Z

.field private static volatile hideLikes:Z

.field private static volatile hideReplies:Z

.field private static volatile hideReposts:Z

.field private static volatile hideSaves:Z

.field private static volatile hideViews:Z

.field private static volatile initialized:Z

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static context()Landroid/content/Context;
    .registers 5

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
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v1

    :done
    return-object v0
.end method

.method private static ensureInitialized()V
    .registers 1

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->initialized:Z

    if-nez v0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCountOverride;->init(Landroid/content/Context;)V

    :done
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    if-eqz p0, :store

    :try_start
    const-string v5, "fotok"

    invoke-virtual {p0, v5, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v5, "fotok.enabled"

    const/4 v6, 0x1

    invoke-interface {p0, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :store

    const-string v5, "fotok.hide_count.views"

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v5, "fotok.hide_count.likes"

    invoke-interface {p0, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v5, "fotok.hide_count.comments"

    invoke-interface {p0, v5, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v5, "fotok.hide_count.replies"

    invoke-interface {p0, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v5, "fotok.hide_count.reposts"

    invoke-interface {p0, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "fotok.hide_count.saves"

    invoke-interface {p0, v5, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :store

    :catchall
    move-exception p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    :store
    sput-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideViews:Z

    sput-boolean v1, Ldev/fotok/bridge/FoTokCountOverride;->hideLikes:Z

    sput-boolean v2, Ldev/fotok/bridge/FoTokCountOverride;->hideComments:Z

    sput-boolean v3, Ldev/fotok/bridge/FoTokCountOverride;->hideReplies:Z

    sput-boolean v4, Ldev/fotok/bridge/FoTokCountOverride;->hideReposts:Z

    sput-boolean v7, Ldev/fotok/bridge/FoTokCountOverride;->hideSaves:Z

    const/4 v0, 0x1

    sput-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->initialized:Z

    return-void
.end method

.method public static comments(J)J
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideComments:Z

    if-eqz v0, :done

    const-wide/16 p0, 0x0

    :done
    return-wide p0
.end method

.method public static likes(I)I
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideLikes:Z

    if-eqz v0, :done

    const/4 p0, 0x0

    :done
    return p0
.end method

.method public static likes(J)J
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideLikes:Z

    if-eqz v0, :done

    const-wide/16 p0, 0x0

    :done
    return-wide p0
.end method

.method public static replies(I)I
    .registers 2

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideReplies:Z

    if-eqz v0, :done

    const/4 p0, 0x0

    :done
    return p0
.end method

.method public static replies(J)J
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideReplies:Z

    if-eqz v0, :done

    const-wide/16 p0, 0x0

    :done
    return-wide p0
.end method

.method public static reposts(J)J
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideReposts:Z

    if-eqz v0, :done

    const-wide/16 p0, 0x0

    :done
    return-wide p0
.end method

.method public static saves(J)J
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideSaves:Z

    if-eqz v0, :done

    const-wide/16 p0, 0x0

    :done
    return-wide p0
.end method

.method public static views(J)J
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokCountOverride;->ensureInitialized()V

    sget-boolean v0, Ldev/fotok/bridge/FoTokCountOverride;->hideViews:Z

    if-eqz v0, :done

    const-wide/16 p0, 0x0

    :done
    return-wide p0
.end method
