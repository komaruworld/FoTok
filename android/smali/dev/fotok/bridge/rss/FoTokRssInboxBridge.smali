.class public final Ldev/fotok/bridge/FoTokRssInboxBridge;
.super Ljava/lang/Object;
.source "FoTokRssInboxBridge.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSessionBySortOrder(Ljava/util/ArrayList;LX/0BcL;)V
    .locals 7

    invoke-virtual {p1}, LX/0BcL;->getSortOrder()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :loop
    if-ge v2, v3, :append

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, LX/0BcI;

    if-eqz v5, :next

    check-cast v4, LX/0BcI;

    invoke-interface {v4}, LX/0BcI;->getSortOrder()J

    move-result-wide v5

    cmp-long v4, v0, v5

    if-gtz v4, :insert

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :insert
    invoke-virtual {p0, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void

    :append
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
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

.method private static fieldObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v1

    :done
    return-object v0
.end method

.method private static findTemplate(Ljava/util/List;)LX/0BcL;
    .locals 4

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

    invoke-virtual {v2}, LX/0BcP;->getViewHolderType()I

    move-result v3

    const/16 v2, 0x68

    if-ne v3, v2, :loop

    :return_template
    return-object v1

    :done
    return-object v0
.end method

.method private static resolvePageKey(Ljava/lang/Object;Ljava/util/List;)LX/0BaM;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :scan_list

    instance-of v1, p0, LX/0Bcu;

    if-eqz v1, :snapshot_owner

    check-cast p0, LX/0Bcu;

    iget-object v1, p0, LX/0Bcu;->LJIIJ:LX/0BaX;

    if-eqz v1, :scan_list

    invoke-interface {v1}, LX/0BaX;->getKey()LX/0BaM;

    move-result-object v0

    if-nez v0, :done

    goto :scan_list

    :snapshot_owner
    const-string v1, "LL"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->fieldObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, LX/0Bcu;

    if-eqz v2, :scan_list

    check-cast v1, LX/0Bcu;

    iget-object v1, v1, LX/0Bcu;->LJIIJ:LX/0BaX;

    if-eqz v1, :scan_list

    invoke-interface {v1}, LX/0BaX;->getKey()LX/0BaM;

    move-result-object v0

    if-nez v0, :done

    :scan_list
    if-eqz p1, :done

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :scan_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, LX/0BcI;

    if-eqz v3, :scan_loop

    check-cast v2, LX/0BcI;

    invoke-interface {v2}, LX/0BcI;->getPageKey()LX/0BaM;

    move-result-object v0

    if-eqz v0, :scan_loop

    :done
    return-object v0
.end method

.method private static newNativeSession(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IJLandroid/content/Context;Ljava/lang/String;)LX/0BcL;
    .locals 43

    const/4 v0, 0x0

    invoke-static/range {p0 .. p1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->resolvePageKey(Ljava/lang/Object;Ljava/util/List;)LX/0BaM;

    move-result-object v1

    if-eqz v1, :done

    sget-object v2, LX/0BcW;->INSTANCE:LX/0BcW;

    new-instance v3, LX/0BcY;

    sget-object v4, LX/0BHz;->TIKTOK_SOCIAL_IM:LX/0BHz;

    move-object/from16 v5, p8

    invoke-direct/range {v3 .. v5}, LX/0BcY;-><init>(LX/0BHz;Ljava/lang/String;)V

    move-wide/from16 v4, p5

    new-instance v6, LX/0Bcg;

    move/from16 v7, p4

    const v8, 0x7f06039b

    const v9, 0x7f060385

    invoke-direct/range {v6 .. v9}, LX/0Bcg;-><init>(III)V

    invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static/range {p3 .. p3}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static/range {p7 .. p7}, Ldev/fotok/bridge/FoTokRssInboxBridge;->rssAvatarData(Landroid/content/Context;)LX/0Bcb;

    move-result-object v9

    if-nez v9, :avatar_ready

    new-instance v9, LX/0Bcb;

    invoke-direct {v9}, LX/0Bcb;-><init>()V

    :avatar_ready
    move-object/from16 v32, p8

    move-wide/from16 v33, p5

    move-object/from16 v35, p7

    invoke-static/range {v32 .. v35}, Ldev/fotok/bridge/FoTokRssInboxBridge;->newSingleExtra(Ljava/lang/String;JLandroid/content/Context;)LX/0BcP;

    move-result-object v10

    invoke-static/range {v1 .. v10}, Ldev/fotok/bridge/FoTokTikTokApi;->createRssSession(LX/0BaM;LX/0BcR;LX/0BcX;JLX/0Bce;Ljava/lang/String;Ljava/lang/CharSequence;LX/0Bcb;LX/0BcP;)LX/0BcL;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static hasRssSession(Ljava/util/List;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :done
    if-eqz p1, :done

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

    invoke-virtual {v1}, LX/0BcL;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :check_session

    const/4 v0, 0x1

    return v0

    :check_session
    invoke-virtual {v1}, LX/0BcL;->getExtra()LX/0BcP;

    move-result-object v1

    if-eqz v1, :loop

    invoke-virtual {v1}, LX/0BcP;->getSessionId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fotok-rss:"

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :loop

    const/4 v0, 0x1

    :done
    return v0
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

.method private static sessionIdFromItem(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :done

    instance-of v1, p0, LX/0BcL;

    if-eqz v1, :done

    check-cast p0, LX/0BcL;

    invoke-virtual {p0}, LX/0BcL;->getExtra()LX/0BcP;

    move-result-object p0

    if-eqz p0, :done

    invoke-virtual {p0}, LX/0BcP;->getSessionId()Ljava/lang/String;

    move-result-object v0

    :done
    return-object v0
.end method

.method public static filterSyntheticSessions(Ljava/util/List;)Ljava/util/List;
    .locals 5

    if-eqz p0, :return_original

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :done_loop

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokRssInboxBridge;->sessionIdFromItem(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssInboxBridge;->isSyntheticSession(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :keep

    const/4 v1, 0x1

    goto :loop

    :keep
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :loop

    :done_loop
    if-eqz v1, :return_original

    const-string p0, "FoTokRss"

    const-string v1, "RSS: inbox session row removed"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :return_original
    return-object p0
.end method

.method private static captureInboxUsers(Landroid/content/Context;Ljava/util/List;)V
    .locals 6

    if-eqz p0, :done
    if-eqz p1, :done

    :try_start
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :loop
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :save

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->findImUser(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    move-result-object v2

    if-eqz v2, :loop

    invoke-virtual {v2}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->getUid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :dedupe

    invoke-virtual {v2}, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;->getUniqueId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :dedupe
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :append

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :loop

    :append
    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->userJson(Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :loop

    :save
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->buildImUser(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->userJson(Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string p1, "FoTokRss"

    const-string v1, "RSS: FoTok inbox user captured"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "fotok.inbox.users.json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method private static findImUser(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :done

    instance-of v1, p0, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    if-eqz v1, :scan_fields

    check-cast p0, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    return-object p0

    :scan_fields
    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :loop
    if-ge v3, v2, :done_try

    aget-object v4, v1, v3

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    if-eqz v6, :check_extra

    check-cast v5, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    return-object v5

    :check_extra
    if-nez v5, :type_name

    goto :next

    :type_name
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v6, "X."

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :next

    invoke-static {v5}, Ldev/fotok/bridge/FoTokRssInboxBridge;->findImUserOneLevel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    move-result-object v6

    if-eqz v6, :next

    return-object v6

    :next
    add-int/lit8 v3, v3, 0x1

    goto :loop

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v7

    :done
    return-object v0
.end method

.method private static findImUserOneLevel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :loop
    if-ge v3, v2, :done_try

    aget-object v4, v1, v3

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    if-eqz v5, :next

    check-cast v4, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    return-object v4

    :next
    add-int/lit8 v3, v3, 0x1

    goto :loop

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v6

    :done
    return-object v0
.end method

.method private static userJson(Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p0, :done

    :try_start
    const-string v1, "uid"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "unique_id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "nickname"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->getNickName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "display_name"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v3

    :done
    return-object v0
.end method

.method public static inboxUsersJson(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "[]"

    if-eqz p0, :done

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "fotok.inbox.users.json"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :done

    return-object p0

    :done
    return-object v0
.end method

.method public static injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 11

    move-object v10, p0

    if-eqz p1, :return_original

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->resolveContext(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :return_original

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :filter_existing

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->captureInboxUsers(Landroid/content/Context;Ljava/util/List;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssScheduler;->ensureBootstrapMessage(Landroid/content/Context;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->getPendingUnread(Landroid/content/Context;)I

    move-result v0

    const-string v1, "fotok.rss.synthetic.messages"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :find_template
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->displayName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->hasRssSession(Ljava/util/List;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :copy_row

    goto :return_original

    :copy_row
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->channelDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :load_latest_content

    goto :have_content

    :load_latest_content
    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->latestTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :default_content

    goto :have_content

    :default_content
    const-string v4, "FoTok news"

    :have_content
    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->latestPublishedAt(Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :use_now

    goto :apply

    :use_now
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    :apply
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    move-object v8, v7

    move v9, v0

    move-object v0, v10

    move-object v1, p1

    move-object v3, v4

    move v4, v9

    move-object v7, p0

    :try_start_native
    invoke-static/range {v0 .. v8}, Ldev/fotok/bridge/FoTokRssInboxBridge;->newNativeSession(Ljava/lang/Object;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IJLandroid/content/Context;Ljava/lang/String;)LX/0BcL;

    move-result-object v8
    :try_end_native
    .catchall {:try_start_native .. :try_end_native} :native_failed

    if-eqz v8, :clone_fallback

    const-string v0, "FoTokRss"

    const-string v1, "RSS: native inbox session row created"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :prepend

    :native_failed
    move-exception v8

    :clone_fallback
    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->findTemplate(Ljava/util/List;)LX/0BcL;

    move-result-object v8

    if-eqz v8, :return_original

    invoke-virtual {v8}, LX/0BcL;->copyData()LX/0BcL;

    move-result-object v8

    instance-of v0, v8, LX/0BcL;

    if-eqz v0, :return_original

    check-cast v8, LX/0BcL;

    move-object v1, v8

    invoke-static/range {v1 .. v7}, Ldev/fotok/bridge/FoTokRssInboxBridge;->patchSessionFields(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;IJLandroid/content/Context;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->fallbackConversationId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->patchSessionKey(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v0, v5, v6, p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->patchSessionExtra(Ljava/lang/Object;Ljava/lang/String;JLandroid/content/Context;)V

    :prepend
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p0, v8}, Ldev/fotok/bridge/FoTokRssInboxBridge;->addSessionBySortOrder(Ljava/util/ArrayList;LX/0BcL;)V

    const-string p1, "FoTokRss"

    const-string v0, "RSS: inbox session row injected"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :return_original
    return-object p1

    :filter_existing
    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->filterSyntheticSessions(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private static latestJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4

    const/4 v0, 0x0

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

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
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v1

    :catchall
    move-exception v2

    return-object v0
.end method

.method private static latestPublishedAt(Ljava/lang/String;)J
    .locals 4

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->latestJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :fallback

    const-string v0, "publishedAt"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0

    :fallback
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static latestTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->latestJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :done

    const-string v1, "title"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :description

    return-object v1

    :description
    const-string v1, "description"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :done
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static patchSessionFields(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;IJLandroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->clearClonedVisualFields(Ljava/lang/Object;)V

    invoke-static {p6}, Ldev/fotok/bridge/FoTokRssInboxBridge;->rssAvatarData(Landroid/content/Context;)LX/0Bcb;

    move-result-object v0

    if-eqz v0, :set_name

    const-string v1, "LLJJJJJIL"

    invoke-static {p0, v1, v0}, Ldev/fotok/bridge/FoTokRssInboxBridge;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :set_name

    const-string v0, "LLJJJIL"

    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "LLJJJJ"

    invoke-static {p0, v0, p2}, Ldev/fotok/bridge/FoTokRssInboxBridge;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "LLJJIJIL"

    invoke-static {p0, v0, p4, p5}, Ldev/fotok/bridge/FoTokRssInboxBridge;->setLongField(Ljava/lang/Object;Ljava/lang/String;J)V

    if-gtz p3, :set_unread

    return-void

    :set_unread
    return-void
.end method

.method private static clearClonedVisualFields(Ljava/lang/Object;)V
    .locals 7

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :loop
    if-ge v2, v1, :done_try

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v5, "urlmodel"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :clear

    const-string v5, "avatar"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :clear

    const-string v5, "image"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :check_name

    goto :clear

    :check_name
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "avatar"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :clear

    const-string v5, "image"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :next

    :clear
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v6, 0x0

    invoke-virtual {v3, p0, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method private static rssAvatarData(Landroid/content/Context;)LX/0Bcb;
    .locals 2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->avatarModel(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v0

    if-eqz v0, :empty

    new-instance v1, LX/0Bcb;

    invoke-direct {v1, v0}, LX/0Bcb;-><init>(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    return-object v1

    :empty
    const/4 v1, 0x0

    return-object v1
.end method

.method private static patchSessionKey(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 2

    sget-object v0, LX/0BHz;->TIKTOK_SOCIAL_IM:LX/0BHz;

    new-instance v1, LX/0BcY;

    invoke-direct {v1, v0, p1}, LX/0BcY;-><init>(LX/0BHz;Ljava/lang/String;)V

    const-string v0, "LLJJIJIIJIL"

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static newSingleExtra(Ljava/lang/String;JLandroid/content/Context;)LX/0BcP;
    .locals 27

    new-instance v0, LX/0BcP;

    const/16 v1, 0x68

    move-object/from16 v2, p0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-wide/from16 v6, p1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {p3 .. p3}, Ldev/fotok/bridge/FoTokRssPerson;->buildImUser(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-string v25, ""

    const/16 v26, 0x0

    invoke-direct/range {v0 .. v26}, LX/0BcP;-><init>(ILjava/lang/String;ZZZJILjava/lang/Integer;Ljava/lang/String;IZJZZLX/0BVO;ZZLcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;ZZZZLjava/lang/String;Ljava/lang/Integer;)V

    return-object v0
.end method

.method private static patchSessionExtra(Ljava/lang/Object;Ljava/lang/String;JLandroid/content/Context;)V
    .locals 2

    const-string v0, "LLLLII"

    invoke-static {p1, p2, p3, p4}, Ldev/fotok/bridge/FoTokRssInboxBridge;->newSingleExtra(Ljava/lang/String;JLandroid/content/Context;)LX/0BcP;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static resolveContext(Ljava/lang/Object;)Landroid/content/Context;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :last_context

    instance-of v1, p0, Landroid/content/Context;

    if-eqz v1, :field

    check-cast p0, Landroid/content/Context;

    return-object p0

    :field
    const-string v1, "context"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokRssInboxBridge;->fieldObject(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :last_context

    check-cast v1, Landroid/content/Context;

    return-object v1

    :last_context
    invoke-static {}, Ldev/fotok/bridge/FoTokRssScheduler;->lastContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private static setLongField(Ljava/lang/Object;Ljava/lang/String;J)V
    .locals 3

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0, p2, p3}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v2

    :done
    return-void
.end method

.method private static setObjectField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v2

    :done
    return-void
.end method

.method private static textOrEmpty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :empty

    return-object p0

    :empty
    const-string v0, ""

    return-object v0
.end method
