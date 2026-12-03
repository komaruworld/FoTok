.class public final Ldev/fotok/bridge/FoTokSessionExport;
.super Ljava/lang/Object;
.source "FoTokSessionExport.java"
.implements Landroid/content/DialogInterface$OnClickListener;


.field private static final ACCOUNT_SERVICE:Ljava/lang/String; = "com.ss.android.ugc.aweme.IAccountService"

.field private static final DEVICE_MANAGER:Ljava/lang/String; = "com.ss.android.deviceregister.DeviceRegisterManager"

.field private static final NETWORK_UTILS:Ljava/lang/String; = "com.ss.android.common.util.NetworkUtils"

.field private static final USER_SERVICE:Ljava/lang/String; = "com.ss.android.ugc.aweme.IAccountUserService"


.field private final context:Landroid/content/Context;


.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSessionExport;->context:Landroid/content/Context;

    return-void
.end method

.method private static cookies()Lorg/json/JSONArray;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v1, "com.ss.android.common.util.NetworkUtils"

    const-string v2, "getShareCookieHost"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokSessionExport;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_65

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_20
    new-instance v2, Ljava/net/URI;

    const-string v3, "://"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "https://"

    if-eqz v3, :cond_2d

    goto :goto_3e

    :cond_2d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3e
    invoke-direct {v2, v1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_65

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_65
    const-string v1, "https://www.tiktok.com/"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_77
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokSessionExport;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_9f

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "url"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "cookie_header"

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_9f
    goto :goto_77

    :cond_a0
    return-object v1
.end method

.method private static currentToken()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "X.0742"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "LLLFF"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_14

    goto :goto_1e

    :cond_14
    const-string v2, "LLJJJ"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_1e
    return-object v2
.end method

.method private static currentUid(Ljava/lang/Object;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "com.ss.android.ugc.aweme.IAccountUserService"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "isLogin"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_1f

    return-object v3

    :cond_1f
    const-string v1, "getCurUserId"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSessionExport;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_3b

    :cond_3a
    move-object v3, p0

    :goto_3b
    return-object v3
.end method

.method private static currentUserService()Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    nop

    const-string v0, "com.ss.android.ugc.aweme.framework.services.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "get"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "com.ss.android.ugc.aweme.IAccountService"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Class;

    aput-object v6, v5, v1

    const-string v6, "getService"

    invoke-virtual {v0, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "com.ss.android.ugc.aweme.IAccountUserService"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_3e
    if-ge v5, v4, :cond_5d

    aget-object v6, v3, v5

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-nez v7, :cond_5a

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_5a

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v6, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_5a
    add-int/lit8 v5, v5, 0x1

    goto :goto_3e

    :cond_5d
    new-instance v0, Ljava/lang/NoSuchMethodException;

    const-string v1, "Account user service"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_14

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSessionExport;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_14
    return-object p0
.end method

.method private static optionalCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_15} :catch_18
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_15} :catch_16

    return-object p0

    :catch_16
    move-exception p0

    goto :goto_19

    :catch_18
    move-exception p0

    :goto_19
    return-object v0
.end method

.method private static optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_15
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_12} :catch_13

    return-object p0

    :catch_13
    move-exception p0

    goto :goto_16

    :catch_15
    move-exception p0

    :goto_16
    return-object v0
.end method

.method private static putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p2, :cond_a

    const-string v0, ""

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_a
    sget-object p2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method private showMessage(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSessionExport;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSessionExport;->context:Landroid/content/Context;

    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static snapshot(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Ldev/fotok/bridge/FoTokSessionExport;->currentUserService()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokSessionExport;->currentUid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ldev/fotok/bridge/FoTokSessionExport;->currentToken()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "LIZ"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokSessionExport;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_174

    if-eqz v4, :cond_174

    const-string v5, "LIZJ"

    invoke-static {v2, v5}, Ldev/fotok/bridge/FoTokSessionExport;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_174

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "uid"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "getCurSecUserId"

    invoke-static {v0, v7}, Ldev/fotok/bridge/FoTokSessionExport;->optionalCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "sec_uid"

    invoke-static {v6, v8, v7}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v7, "getNickName"

    invoke-static {v0, v7}, Ldev/fotok/bridge/FoTokSessionExport;->optionalCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "nickname"

    invoke-static {v6, v8, v7}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v7, "getCurUser"

    invoke-static {v0, v7}, Ldev/fotok/bridge/FoTokSessionExport;->optionalCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v7, "getUniqueId"

    invoke-static {v0, v7}, Ldev/fotok/bridge/FoTokSessionExport;->optionalCall(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v7, "unique_id"

    invoke-static {v6, v7, v0}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "x-tt-token"

    invoke-virtual {v0, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "LIZIZ"

    invoke-static {v2, v7}, Ldev/fotok/bridge/FoTokSessionExport;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "ts_sign"

    invoke-static {v0, v7, v2}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    nop

    const/4 v7, 0x0

    const/4 v8, 0x1

    :try_start_70
    invoke-static {}, Ldev/fotok/bridge/FoTokSessionExport;->cookies()Lorg/json/JSONArray;

    move-result-object v2
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_74} :catch_78
    .catch Ljava/lang/LinkageError; {:try_start_70 .. :try_end_74} :catch_76

    move v9, v8

    goto :goto_7a

    :catch_76
    move-exception v9

    goto :goto_79

    :catch_78
    move-exception v9

    :goto_79
    move v9, v7

    :goto_7a
    const-string v10, "cookies"

    invoke-virtual {v0, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "cookies_available"

    invoke-virtual {v0, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "getDeviceId"

    const-string v10, "com.ss.android.deviceregister.DeviceRegisterManager"

    invoke-static {v10, v9}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const-string v11, "device_id"

    invoke-static {v2, v11, v9}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "getInstallId"

    invoke-static {v10, v9}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const-string v11, "install_id"

    invoke-static {v2, v11, v9}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "getClientUDID"

    invoke-static {v10, v9}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const-string v11, "client_udid"

    invoke-static {v2, v11, v9}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "getOpenUdId"

    invoke-static {v10, v9}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const-string v11, "open_udid"

    invoke-static {v2, v11, v9}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "model"

    sget-object v11, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v2, v9, v11}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "manufacturer"

    sget-object v11, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v2, v9, v11}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "android_version"

    sget-object v11, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {v2, v9, v11}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v9, "sdk_int"

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "package_name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v9, v11, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "version_name"

    iget-object v11, v7, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-static {v9, p0, v11}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    nop

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1c

    if-lt p0, v11, :cond_100

    invoke-virtual {v7}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v11

    goto :goto_103

    :cond_100
    iget p0, v7, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v11, p0

    :goto_103
    const-string p0, "version_code"

    invoke-virtual {v9, p0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p0, "getAppId"

    invoke-static {v10, p0}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v7, "aid"

    invoke-static {v9, v7, p0}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "com.ss.android.common.util.NetworkUtils"

    const-string v7, "getUserAgent"

    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokSessionExport;->optionalStaticCall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v7, "user_agent"

    invoke-static {v9, v7, p0}, Ldev/fotok/bridge/FoTokSessionExport;->putNullable(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ldev/fotok/bridge/FoTokSessionExport;->currentToken()Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Ldev/fotok/bridge/FoTokSessionExport;->currentUserService()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokSessionExport;->currentUid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16e

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokSessionExport;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16e

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokSessionExport;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16e

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "schema_version"

    invoke-virtual {p0, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "exported_at_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "account"

    invoke-virtual {p0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "session"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "device"

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "app"

    invoke-virtual {p0, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p0

    :cond_16e
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_174
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method private static string(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_d

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return-object p0
.end method


.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c JSON"

    const/4 v0, -0x1

    if-eq p2, v0, :cond_6

    return-void

    :cond_6
    :try_start_6
    iget-object p2, p0, Ldev/fotok/bridge/FoTokSessionExport;->context:Landroid/content/Context;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokSessionExport;->snapshot(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Ldev/fotok/bridge/FoTokJsonText;->pretty(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSessionExport;->context:Landroid/content/Context;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-nez v0, :cond_21

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokSessionExport;->showMessage(Ljava/lang/String;)V

    return-void

    :cond_21
    const-string v1, "FoTok session JSON"

    invoke-static {v1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_3f

    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    const-string v2, "android.content.extra.IS_SENSITIVE"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p2}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V

    :cond_3f
    invoke-virtual {v0, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-ge p2, v0, :cond_5b

    const-string p2, "JSON \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"

    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokSessionExport;->showMessage(Ljava/lang/String;)V
    :try_end_4d
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_4d} :catch_55
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_4d} :catch_50
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_4d} :catch_4e

    goto :goto_5b

    :catch_4e
    move-exception p2

    goto :goto_51

    :catch_50
    move-exception p2

    :goto_51
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokSessionExport;->showMessage(Ljava/lang/String;)V

    goto :goto_5c

    :catch_55
    move-exception p1

    const-string p1, "\u0421\u0435\u0441\u0441\u0438\u044f \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430. \u0412\u043e\u0439\u0434\u0438\u0442\u0435 \u0432 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokSessionExport;->showMessage(Ljava/lang/String;)V

    :cond_5b
    :goto_5b
    nop

    :goto_5c
    return-void
.end method
