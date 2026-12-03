# Adapted from icysymmetra/tiktok-patches-for-morphe at revision
# 40acc76e27a7515137033438c227d8260122786f (GPL-3.0).
# The upstream implementation credits lyyako for the original patch.
.class public final Ldev/fotok/bridge/FoTokExternalBrowser;
.super Ljava/lang/Object;
.source "FoTokExternalBrowser.java"

.field private static applicationContext:Landroid/content/Context;

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 7

    if-eqz p0, :failed

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v0

    :failed
    const/4 v0, 0x0

    return-object v0
.end method

.method private static contextField(Ljava/lang/Object;)Landroid/content/Context;
    .registers 9

    if-eqz p0, :failed

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :class_loop
    if-eqz v0, :failed

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :field_loop
    if-ge v3, v2, :superclass

    aget-object v4, v1, v3

    const-class v5, Landroid/content/Context;

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :next_field

    invoke-static {v4, p0}, Ldev/fotok/bridge/FoTokExternalBrowser;->readField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Landroid/content/Context;

    if-eqz v6, :next_field

    check-cast v5, Landroid/content/Context;

    return-object v5

    :next_field
    add-int/lit8 v3, v3, 0x1

    goto :field_loop

    :superclass
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :class_loop

    :failed
    const/4 v0, 0x0

    return-object v0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    if-eqz p0, :failed

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :class_loop
    if-eqz v0, :failed

    :try_start
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1
    :try_end
    .catch Ljava/lang/NoSuchFieldException; {:try_start .. :try_end} :missing

    invoke-static {v1, p0}, Ldev/fotok/bridge/FoTokExternalBrowser;->readField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :missing
    move-exception v1

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :class_loop

    :failed
    const/4 v0, 0x0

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
    sput-object v0, Ldev/fotok/bridge/FoTokExternalBrowser;->applicationContext:Landroid/content/Context;

    :done
    return-void
.end method

.method private static isAllowedScreen(Ljava/lang/Object;)Z
    .registers 5

    if-eqz p0, :failed

    const-string v0, "seclinkConfig"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getScene"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokExternalBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "bio_url"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :allowed

    const-string v0, "defaultParams"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/util/Map;

    if-eqz v1, :failed

    check-cast v0, Ljava/util/Map;

    const-string v1, "sec_link_scene"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "bio_url"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :allowed
    const/4 v0, 0x1

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method private static isEnabled()Z
    .registers 4

    invoke-static {}, Ldev/fotok/bridge/FoTokExternalBrowser;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :enabled

    const-string v1, "fotok.enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :disabled

    const-string v1, "fotok.links.open_external_directly"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :enabled
    const/4 v0, 0x1

    return v0

    :disabled
    const/4 v0, 0x0

    return v0
.end method

.method private static open(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 12

    invoke-static {p1}, Ldev/fotok/bridge/FoTokExternalBrowser;->resolveTarget(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-eqz p0, :failed

    if-eqz v0, :failed

    :try_start
    const-string v1, "com.ss.android.ugc.aweme.services.IMainService"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "com.ss.android.ugc.aweme.framework.services.ServiceManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "get"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getService"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Class;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v8

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "openSystemBrowser"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v8

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p0, v3, v8

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v7

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return v0

    :catchall
    move-exception v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static openSparkActivity(Landroid/app/Activity;)Z
    .registers 6

    invoke-static {}, Ldev/fotok/bridge/FoTokExternalBrowser;->isEnabled()Z

    move-result v0

    if-eqz v0, :failed

    const-string v0, "com.bytedance.hybrid.spark.SparkContext"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->typedField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "url"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokExternalBrowser;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->isAllowedScreen(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :failed

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokExternalBrowser;->open(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :done
    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static openSparkThirdContext(Landroid/content/Context;Ljava/lang/Object;)Z
    .registers 4

    invoke-static {}, Ldev/fotok/bridge/FoTokExternalBrowser;->isEnabled()Z

    move-result v0

    if-eqz v0, :failed

    invoke-static {p1}, Ldev/fotok/bridge/FoTokExternalBrowser;->isAllowedScreen(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :failed

    const-string v0, "url"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->open(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method public static openStoryLink(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6

    invoke-static {}, Ldev/fotok/bridge/FoTokExternalBrowser;->isEnabled()Z

    move-result v0

    if-eqz v0, :failed

    const-string v0, "getType"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/16 v1, 0x6a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :failed

    const-string v0, "getUrlLinkSticker"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getFullURL"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokExternalBrowser;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :failed

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokExternalBrowser;->contextField(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokExternalBrowser;->open(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :failed
    const/4 v0, 0x0

    return v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .registers 3

    sget-object v0, Ldev/fotok/bridge/FoTokExternalBrowser;->applicationContext:Landroid/content/Context;

    if-eqz v0, :failed

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :failed
    const/4 v0, 0x0

    return-object v0
.end method

.method private static readField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    :try_start
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static resolveTarget(Ljava/lang/String;)Landroid/net/Uri;
    .registers 7

    if-eqz p0, :failed

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    :resolve_loop
    if-eqz p0, :failed

    const/4 v1, 0x4

    if-ge v0, v1, :failed

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :has_scheme

    const-string v2, "https://"

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :resolve_loop

    :has_scheme
    const-string v3, "aweme"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :unwrap_target

    const-string v2, "url"

    invoke-virtual {v1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :resolve_loop

    :unwrap_target
    const-string v3, "target"

    invoke-virtual {v1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :validate

    move-object p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :resolve_loop

    :validate
    const-string v3, "http"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :validate_host

    const-string v3, "https"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :failed

    :validate_host
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :failed

    return-object v1

    :failed
    const/4 v0, 0x0

    return-object v0
.end method

.method private static stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokExternalBrowser;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :failed

    check-cast v0, Ljava/lang/String;

    return-object v0

    :failed
    const/4 v0, 0x0

    return-object v0
.end method

.method private static typedField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 9

    if-eqz p0, :failed

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :class_loop
    if-eqz v0, :failed

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :field_loop
    if-ge v3, v2, :superclass

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :next_field

    invoke-static {v4, p0}, Ldev/fotok/bridge/FoTokExternalBrowser;->readField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :next_field
    add-int/lit8 v3, v3, 0x1

    goto :field_loop

    :superclass
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :class_loop

    :failed
    const/4 v0, 0x0

    return-object v0
.end method
