.class public final Ldev/fotok/bridge/FoTokRssConversationBridge;
.super Ljava/lang/Object;
.source "FoTokRssConversationBridge.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendJson(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    if-nez p3, :field

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :field
    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\":\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private static addConversation(Ljava/util/List;LX/0Bfh;)V
    .locals 7

    :try_start
    invoke-virtual {p1}, LX/0Bfh;->getSortOrder()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    :loop
    if-ge v2, v3, :append

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, LX/0Bfh;

    if-eqz v5, :next

    check-cast v4, LX/0Bfh;

    invoke-virtual {v4}, LX/0Bfh;->getSortOrder()J

    move-result-wide v5

    cmp-long v4, v0, v5

    if-gtz v4, :insert

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :insert
    invoke-interface {p0, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :done_try

    :append
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v0

    return-void
.end method

.method private static buildFallbackConversation(Landroid/content/Context;ILjava/lang/String;J)LX/0Bfh;
    .locals 7

    new-instance v0, LX/0Bfh;

    invoke-direct {v0}, LX/0Bfh;-><init>()V

    invoke-virtual {v0, p2}, LX/0Bfh;->setConversationId(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LX/0Bfh;->setConversationType(I)V

    invoke-virtual {v0, v1}, LX/0Bfh;->setInboxType(I)V

    invoke-virtual {v0, v1}, LX/0Bfh;->setIsMember(Z)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, LX/0Bfh;->setMemberCount(I)V

    int-to-long v2, p1

    invoke-virtual {v0, v2, v3}, LX/0Bfh;->setUnreadCount(J)V
    # unreadCount

    invoke-virtual {v0, p1}, LX/0Bfh;->setFakeUnreadCount(I)V
    # fakeUnreadCount

    invoke-virtual {v0, p3, p4}, LX/0Bfh;->setUpdatedTime(J)V

    invoke-virtual {v0, p3, p4}, LX/0Bfh;->setSortOrder(J)V

    const-string v2, "fotok.rss.synthetic.messages"

    const-string v3, ""

    invoke-static {p0, v2, v3}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->latestFallbackFeed(Ljava/lang/String;)Ldev/fotok/bridge/FoTokRssFeed;

    move-result-object v2

    if-eqz v2, :done

    invoke-static {p0, p2, v2}, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->buildMessage(Landroid/content/Context;Ljava/lang/String;Ldev/fotok/bridge/FoTokRssFeed;)LX/0BVO;

    move-result-object v4

    if-eqz v4, :done

    invoke-virtual {v4, v1}, LX/0BVO;->setConversationType(I)V

    invoke-virtual {v4, p3, p4}, LX/0BVO;->setCreatedAt(J)V

    invoke-virtual {v4, p3, p4}, LX/0BVO;->setOrderIndex(J)V

    invoke-virtual {v4, p3, p4}, LX/0BVO;->setIndex(J)V

    invoke-static {v4, p3, p4}, Ldev/fotok/bridge/FoTokTikTokApi;->setPreviewConversationIndex(LX/0BVO;J)V

    invoke-virtual {v0, p3, p4}, LX/0Bfh;->setLastMessageIndex(J)V

    invoke-virtual {v0, v4}, LX/0Bfh;->setLastShowMessage(LX/0BVO;)Z

    :done
    return-object v0
.end method

.method public static clearFallbackUnread(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->clearPendingUnread(Landroid/content/Context;)V

    return-void
.end method

.method private static conversationIdFromItem(Ljava/lang/Object;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :done

    instance-of v1, p0, LX/0Bfh;

    if-eqz v1, :wrapped

    check-cast p0, LX/0Bfh;

    invoke-virtual {p0}, LX/0Bfh;->getConversationId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :wrapped
    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "LIZ"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, LX/0Bfh;

    if-eqz v2, :done

    check-cast v1, LX/0Bfh;

    invoke-virtual {v1}, LX/0Bfh;->getConversationId()Ljava/lang/String;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v3

    :done
    return-object v0
.end method

.method private static fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fotok-rss:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->personUuid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static hasConversationId(Ljava/util/List;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :done
    if-eqz p1, :done

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->conversationIdFromItem(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :loop

    const/4 v0, 0x1

    :done
    return v0
.end method

.method private static removeConversationId(Ljava/util/List;Ljava/lang/String;)V
    .locals 4

    if-eqz p0, :done
    if-eqz p1, :done

    :try_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :done_try

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->conversationIdFromItem(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :loop

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    const-string v2, "FoTokRss"

    const-string v3, "RSS: fallback conversation removed"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :loop

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :done

    :done
    return-void
.end method

.method public static injectFallbackConversation(Ljava/lang/Object;Ljava/util/List;)V
    .locals 8

    if-eqz p1, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->resolveContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :done

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :remove_existing

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssPrefs;->getPendingUnread(Landroid/content/Context;)I

    move-result v1

    const-string v2, "fotok.rss.synthetic.messages"

    const-string v3, ""

    invoke-static {v0, v2, v3}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :build
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->hasConversationId(Ljava/util/List;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :create

    goto :done

    :create
    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->latestFallbackTime(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v0, v1, v3, v4, v5}, Ldev/fotok/bridge/FoTokRssConversationBridge;->buildFallbackConversation(Landroid/content/Context;ILjava/lang/String;J)LX/0Bfh;

    move-result-object v6

    if-eqz v6, :done

    invoke-static {p1, v6}, Ldev/fotok/bridge/FoTokRssConversationBridge;->addConversation(Ljava/util/List;LX/0Bfh;)V

    const-string v7, "FoTokRss"

    const-string p0, "RSS: fallback conversation injected"

    invoke-static {v7, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void

    :remove_existing
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->removeConversationId(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method private static latestFallbackFeed(Ljava/lang/String;)Ldev/fotok/bridge/FoTokRssFeed;
    .locals 11

    const/4 v0, 0x0

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :find_line

    return-object v0

    :find_line
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :slice

    goto :parse

    :slice
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :parse
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Ldev/fotok/bridge/FoTokRssFeed;

    const-string v3, "key"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "title"

    const-string v5, ""

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "link"

    const-string v6, ""

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "description"

    const-string v7, ""

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "publishedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v1, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    const-string v9, "feedUrl"

    const-string v10, ""

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct/range {v2 .. v9}, Ldev/fotok/bridge/FoTokRssFeed;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v2

    :catchall
    move-exception v1

    return-object v0
.end method

.method private static latestFallbackTime(Ljava/lang/String;)J
    .locals 4

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->latestFallbackFeed(Ljava/lang/String;)Ldev/fotok/bridge/FoTokRssFeed;

    move-result-object v0

    if-eqz v0, :now

    iget-wide v1, v0, Ldev/fotok/bridge/FoTokRssFeed;->publishedAt:J

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-lez v0, :now

    return-wide v1

    :now
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static resolveContext(Ljava/lang/Object;)Landroid/content/Context;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :last_context

    instance-of v1, p0, Landroid/content/Context;

    if-eqz v1, :field

    check-cast p0, Landroid/content/Context;

    return-object p0

    :field
    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "context"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :last_context

    check-cast v1, Landroid/content/Context;

    return-object v1
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v3

    :last_context
    invoke-static {}, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private static deliverNative(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z
    .locals 12

    const/4 v0, 0x0

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->ensureConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :service

    return v0

    :service
    const-class v2, Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/FakeMsgOperatorService;

    invoke-static {v2}, Lcom/ss/android/ugc/aweme/framework/services/PluggableExtentionKt;->pluggableSpiForReal(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/FakeMsgOperatorService;

    if-eqz v2, :fail

    new-instance v3, LX/0nzZ;

    invoke-direct {v3}, LX/0nzZ;-><init>()V

    invoke-virtual {v3, p0}, LX/0nzZ;->LIZJ(Landroid/content/Context;)V

    const/16 v4, 0x1c85

    invoke-virtual {v3, v4}, LX/0nzZ;->LIZLLL(I)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->personUuid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Ldev/fotok/bridge/FoTokRssFeed;->key:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fotok-rss-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->uid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    iput-object v5, v3, LX/0nzZ;->LIZLLL:Ljava/lang/Long;

    iput-object p1, v3, LX/0nzZ;->LJFF:Ljava/lang/Object;

    const/4 v5, 0x0

    move-object v6, v2

    move-object v7, v1

    move-object v8, v3

    move-object v9, v4

    move-object v10, v5

    move-object v11, v5

    invoke-static/range {v6 .. v11}, Ldev/fotok/bridge/FoTokTikTokApi;->insertLocalRssMessage(Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/FakeMsgOperatorService;Ljava/lang/String;LX/0nzZ;Ljava/lang/String;LX/0o9i;Ljava/lang/Long;)LX/0o9g;

    move-result-object v1

    if-eqz v1, :fail

    const/4 v0, 0x1

    return v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v1

    const-string v2, "FoTokRss"

    const-string v3, "Native RSS delivery failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :fail
    return v0
.end method

.method public static deliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :done
    if-eqz p1, :done

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->deliverNative(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z

    move-result v1

    if-eqz v1, :fallback

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackDeliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z

    move-result v2

    const-string p1, "RSS: native message mirrored to fallback"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokRssPrefs;->writeStatus(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string p0, "FoTokRss"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :fallback
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackDeliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z

    move-result v0

    :done
    return v0
.end method

.method private static ensureConversationId(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const-string v0, "fotok.rss.native.conversation_id"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :generate

    return-object v2

    :generate
    nop

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :store

    return-object v1

    :store
    invoke-static {p0, v0, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :fallback

    return-object v2

    :fallback
    move-exception v2

    return-object v1
.end method

.method public static hasRenderableFallbackMessages(Landroid/content/Context;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :done

    const-string v1, "fotok.rss.synthetic.messages"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :done

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :loop
    if-ge v3, v2, :done

    aget-object v4, v1, v3

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssConversationBridge;->latestFallbackFeed(Ljava/lang/String;)Ldev/fotok/bridge/FoTokRssFeed;

    move-result-object v4

    if-eqz v4, :next

    const/4 v0, 0x1

    return v0

    :next
    add-int/lit8 v3, v3, 0x1

    goto :loop

    :done
    return v0
.end method

.method public static fallbackDeliver(Landroid/content/Context;Ldev/fotok/bridge/FoTokRssFeed;)Z
    .locals 7

    const/4 v0, 0x0

    :try_start
    const-string v1, "fotok.rss.synthetic.messages"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :prefix

    goto :item

    :prefix
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :item
    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->messageJson(Ldev/fotok/bridge/FoTokRssFeed;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v1, v3}, Ldev/fotok/bridge/FoTokRssPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->incrementPendingUnread(Landroid/content/Context;)V

    const-string v1, "RSS: fallback message saved"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->writeStatus(Landroid/content/Context;Ljava/lang/String;Z)V

    return v2
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v1

    const-string v2, "FoTokRss"

    const-string v3, "Fallback RSS delivery failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private static jsonEscape(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v1, "\\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static messageBody(Ldev/fotok/bridge/FoTokRssFeed;)Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssFeed;->description:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :use_title

    goto :link

    :use_title
    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssFeed;->title:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :link
    iget-object p0, p0, Ldev/fotok/bridge/FoTokRssFeed;->link:Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :done

    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :done

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :append_link

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :append_link
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static messageJson(Ldev/fotok/bridge/FoTokRssFeed;)Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokRssFeed;->key:Ljava/lang/String;

    const-string v2, "key"

    const/4 v3, 0x1

    invoke-static {v0, v2, v1, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokRssFeed;->title:Ljava/lang/String;

    const-string v2, "title"

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokRssFeed;->link:Ljava/lang/String;

    const-string v2, "link"

    invoke-static {v0, v2, v1, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokRssFeed;->description:Ljava/lang/String;

    const-string v2, "description"

    invoke-static {v0, v2, v1, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokRssFeed;->feedUrl:Ljava/lang/String;

    const-string v2, "feedUrl"

    invoke-static {v0, v2, v1, v3}, Ldev/fotok/bridge/FoTokRssConversationBridge;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, ",\"publishedAt\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldev/fotok/bridge/FoTokRssFeed;->publishedAt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",\"body\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->messageBody(Ldev/fotok/bridge/FoTokRssFeed;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static resolveVisibleMessages(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 2

    if-eqz p0, :done

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :done_try

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :done_try

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackVisibleMessages(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :done

    :done
    return-object p1
.end method

.method private static fallbackVisibleMessages(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 8

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :done

    const-string v0, "fotok.rss.synthetic.messages"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :done

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :loop
    if-ge v3, v2, :check_built

    aget-object v4, v0, v3

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :parse

    goto :next

    :parse
    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssConversationBridge;->latestFallbackFeed(Ljava/lang/String;)Ldev/fotok/bridge/FoTokRssFeed;

    move-result-object v5

    if-eqz v5, :next

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssConversationBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6, v5}, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->buildMessage(Landroid/content/Context;Ljava/lang/String;Ldev/fotok/bridge/FoTokRssFeed;)LX/0BVO;

    move-result-object v5

    if-eqz v5, :next

    invoke-static {v1, v5}, Ldev/fotok/bridge/FoTokFeedFilter;->addIfAllowed(Ljava/util/List;Ljava/lang/Object;)Z

    :next
    add-int/lit8 v3, v3, 0x1

    goto :loop

    :check_built
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :done

    move-object p1, v1

    :done
    return-object p1
.end method

.method private static textOrEmpty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :empty

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :empty
    const-string p0, ""

    return-object p0
.end method
