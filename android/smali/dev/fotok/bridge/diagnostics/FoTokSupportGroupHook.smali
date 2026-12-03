.class public final Ldev/fotok/bridge/FoTokSupportGroupHook;
.super Ljava/lang/Object;
.source "FoTokSupportGroupHook.java"

.field private static openDebugCellTag:Ljava/lang/String;

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendOpenDebug(Ljava/util/List;)V
    .registers 1

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSupportGroupHook;->appendOpenDebugRvmp(Ljava/util/List;)V

    return-void
.end method

.method public static appendOpenDebugRvmp(Ljava/util/List;)V
    .registers 4

    if-eqz p0, :done

    :try_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :find_enum
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :try_end

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Enum;

    if-eqz v2, :find_enum

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "OPEN_DEBUG"

    invoke-static {v1, v2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :try_end

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception p0

    const-string v0, "FoTokSettings"

    const-string v1, "Exception in appendOpenDebugRvmp"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method

.method public static openRvmpDebugEvent(LX/0lHP;)V
    .registers 1

    return-void
.end method

.method public static patchOpenDebugState(LX/0lHN;)V
    .registers 3

    const-string v0, "FoTokSettings"

    const-string v1, "patchOpenDebugState called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_13

    const-string v0, "fotok_settings"

    sput-object v0, Ldev/fotok/bridge/FoTokSupportGroupHook;->openDebugCellTag:Ljava/lang/String;

    :cond_13
    return-void
.end method

.method public static openIfFoTok(LX/0lHN;Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :done

    sget-object v1, Ldev/fotok/bridge/FoTokSupportGroupHook;->openDebugCellTag:Ljava/lang/String;

    const-string v2, "fotok_settings"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :done

    invoke-static {p1}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V

    const/4 v0, 0x1

    :done
    return v0
.end method

.method public static rewriteTitle(LX/0lHN;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "FoTokSettings"

    const-string v1, "rewriteTitle: rewriting OpenDebug title to FoTok"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "FoTok"

    return-object p1
.end method

.method public static rewriteTitle4582(LX/0lHN;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :done

    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :done

    const-string p1, "FoTok"

    :done
    return-object p1
.end method

.method public static highlightStyle4582(LX/05yG;Ljava/lang/String;)LX/05yG;
    .registers 2

    :done
    return-object p0
.end method
