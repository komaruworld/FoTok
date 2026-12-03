.class public final Ldev/fotok/bridge/FoTokRssInboxUiBridge;
.super Ljava/lang/Object;
.source "FoTokRssInboxUiBridge.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findSyntheticVo(Ljava/util/List;)LX/0BcL;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :done

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, LX/0BcL;

    if-eqz v2, :loop

    check-cast v1, LX/0BcL;

    invoke-virtual {v1}, LX/0BcL;->getExtra()LX/0BcP;

    move-result-object v2

    if-eqz v2, :loop

    invoke-virtual {v2}, LX/0BcP;->getSessionId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxUiBridge;->isSyntheticSession(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :loop

    return-object v1

    :done
    return-object v0
.end method

.method private static removeSyntheticVo(LX/0Bcu;)V
    .locals 6

    if-eqz p0, :done

    invoke-virtual {p0}, LX/0Bcu;->LJIIIZ()LX/0C7E;

    move-result-object v0

    invoke-virtual {v0}, LX/0C7E;->LIZ()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, LX/0BcL;

    if-eqz v4, :loop

    check-cast v3, LX/0BcL;

    invoke-virtual {v3}, LX/0BcL;->getExtra()LX/0BcP;

    move-result-object v3

    if-eqz v3, :loop

    invoke-virtual {v3}, LX/0BcP;->getSessionId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokRssInboxUiBridge;->isSyntheticSession(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :loop

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    const-string v4, "FoTokRss"

    const-string v5, "RSS: inbox VO row removed"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method

.method public static injectSessionWrapper(Ljava/lang/Object;LX/0Bcu;Ljava/util/List;Ljava/util/List;Z)Ljava/util/List;
    .registers 8

    if-eqz p1, :return_original

    if-eqz p3, :return_original

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :remove_existing

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxUiBridge;->findSyntheticVo(Ljava/util/List;)LX/0BcL;

    move-result-object p0

    if-eqz p0, :remove_existing

    invoke-virtual {p1}, LX/0Bcu;->LJIIIZ()LX/0C7E;

    move-result-object v0

    invoke-virtual {v0}, LX/0C7E;->LIZ()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, LX/0BcL;->getKey()LX/0BcX;

    move-result-object v1

    if-eqz v1, :return_original

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "FoTokRss"

    const-string v1, "RSS: inbox VO row installed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p3

    :remove_existing
    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssInboxUiBridge;->removeSyntheticVo(LX/0Bcu;)V

    :return_original
    return-object p3
.end method

.method private static isSyntheticSession(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :no

    const-string v0, "fotok-rss:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method
