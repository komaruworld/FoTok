.class public final Ldev/fotok/bridge/FoTokRssPerson;
.super Ljava/lang/Object;
.source "FoTokRssPerson.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static avatarUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "fotok.rss.person.avatar_url"

    invoke-static {}, Ldev/fotok/bridge/FoTokRssPerson;->defaultAvatarUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokRssPerson;->trimOrDefault(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :done

    move-object v0, v1

    :done
    return-object v0
.end method

.method public static applyAvatarToObject(Ljava/lang/Object;Landroid/content/Context;)V
    .locals 8

    if-eqz p0, :done

    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssPerson;->avatarModel(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v0

    if-eqz v0, :done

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

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "urlmodel"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :next

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v4, p0, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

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
    return-void
.end method

.method public static avatarModel(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .locals 4

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->avatarUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokRssPerson;->materializedAvatarUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :empty

    new-instance v1, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-direct {v1}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUrlList(Ljava/util/List;)V

    invoke-virtual {v1, v0}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUri(Ljava/lang/String;)V

    return-object v1

    :empty
    const/4 v3, 0x0

    return-object v3
.end method

.method public static messageAvatarUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->avatarUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokRssPerson;->materializedAvatarUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static decodeBase64(Ljava/lang/String;)[B
    .locals 3

    const/16 v0, 0x2c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :decode

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :decode
    const/4 v1, 0x0

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    return-object v2
.end method

.method private static materializedAvatarUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    if-eqz p1, :done

    if-eqz p0, :done

    const-string v0, "data:image/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :done

    :try_start
    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssPerson;->decodeBase64(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    if-lez v1, :done_try

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "fotok_rss_avatar.jpg"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "file://"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :done_try
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v6

    :done
    return-object p1
.end method

.method public static buildImUser(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;
    .locals 5

    new-instance v0, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;

    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;-><init>()V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->uid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->setUid(Ljava/lang/String;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->username(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;->setUniqueId(Ljava/lang/String;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->displayName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->setNickName(Ljava/lang/String;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->avatarModel(Landroid/content/Context;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v4

    if-eqz v4, :done

    invoke-virtual {v0, v4}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->setAvatarThumb(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-virtual {v0, v4}, Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;->setAvatarMedium(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    :done
    return-object v0
.end method

.method public static displayName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "fotok.rss.person.display_name"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokRssPerson;->trimOrDefault(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->channelTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :done

    const-string v0, "FoTok news"

    :done
    return-object v0
.end method

.method public static defaultAvatarUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "data:image/jpeg;base64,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"

    return-object v0
.end method

.method private static generatedId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :positive

    neg-long v1, v1

    :positive
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static personUuid(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "fotok.rss.person.uuid"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokRssPerson;->trimOrDefault(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->username(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fotok-rss-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :done
    return-object v2
.end method

.method private static trimOrDefault(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :fallback

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :done

    :fallback
    move-object p0, p1

    :done
    return-object p0
.end method

.method public static uid(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "fotok.rss.person.uid"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokRssPerson;->trimOrDefault(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->username(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "fotok.rss"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokRssPerson;->generatedId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2}, Ldev/fotok/bridge/FoTokRssPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :done
    return-object v2
.end method

.method public static username(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "fotok.rss.person.username"

    const-string v1, "fotok_news"

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokRssPerson;->trimOrDefault(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :done
    return-object v0
.end method
