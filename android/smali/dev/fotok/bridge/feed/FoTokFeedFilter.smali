.class public final Ldev/fotok/bridge/FoTokFeedFilter;
.super Ljava/lang/Object;
.source "FoTokFeedFilter.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAllIfAllowed(Ljava/util/List;Ljava/util/Collection;)Z
    .registers 5

    invoke-static {}, Ldev/fotok/bridge/FoTokFeedFilter;->filteringEnabled()Z

    move-result v0

    if-nez v0, :filter

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0

    :filter
    const/4 v0, 0x0

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :loop
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :done

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokFeedFilter;->addIfAllowed(Ljava/util/List;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :loop

    const/4 v0, 0x1

    goto :loop

    :done
    return v0
.end method

.method public static addIfAllowed(Ljava/util/List;Ljava/lang/Object;)Z
    .registers 3

    invoke-static {p1}, Ldev/fotok/bridge/FoTokFeedFilter;->shouldHide(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :allow

    const/4 v0, 0x0

    return v0

    :allow
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static filterList(Ljava/util/List;)Ljava/util/List;
    .registers 8

    invoke-static {}, Ldev/fotok/bridge/FoTokFeedFilter;->filteringEnabled()Z

    move-result v0

    if-eqz v0, :return_original

    if-eqz p0, :return_original

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :return_original

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :loop
    if-ge v2, v1, :done

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokFeedFilter;->shouldHide(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :allow

    if-nez v3, :next

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :copy_previous
    if-ge v5, v2, :next

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :copy_previous

    :allow
    if-eqz v3, :next

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :done
    if-eqz v3, :return_original

    return-object v3

    :return_original
    return-object p0
.end method

.method private static context()Landroid/content/Context;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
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
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_21

    return-object v0

    :catchall_21
    move-exception v1

    :done
    return-object v0
.end method

.method private static filteringEnabled()Z
    .registers 2

    const-string v0, "fotok.ads"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "fotok.photo"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "fotok.video"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :yes

    const-string v0, "fotok.stream"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :yes

    invoke-static {}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->isEnabled()Z

    move-result v0

    if-nez v0, :yes

    const/4 v0, 0x0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method

.method private static defaultEnabled(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "fotok.ads"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static isEnabled(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/fotok/bridge/FoTokFeedFilter;->context()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :done

    const-string v2, "fotok"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.enabled"

    const/4 v0, 0x1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :enabled

    const/4 v0, 0x0

    return v0

    :enabled
    const-string v2, "fotok.ads"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :default_value

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :legacy_ads

    const/4 v0, 0x1

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :legacy_ads
    const-string v2, "fotok.hide_ads"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :default_value

    const/4 v0, 0x1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :default_value
    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedFilter;->defaultEnabled(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {v1, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_11

    return v0

    :catchall_11
    move-exception p0

    const/4 v0, 0x0

    :done
    return v0
.end method

.method private static isLiveAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :done

    iget v1, p0, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->awemeType:I

    const/16 v2, 0x65

    if-eq v1, v2, :live

    return v0

    :live
    const/4 v0, 0x1

    :done
    return v0
.end method

.method private static isPhotoAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getPhotoModeImageInfo()Lcom/ss/android/ugc/aweme/feed/model/PhotoModeImageInfo;

    move-result-object v1

    if-nez v1, :photo

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getPhotoModeTextInfo()Lcom/ss/android/ugc/aweme/feed/model/PhotoModeTextInfo;

    move-result-object v1

    if-nez v1, :photo

    iget v1, p0, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->awemeType:I

    const/16 v2, 0x96

    if-eq v1, v2, :photo

    return v0

    :photo
    const/4 v0, 0x1

    :done
    return v0
.end method

.method private static isVideoAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedFilter;->isLiveAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v1

    if-eqz v1, :photo_check

    return v0

    :photo_check
    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedFilter;->isPhotoAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v1

    if-eqz v1, :video_check

    return v0

    :video_check
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;

    move-result-object v1

    if-nez v1, :video

    iget v1, p0, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->awemeType:I

    const/16 v2, 0x65

    if-eq v1, v2, :done

    const/16 v2, 0x96

    if-eq v1, v2, :done

    :video
    const/4 v0, 0x1

    :done
    return v0
.end method

.method public static shouldShowAiButton(Z)Z
    .registers 2

    const-string v0, "fotok.ai_button"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :visible

    const/4 v0, 0x0

    return v0

    :visible
    return p0
.end method

.method public static shouldHide(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    instance-of v1, p0, Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    if-nez v1, :aweme

    return v0

    :aweme
    check-cast p0, Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    :try_start_8
    invoke-static {p0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->shouldHideAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v2

    if-eqz v2, :ads

    const/4 v0, 0x1

    return v0

    :ads
    const-string v2, "fotok.ads"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :content_type

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->isAd()Z

    move-result v2

    if-eqz v2, :raw_ad

    const/4 v0, 0x1

    return v0

    :raw_ad
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getAwemeRawAd()Lcom/ss/android/ugc/aweme/feed/model/AwemeRawAd;

    move-result-object v2

    if-eqz v2, :content_type

    const/4 v0, 0x1

    return v0

    :content_type
    const-string v2, "fotok.stream"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :photo

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedFilter;->isLiveAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v2

    if-eqz v2, :photo

    const/4 v0, 0x1

    return v0

    :photo
    const-string v2, "fotok.photo"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :video

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedFilter;->isPhotoAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v2

    if-eqz v2, :video

    const/4 v0, 0x1

    return v0

    :video
    const-string v2, "fotok.video"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokFeedFilter;->isEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedFilter;->isVideoAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result v2

    if-eqz v2, :done

    const/4 v0, 0x1
    :try_end_38
    .catchall {:try_start_8 .. :try_end_38} :catchall_39

    return v0

    :catchall_39
    move-exception p0

    const/4 v0, 0x0

    :done
    return v0
.end method
