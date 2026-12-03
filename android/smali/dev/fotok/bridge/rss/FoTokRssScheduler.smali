.class public final Ldev/fotok/bridge/FoTokRssScheduler;
.super Ljava/lang/Object;
.source "FoTokRssScheduler.java"

.field private static lastContext:Landroid/content/Context;

.field private static started:Z

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkNow(Landroid/content/Context;Z)V
    .registers 6

    if-eqz p0, :done

    sput-object p0, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext:Landroid/content/Context;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :done

    :try_start
    new-instance v0, Ldev/fotok/bridge/FoTokRssPollRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldev/fotok/bridge/FoTokRssPollRunnable;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    new-instance v1, Ljava/lang/Thread;

    const-string v2, "FoTokRssPoll"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    if-eqz p1, :done_try

    const-string v0, "\u0052\u0053\u0053 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u0430"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    const-string v1, "FoTokRss"

    const-string v2, "Exception in RSS check"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method

.method public static lastContext()Landroid/content/Context;
    .registers 1

    sget-object v0, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext:Landroid/content/Context;

    return-object v0
.end method

.method public static ensureBootstrapMessage(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method public static runCheckNow(Landroid/content/Context;)V
    .registers 11

    if-eqz p0, :done

    sput-object p0, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext:Landroid/content/Context;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :done

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->resetStorageIfNeeded(Landroid/content/Context;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssFetcher;->fetchAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :empty

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :deliver

    :empty
    const-string v0, "RSS: no live items"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->writeStatus(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :done_try

    :deliver
    const/4 v1, 0x0

    const/4 v5, 0x0

    const-string v6, "fotok.rss.synthetic.messages"

    const-string v7, ""

    invoke-static {p0, v6, v7}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    :iterator
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :loop
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :status

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/fotok/bridge/FoTokRssFeed;

    iget-object v3, v2, Ldev/fotok/bridge/FoTokRssFeed;->key:Ljava/lang/String;

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokRssPrefs;->isSeen(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :send

    if-eqz v5, :loop

    const-string v7, "FoTokRss"

    const-string v8, "RSS: current cached item"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :send

    :send
    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->deliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z

    move-result v4

    if-eqz v4, :loop

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokRssPrefs;->markSeen(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x0

    goto :loop

    :status
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RSS: delivered "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "FoTokRss"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->writeStatus(Landroid/content/Context;Ljava/lang/String;Z)V

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    const-string v1, "FoTokRss"

    const-string v2, "Exception in RSS runCheckNow"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "RSS: check failed"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->writeStatus(Landroid/content/Context;Ljava/lang/String;Z)V

    :done
    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .registers 6

    if-eqz p0, :done

    sput-object p0, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext:Landroid/content/Context;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :done

    sget-boolean v0, Ldev/fotok/bridge/FoTokRssScheduler;->started:Z

    if-nez v0, :done

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->resetStorageIfNeeded(Landroid/content/Context;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssScheduler;->ensureBootstrapMessage(Landroid/content/Context;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Ldev/fotok/bridge/FoTokRssPollRunnable;

    invoke-direct {v1, p0, v0}, Ldev/fotok/bridge/FoTokRssPollRunnable;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    const-wide v2, 0x7530L

    const-wide v4, 0x36ee80L

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v4

    if-eqz v4, :done_try

    const/4 v4, 0x1

    sput-boolean v4, Ldev/fotok/bridge/FoTokRssScheduler;->started:Z

    const-string v0, "FoTokRss"

    const-string v1, "RSS scheduler start"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    const-string v1, "FoTokRss"

    const-string v2, "Exception in RSS scheduler start"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
