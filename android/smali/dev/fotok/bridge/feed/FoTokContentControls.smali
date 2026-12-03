.class public final Ldev/fotok/bridge/FoTokContentControls;
.super Ljava/lang/Object;
.source "FoTokContentControls.java"

.field private static volatile applicationContext:Landroid/content/Context;

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static context()Landroid/content/Context;
    .registers 5

    sget-object v0, Ldev/fotok/bridge/FoTokContentControls;->applicationContext:Landroid/content/Context;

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

    sput-object v0, Ldev/fotok/bridge/FoTokContentControls;->applicationContext:Landroid/content/Context;
    :try_end
    .catchall {:try_start .. :try_end} :error

    goto :done

    :error
    move-exception v1

    :done
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :store

    move-object v0, p0

    :store
    sput-object v0, Ldev/fotok/bridge/FoTokContentControls;->applicationContext:Landroid/content/Context;

    :done
    return-void
.end method

.method public static hidePopularQueries()Z
    .registers 2

    const-string v0, "fotok.search.hide_popular_queries"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokContentControls;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static hideStickerSuggestions()Z
    .registers 2

    const-string v0, "fotok.composer.hide_sticker_suggestions"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokContentControls;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static hideVideoLikeNotifications()Z
    .registers 2

    const-string v0, "fotok.notifications.hide_video_likes"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokContentControls;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static hideRepostLikeNotifications()Z
    .registers 2

    const-string v0, "fotok.notifications.hide_repost_likes"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokContentControls;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static hideCommentLikeNotifications()Z
    .registers 2

    const-string v0, "fotok.notifications.hide_comment_likes"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokContentControls;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static isEnabled(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->context()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :done

    const-string v2, "fotok"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.enabled"

    const/4 v0, 0x1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :read_control

    const/4 v0, 0x0

    return v0

    :read_control
    const/4 v0, 0x0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :error

    return v0

    :error
    move-exception p0

    const/4 v0, 0x0

    :done
    return v0
.end method
