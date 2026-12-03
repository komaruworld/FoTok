.class public final Ldev/fotok/bridge/FoTokTikTokYouFilter;
.super Ljava/lang/Object;
.source "FoTokTikTokYouFilter.java"

.field private static final PREF_ENABLED:Ljava/lang/String; = "fotok.tiktok_you"

.field private static final PREF_MASTER:Ljava/lang/String; = "fotok.enabled"

.field private static final PREFS_NAME:Ljava/lang/String; = "fotok"

.field private static final TEXT_PATTERN:Ljava/util/regex/Pattern;

.field private static volatile context:Landroid/content/Context;

.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(?iu)(?:tik[\\s_-]*tok[\\s_-]*you|tik[\\s_-]*you[\\s_-]*tok|тик[\\s_-]*ток[\\s_-]*ю|(?<![\\p{L}\\p{N}])(?:ttu|тт[\\s_-]*ю|тт[\\s_-]*йоу)(?![\\p{L}\\p{N}]))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokTikTokYouFilter;->TEXT_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_context

    move-object p0, v0

    :use_context
    sput-object p0, Ldev/fotok/bridge/FoTokTikTokYouFilter;->context:Landroid/content/Context;

    :done
    return-void
.end method

.method public static isBlockedStickerId(Ljava/lang/String;)Z
    .registers 2

    const/4 v0, 0x0

    if-eqz p0, :done

    const-string v0, "207994796531460"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :blocked

    const-string v0, "223513808472580"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :blocked

    const-string v0, "44782315868429"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :blocked

    const-string v0, "241100700169220"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :blocked

    const-string v0, "52494505007366"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :blocked

    const-string v0, "51291201061638"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :blocked
    const/4 v0, 0x1

    :done
    return v0
.end method

.method public static isEnabled()Z
    .registers 4

    const/4 v0, 0x0

    :try_start
    sget-object v1, Ldev/fotok/bridge/FoTokTikTokYouFilter;->context:Landroid/content/Context;

    if-eqz v1, :done

    const-string v2, "fotok"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.enabled"

    const/4 v0, 0x1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :disabled

    const-string v2, "fotok.tiktok_you"

    const/4 v0, 0x0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return v0

    :catchall
    move-exception v1

    :disabled
    const/4 v0, 0x0

    :done
    return v0
.end method

.method public static matchesBlockedText(Ljava/lang/String;)Z
    .registers 2

    const/4 v0, 0x0

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :not_blocked

    sget-object v0, Ldev/fotok/bridge/FoTokTikTokYouFilter;->TEXT_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return v0

    :catchall
    move-exception p0

    :not_blocked
    const/4 v0, 0x0

    :done
    return v0
.end method

.method public static shouldHideAweme(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z
    .registers 2

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->isEnabled()Z

    move-result v0

    if-eqz v0, :not_blocked

    :try_start
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getDesc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->matchesBlockedText(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :blocked

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getTitle()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->matchesBlockedText(Ljava/lang/String;)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return v0

    :catchall
    move-exception p0

    :not_blocked
    const/4 v0, 0x0

    return v0

    :blocked
    const/4 v0, 0x1

    :done
    return v0
.end method

.method public static shouldHideStickerTemplate(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->isEnabled()Z

    move-result v1

    if-eqz v1, :done

    :try_start
    iget-object p0, p0, Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;->baseRequestComponent:Lcom/ss/android/ugc/aweme/im/message/template/component/BaseRequestComponent;

    if-eqz p0, :done

    iget-object p0, p0, Lcom/ss/android/ugc/aweme/im/message/template/component/BaseRequestComponent;->queryData:Lcom/ss/android/ugc/aweme/im/message/template/component/QueryDataComponent;

    if-eqz p0, :done

    iget-object p0, p0, Lcom/ss/android/ugc/aweme/im/message/template/component/QueryDataComponent;->extras:Ljava/util/Map;

    if-eqz p0, :done

    const-string v1, "a:sticker_id"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->isBlockedStickerId(Ljava/lang/String;)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return v0

    :catchall
    move-exception p0

    const/4 v0, 0x0

    :done
    return v0
.end method
