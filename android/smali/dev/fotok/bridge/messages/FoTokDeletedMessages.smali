.class public final Ldev/fotok/bridge/FoTokDeletedMessages;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;,
        Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;,
        Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;,
        Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;,
        Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;,
        Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;,
        Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;,
        Ldev/fotok/bridge/FoTokDeletedMessages$ToastTask;,
        Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;
    }
.end annotation

.field private static final AUDIO_MESSAGE_TYPE:I = 0x2716

.field private static final DATABASE_DIRECTORY:Ljava/lang/String; = "fotok_deleted"

.field private static final DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final DATABASE_NAME:Ljava/lang/String; = "fotok_deleted_messages.db"

.field private static final DEFAULT_RETENTION_DAYS:I = 0x1e

.field private static final GSDK_AUDIO_MESSAGE_TYPE:I = 0x271b

.field private static final HELLO_STICKER_MESSAGE_TYPE:I = 0xf

.field private static final IMAGE_MESSAGE_TYPE:I = 0x2713

.field private static final LEGACY_AUDIO_MESSAGE_TYPE:I = 0x3

.field private static final LEGACY_IMAGE_MESSAGE_TYPE:I = 0x2

.field private static final LEGACY_PREVIEW_MARKER:Ljava/lang/String; = "\n\u21b3 "

.field private static final LEGACY_STICKER_MESSAGE_TYPE:I = 0x5

.field private static final LEGACY_VIDEO_MESSAGE_TYPE:I = 0x4

.field private static final MAX_MEDIA_CACHE_BYTES:J = 0x10000000L

.field private static final MAX_MEMORY_SNAPSHOTS:I = 0x400

.field private static final MAX_STICKER_BYTES:J = 0x800000L

.field private static final MAX_STICKER_PREVIEW_DP:I = 0x40

.field private static final MAX_VOICE_BYTES:J = 0x4000000L

.field private static final MEDIA_DIRECTORY:Ljava/lang/String; = "media"

.field private static final MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final MEDIA_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final MEMORY:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREFS_NAME:Ljava/lang/String; = "fotok"

.field private static final PREF_CACHE_STICKERS:Ljava/lang/String; = "fotok.deleted.cache_stickers"

.field private static final PREF_CACHE_VOICE:Ljava/lang/String; = "fotok.deleted.cache_voice"

.field private static final PREF_ENABLED:Ljava/lang/String; = "fotok.deleted.enabled"

.field private static final PREF_RETENTION:Ljava/lang/String; = "fotok.deleted.retention_days"

.field private static final PREVIEW_MARKER:Ljava/lang/String; = "\n\u2063"

.field private static final RECALL_MESSAGE_TYPE:I = 0xc365

.field private static final STAGING_RETENTION_DAYS:I = 0x5a

.field private static final STICKER_BINDINGS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;",
            ">;"
        }
    .end annotation
.end field

.field private static final STICKER_MESSAGE_TYPE:I = 0x2712

.field private static final TAG:Ljava/lang/String; = "FoTokDeletedMessages"

.field private static final TEMPLATE_AUDIO_MESSAGE_TYPE:I = 0x715

.field private static final TEMPLATE_IMAGE_MESSAGE_TYPE:I = 0x709

.field private static final TEMPLATE_PICTURE_MESSAGE_TYPE:I = 0x70a

.field private static final TEMPLATE_SHARED_VIDEO_MESSAGE_TYPE:I = 0x711

.field private static final TEMPLATE_STICKER_MESSAGE_TYPE:I = 0x70d

.field private static final TEMPLATE_VIDEO_MESSAGE_TYPE:I = 0x70b

.field private static final TEXT_PREVIEW_PREFIX:Ljava/lang/String; = "\u21b3 "

.field private static final VIDEO_MESSAGE_TYPE:I = 0x2714

.field private static volatile cachedAccountAtMs:J

.field private static volatile cachedAccountUid:Ljava/lang/String;

.field private static volatile context:Landroid/content/Context;

.field private static volatile database:Landroid/database/sqlite/SQLiteDatabase;

.field private static volatile mainProcess:Z

.field private static volatile mediaPlayer:Landroid/media/MediaPlayer;

.method static constructor <clinit>()V
    .registers 1

    .line 106
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 108
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    .line 109
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    .line 111
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 113
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->STICKER_BINDINGS:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Ljava/lang/Object;)Ljava/util/List;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->wireStickerUrls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->binaryStickerUrl(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/util/List;
    .registers 3

    .line 67
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ljava/util/List;Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Ljava/lang/String;Ljava/util/List;)V
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1500(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;
    .registers 4

    .line 67
    invoke-static {p0, p1, p2, p3}, Ldev/fotok/bridge/FoTokDeletedMessages;->preferredVideoRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 4

    .line 67
    invoke-static {p0, p1, p2, p3}, Ldev/fotok/bridge/FoTokDeletedMessages;->preferredRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->prioritizeUrl(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 67
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->preview(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/Object;)I
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->intValue(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->persist(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    return-void
.end method

.method static synthetic access$2100(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)V
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->persistRecall(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)V

    return-void
.end method

.method static synthetic access$2200(Ljava/lang/String;)V
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->clearAccount(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->exportAccount(Ljava/lang/String;Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$2400(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5

    .line 67
    invoke-static {p0, p1, p2, p3, p4}, Ldev/fotok/bridge/FoTokDeletedMessages;->updateCachedMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method static synthetic access$2500(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->persistMediaMetadata(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    return-void
.end method

.method static synthetic access$2600(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700()Ljava/util/concurrent/ExecutorService;
    .registers 1

    .line 67
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$2800()V
    .registers 0

    .line 67
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->trimMediaCache()V

    return-void
.end method

.method static synthetic access$2900()Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 67
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3000()Ljava/io/File;
    .registers 1

    .line 67
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaRoot()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3100(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3200(Ljava/io/Closeable;)V
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method

.method static synthetic access$3300(Landroid/widget/TextView;Ljava/lang/Object;)V
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->bindRecallInternal(Landroid/widget/TextView;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$3400(Landroid/content/Context;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->openSnapshot(Landroid/content/Context;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    return-void
.end method

.method static synthetic access$3500()Landroid/media/MediaPlayer;
    .registers 1

    .line 67
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$3502(Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .registers 1

    .line 67
    sput-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$3600()Landroid/content/Context;
    .registers 1

    .line 67
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$400(Ljava/lang/Object;)J
    .registers 3

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->longValue(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$500(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->messageKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/Object;)Z
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->booleanValue(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->parseObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(I)Ljava/lang/String;
    .registers 1

    .line 67
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaKindForMessageType(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lorg/json/JSONObject;Lorg/json/JSONObject;I)Ljava/lang/String;
    .registers 3

    .line 67
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->detectMediaKind(Lorg/json/JSONObject;Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1385
    if-eqz p1, :cond_1b

    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->isOpenableUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-ge v0, v1, :cond_1b

    .line 1386
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_1b

    .line 1389
    :cond_17
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1390
    return-void

    .line 1387
    :cond_1b
    :goto_1b
    return-void
.end method

.method private static applyStickerPreview(Landroid/widget/TextView;Landroid/graphics/drawable/BitmapDrawable;)V
    .registers 7

    .line 411
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 412
    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v3, v0, v2

    const/4 v4, 0x2

    aget-object v0, v0, v4

    invoke-virtual {p0, v1, v3, v0, p1}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 414
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 415
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 416
    return-void
.end method

.method private static binaryStickerUrl(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 1560
    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x7

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->findProtoString(Ljava/lang/Object;[I)Ljava/lang/String;

    move-result-object p0

    .line 1561
    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const-string p0, ""

    :goto_16
    return-object p0
.end method

.method private static binaryValue(Ljava/lang/Object;)[B
    .registers 2

    .line 1401
    const-string v0, "toByteArray"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1402
    instance-of v0, p0, [B

    if-eqz v0, :cond_d

    check-cast p0, [B

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return-object p0
.end method

.method private static binaryVideoId(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 1556
    const/4 v0, 0x5

    const/4 v1, 0x1

    filled-new-array {v0, v1, v1}, [I

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->findProtoString(Ljava/lang/Object;[I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->normalizeItemId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static binaryVideoNavigationUrl(Ljava/lang/Object;)Ljava/lang/String;
    .registers 7

    .line 1541
    const/4 v0, 0x3

    new-array v1, v0, [[I

    const/4 v2, 0x5

    const/4 v3, 0x1

    filled-new-array {v2, v3, v2, v3}, [I

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    filled-new-array {v2, v0, v3}, [I

    move-result-object v4

    aput-object v4, v1, v3

    const/4 v4, 0x4

    filled-new-array {v2, v4, v0, v3}, [I

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 1546
    nop

    :goto_1b
    if-ge v5, v0, :cond_2d

    aget-object v2, v1, v5

    .line 1547
    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->findProtoString(Ljava/lang/Object;[I)Ljava/lang/String;

    move-result-object v2

    .line 1548
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->isVideoNavigationUri(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 1549
    return-object v2

    .line 1546
    :cond_2a
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    .line 1552
    :cond_2d
    const-string p0, ""

    return-object p0
.end method

.method public static bindRecall(Landroid/widget/TextView;Ljava/lang/Object;)V
    .registers 3

    .line 223
    :try_start_0
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->bindRecallInternal(Landroid/widget/TextView;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 226
    goto :goto_c

    .line 224
    :catchall_4
    move-exception p0

    .line 225
    const-string p1, "FoTokDeletedMessages"

    const-string v0, "Unable to bind recalled message"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 227
    :goto_c
    return-void
.end method

.method private static bindRecallInternal(Landroid/widget/TextView;Ljava/lang/Object;)V
    .registers 13

    .line 230
    if-eqz p0, :cond_15e

    if-nez p1, :cond_6

    goto/16 :goto_15e

    .line 233
    :cond_6
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 234
    if-eqz v0, :cond_15d

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_15d

    sget-boolean v1, Ldev/fotok/bridge/FoTokDeletedMessages;->mainProcess:Z

    if-nez v1, :cond_16

    goto/16 :goto_15d

    .line 237
    :cond_16
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->clearStickerPreview(Landroid/widget/TextView;)V

    .line 238
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUid()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->from(Ljava/lang/Object;Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object v1

    .line 239
    if-nez v1, :cond_24

    .line 240
    return-void

    .line 243
    :cond_24
    sget-object v2, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->cacheKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 244
    if-nez v2, :cond_41

    .line 245
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findSnapshot(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object v2

    .line 246
    if-eqz v2, :cond_41

    .line 247
    sget-object v3, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    :cond_41
    const-string v3, "sticker"

    if-eqz v2, :cond_50

    iget-object v4, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 251
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->discardInvalidStickerMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    .line 253
    :cond_50
    if-eqz v2, :cond_7b

    iget-object v4, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7b

    iget-object v4, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 254
    invoke-static {v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_7b

    .line 255
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findSnapshot(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object v4

    .line 256
    if-eqz v4, :cond_7b

    iget-object v5, v4, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 257
    invoke-static {v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_7b

    .line 258
    nop

    .line 259
    sget-object v2, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v4

    .line 262
    :cond_7b
    if-eqz v2, :cond_91

    iget-object v4, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_91

    iget-object v4, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 263
    invoke-static {v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_91

    .line 264
    invoke-static {p1, v1, v2, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->enrichRecalledSticker(Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Landroid/content/Context;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object v2

    .line 266
    :cond_91
    if-nez v2, :cond_b0

    .line 267
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "No recalled snapshot for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FoTokDeletedMessages"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    return-void

    .line 270
    :cond_b0
    iget-object v1, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->preview:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b9

    .line 271
    return-void

    .line 274
    :cond_b9
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 275
    new-instance v4, Landroid/text/SpannableStringBuilder;

    invoke-direct {v4}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 276
    const-string v5, "\n\u2063"

    if-eqz v1, :cond_e5

    .line 277
    invoke-virtual {v4, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 278
    invoke-virtual {v4}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 279
    nop

    .line 280
    invoke-virtual {v1, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    .line 281
    const-string v7, "\n\u21b3 "

    invoke-virtual {v1, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 279
    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 282
    if-ltz v1, :cond_e5

    .line 283
    invoke-virtual {v4}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v4, v1, v6}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 286
    :cond_e5
    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->stickerPreviewDrawable(Landroid/widget/TextView;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    .line 288
    const/4 v6, 0x0

    if-nez v1, :cond_103

    .line 289
    invoke-virtual {v4, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 290
    invoke-virtual {v4}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 291
    const-string v7, "\u21b3 "

    invoke-virtual {v4, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v7

    iget-object v8, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->preview:Ljava/lang/String;

    invoke-static {v8}, Ldev/fotok/bridge/FoTokDeletedMessages;->limitPreview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_104

    .line 293
    :cond_103
    move v5, v6

    .line 295
    :goto_104
    invoke-virtual {v4}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 297
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v8

    .line 298
    const v9, 0xffffff

    and-int/2addr v8, v9

    const/high16 v9, -0x67000000

    or-int/2addr v8, v9

    .line 299
    new-instance v9, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v9, v8}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v10, 0x21

    invoke-virtual {v4, v9, v6, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 304
    invoke-virtual {v2}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->canOpen()Z

    move-result v6

    if-eqz v6, :cond_136

    .line 305
    new-instance v6, Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;

    invoke-direct {v6, v2, v8}, Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;-><init>(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;I)V

    invoke-virtual {v4, v6, v5, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 310
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v5

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 311
    const/4 v5, 0x1

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 313
    :cond_136
    const/4 v5, 0x5

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 314
    invoke-virtual {p0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 315
    if-eqz v1, :cond_145

    .line 316
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->applyStickerPreview(Landroid/widget/TextView;Landroid/graphics/drawable/BitmapDrawable;)V

    .line 317
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->reserveStickerPreviewSpace(Landroid/widget/TextView;Landroid/graphics/drawable/BitmapDrawable;)V

    .line 319
    :cond_145
    if-nez v1, :cond_15c

    iget-object v1, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15c

    .line 320
    invoke-virtual {v2, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->shouldCacheMedia(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15c

    .line 321
    invoke-virtual {v4}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v2, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->watchSticker(Landroid/widget/TextView;Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V

    .line 323
    :cond_15c
    return-void

    .line 235
    :cond_15d
    :goto_15d
    return-void

    .line 231
    :cond_15e
    :goto_15e
    return-void
.end method

.method private static booleanValue(Ljava/lang/Object;)Z
    .registers 2

    .line 1225
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_e

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public static capture(Ljava/lang/Object;)V
    .registers 6

    .line 141
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 142
    if-eqz v0, :cond_7e

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7e

    sget-boolean v0, Ldev/fotok/bridge/FoTokDeletedMessages;->mainProcess:Z

    if-nez v0, :cond_f

    goto :goto_7e

    .line 146
    :cond_f
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUid()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->from(Ljava/lang/Object;Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object v0

    .line 147
    if-nez v0, :cond_1a

    .line 148
    return-void

    .line 151
    :cond_1a
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->from(Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object p0

    .line 152
    if-eqz p0, :cond_7d

    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageType:I

    const v1, 0xc365

    if-ne v0, v1, :cond_28

    goto :goto_7d

    .line 156
    :cond_28
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/16 v1, 0x400

    if-lt v0, v1, :cond_37

    .line 157
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 159
    :cond_37
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 160
    if-eqz v0, :cond_73

    .line 161
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v1, v2, :cond_54

    .line 162
    return-void

    .line 164
    :cond_54
    iget-object v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    if-eqz v1, :cond_66

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    if-nez v1, :cond_66

    .line 165
    iget-object v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    iget-object v2, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mimeType:Ljava/lang/String;

    iget-wide v3, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->byteCount:J

    invoke-virtual {p0, v1, v2, v3, v4}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->withCachedMedia(Ljava/lang/String;Ljava/lang/String;J)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object p0

    .line 168
    :cond_66
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    .line 169
    return-void

    .line 173
    :cond_73
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->save(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 174
    return-void

    .line 153
    :cond_7d
    :goto_7d
    return-void

    .line 143
    :cond_7e
    :goto_7e
    return-void
.end method

.method private static clearAccount(Ljava/lang/String;)V
    .registers 10

    .line 797
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 798
    if-nez v0, :cond_7

    .line 799
    return-void

    .line 801
    :cond_7
    nop

    .line 803
    const/4 v8, 0x0

    :try_start_9
    const-string v1, "message_snapshots"

    const-string v2, "local_relative_path"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "account_uid=? AND local_relative_path IS NOT NULL"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 811
    :goto_1e
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 812
    const/4 v1, 0x0

    invoke-interface {v8, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->deleteRelativeMedia(Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_9 .. :try_end_2c} :catchall_6b

    goto :goto_1e

    .line 815
    :cond_2d
    if-eqz v8, :cond_32

    .line 816
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 819
    :cond_32
    const-string v1, "account_uid=?"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "message_snapshots"

    invoke-virtual {v0, v3, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 821
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 822
    :cond_47
    :goto_47
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_65

    .line 823
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 824
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_47

    .line 827
    :cond_65
    const-string p0, "\u0410\u0440\u0445\u0438\u0432 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0445 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439 \u043e\u0447\u0438\u0449\u0435\u043d"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->postToast(Ljava/lang/String;)V

    .line 828
    return-void

    .line 815
    :catchall_6b
    move-exception v0

    move-object p0, v0

    if-eqz v8, :cond_72

    .line 816
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 818
    :cond_72
    throw p0
.end method

.method public static clearCurrentAccount(Landroid/content/Context;)V
    .registers 2

    .line 508
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->init(Landroid/content/Context;)V

    .line 509
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUid()Ljava/lang/String;

    move-result-object p0

    .line 510
    if-nez p0, :cond_f

    .line 511
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u044c \u0442\u0435\u043a\u0443\u0449\u0438\u0439 \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->postToast(Ljava/lang/String;)V

    .line 512
    return-void

    .line 514
    :cond_f
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->clear(Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 515
    return-void
.end method

.method private static clearStickerBinding(Ljava/lang/String;)V
    .registers 2

    .line 474
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->STICKER_BINDINGS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    return-void
.end method

.method private static clearStickerPreview(Landroid/widget/TextView;)V
    .registers 6

    .line 400
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 401
    const/4 v1, 0x3

    aget-object v1, v0, v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    .line 402
    aget-object v1, v0, v2

    const/4 v3, 0x1

    aget-object v3, v0, v3

    const/4 v4, 0x2

    aget-object v0, v0, v4

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v3, v0, v4}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 405
    :cond_16
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 406
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 407
    return-void
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .registers 1

    .line 1190
    if-nez p0, :cond_3

    .line 1191
    return-void

    .line 1194
    :cond_3
    :try_start_3
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6} :catch_7

    .line 1197
    goto :goto_8

    .line 1195
    :catch_7
    move-exception p0

    .line 1198
    :goto_8
    return-void
.end method

.method private static collectBinaryUrls(Ljava/lang/Object;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1393
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->binaryValue(Ljava/lang/Object;)[B

    move-result-object p0

    .line 1394
    if-nez p0, :cond_7

    .line 1395
    return-void

    .line 1397
    :cond_7
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectBinaryUrls([BIILjava/util/List;I)V

    .line 1398
    return-void
.end method

.method private static collectBinaryUrls([BIILjava/util/List;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 1407
    const/16 v0, 0xc

    if-gt p4, v0, :cond_7e

    if-ge p1, p2, :cond_7e

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_10

    goto/16 :goto_7e

    .line 1410
    :cond_10
    const/4 v0, 0x1

    new-array v2, v0, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    .line 1411
    :goto_16
    aget p1, v2, v3

    if-ge p1, p2, :cond_7d

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    if-ge p1, v1, :cond_7d

    .line 1412
    invoke-static {p0, p2, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->readVarint([BI[I)J

    move-result-wide v4

    .line 1413
    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-gtz p1, :cond_2b

    .line 1414
    return-void

    .line 1416
    :cond_2b
    const-wide/16 v8, 0x7

    and-long/2addr v4, v8

    long-to-int p1, v4

    .line 1417
    if-nez p1, :cond_3a

    .line 1418
    invoke-static {p0, p2, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->readVarint([BI[I)J

    move-result-wide v4

    cmp-long p1, v4, v6

    if-gez p1, :cond_71

    .line 1419
    return-void

    .line 1421
    :cond_3a
    if-ne p1, v0, :cond_43

    .line 1422
    aget p1, v2, v3

    add-int/lit8 p1, p1, 0x8

    aput p1, v2, v3

    goto :goto_71

    .line 1423
    :cond_43
    const/4 v4, 0x2

    if-ne p1, v4, :cond_68

    .line 1424
    invoke-static {p0, p2, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->readVarint([BI[I)J

    move-result-wide v4

    .line 1425
    cmp-long p1, v4, v6

    if-ltz p1, :cond_67

    aget p1, v2, v3

    sub-int p1, p2, p1

    int-to-long v6, p1

    cmp-long p1, v4, v6

    if-lez p1, :cond_58

    goto :goto_67

    .line 1428
    :cond_58
    aget p1, v2, v3

    .line 1429
    long-to-int v4, v4

    add-int/2addr v4, p1

    .line 1430
    invoke-static {p0, p1, v4, p3}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText([BIILjava/util/List;)V

    .line 1431
    add-int/lit8 v5, p4, 0x1

    invoke-static {p0, p1, v4, p3, v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectBinaryUrls([BIILjava/util/List;I)V

    .line 1432
    aput v4, v2, v3

    .line 1433
    goto :goto_71

    .line 1426
    :cond_67
    :goto_67
    return-void

    .line 1433
    :cond_68
    const/4 v4, 0x5

    if-ne p1, v4, :cond_7c

    .line 1434
    aget p1, v2, v3

    add-int/lit8 p1, p1, 0x4

    aput p1, v2, v3

    .line 1438
    :cond_71
    :goto_71
    aget p1, v2, v3

    if-ltz p1, :cond_7b

    aget p1, v2, v3

    if-le p1, p2, :cond_7a

    goto :goto_7b

    .line 1441
    :cond_7a
    goto :goto_16

    .line 1439
    :cond_7b
    :goto_7b
    return-void

    .line 1436
    :cond_7c
    return-void

    .line 1442
    :cond_7d
    return-void

    .line 1408
    :cond_7e
    :goto_7e
    return-void
.end method

.method private static collectKeys(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 1298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1299
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectKeys(Ljava/lang/Object;Ljava/lang/StringBuilder;I)V

    .line 1300
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static collectKeys(Ljava/lang/Object;Ljava/lang/StringBuilder;I)V
    .registers 6

    .line 1304
    if-eqz p0, :cond_5e

    const/16 v0, 0xa

    if-le p2, v0, :cond_7

    goto :goto_5e

    .line 1307
    :cond_7
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_31

    .line 1308
    check-cast p0, Lorg/json/JSONObject;

    .line 1309
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 1310
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 1311
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1312
    const/16 v2, 0x20

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1313
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectKeys(Ljava/lang/Object;Ljava/lang/StringBuilder;I)V

    .line 1314
    goto :goto_11

    .line 1315
    :cond_30
    goto :goto_5d

    :cond_31
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_4a

    .line 1316
    check-cast p0, Lorg/json/JSONArray;

    .line 1317
    const/4 v0, 0x0

    :goto_38
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_5c

    .line 1318
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectKeys(Ljava/lang/Object;Ljava/lang/StringBuilder;I)V

    .line 1317
    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    .line 1320
    :cond_4a
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_5c

    .line 1321
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->nestedJsonValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1322
    if-eqz p0, :cond_5d

    .line 1323
    add-int/lit8 p2, p2, 0x1

    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectKeys(Ljava/lang/Object;Ljava/lang/StringBuilder;I)V

    goto :goto_5d

    .line 1320
    :cond_5c
    nop

    .line 1326
    :cond_5d
    :goto_5d
    return-void

    .line 1305
    :cond_5e
    :goto_5e
    return-void
.end method

.method private static collectUrls(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1330
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1331
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1332
    invoke-static {p1, v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1333
    invoke-static {p2, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectBinaryUrls(Ljava/lang/Object;Ljava/util/List;)V

    .line 1334
    return-object v0
.end method

.method private static collectUrls(Ljava/lang/Object;Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 1828
    if-eqz p0, :cond_6f

    const/16 v0, 0xc

    if-gt p2, v0, :cond_6f

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_f

    goto :goto_6f

    .line 1831
    :cond_f
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_30

    .line 1832
    check-cast p0, Lorg/json/JSONObject;

    .line 1833
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 1834
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 1835
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Ljava/lang/Object;Ljava/util/List;I)V

    goto :goto_19

    .line 1837
    :cond_2f
    goto :goto_6e

    :cond_30
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_49

    .line 1838
    check-cast p0, Lorg/json/JSONArray;

    .line 1839
    const/4 v0, 0x0

    :goto_37
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_6d

    .line 1840
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1839
    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 1842
    :cond_49
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_6d

    .line 1843
    check-cast p0, Ljava/lang/String;

    .line 1844
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isOpenableUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    .line 1845
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1847
    :cond_5e
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->nestedJsonValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1848
    if-eqz v0, :cond_69

    .line 1849
    add-int/lit8 p2, p2, 0x1

    invoke-static {v0, p1, p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1851
    :cond_69
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_6e

    .line 1842
    :cond_6d
    nop

    .line 1853
    :goto_6e
    return-void

    .line 1829
    :cond_6f
    :goto_6f
    return-void
.end method

.method private static collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1463
    if-nez p0, :cond_3

    .line 1464
    return-void

    .line 1466
    :cond_3
    const-string v0, "\\/"

    const-string v1, "/"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1467
    const-string v0, "aweme://"

    const-string v1, "tiktok://"

    const-string v2, "https://"

    const-string v3, "snssdk1233://"

    const-string v4, "sslocal://"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1470
    const/4 v1, 0x0

    :goto_1a
    const/4 v2, 0x5

    if-ge v1, v2, :cond_64

    aget-object v2, v0, v1

    .line 1471
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 1472
    :goto_23
    if-ltz v3, :cond_61

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x20

    if-ge v4, v5, :cond_61

    .line 1473
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    .line 1474
    :goto_32
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_45

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->isUrlCharacter(C)Z

    move-result v5

    if-eqz v5, :cond_45

    .line 1475
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    .line 1477
    :cond_45
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1478
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-le v5, v6, :cond_5c

    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5c

    .line 1479
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1481
    :cond_5c
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    .line 1482
    goto :goto_23

    .line 1470
    :cond_61
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 1484
    :cond_64
    return-void
.end method

.method private static collectUrlsFromText([BIILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1458
    new-instance v0, Ljava/lang/String;

    sub-int/2addr p2, p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, p2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {v0, p3}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V

    .line 1460
    return-void
.end method

.method private static createArchiveSchema(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2

    .line 576
    const-string v0, "CREATE TABLE IF NOT EXISTS message_snapshots (id INTEGER PRIMARY KEY,account_uid TEXT NOT NULL,conversation_id TEXT NOT NULL,message_key TEXT NOT NULL,server_message_id TEXT,client_message_id TEXT,sender_uid TEXT,message_type INTEGER NOT NULL,sent_at_ms INTEGER NOT NULL,captured_at_ms INTEGER NOT NULL,recalled_at_ms INTEGER,payload_json TEXT NOT NULL,preview TEXT NOT NULL,media_kind TEXT,remote_url TEXT,local_relative_path TEXT,mime_type TEXT,byte_count INTEGER,UNIQUE(account_uid, conversation_id, message_key))"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 597
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_server ON message_snapshots(account_uid, server_message_id, captured_at_ms DESC)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 600
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_recalled_at ON message_snapshots(recalled_at_ms) WHERE recalled_at_ms IS NOT NULL"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 603
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_staging ON message_snapshots(captured_at_ms) WHERE recalled_at_ms IS NULL"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 606
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_fotok_deleted_local_media ON message_snapshots(local_relative_path) WHERE local_relative_path IS NOT NULL"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 610
    return-void
.end method

.method private static currentAccountUid()Ljava/lang/String;
    .registers 7

    .line 1046
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1047
    sget-object v2, Ldev/fotok/bridge/FoTokDeletedMessages;->cachedAccountUid:Ljava/lang/String;

    .line 1048
    if-eqz v2, :cond_13

    sget-wide v3, Ldev/fotok/bridge/FoTokDeletedMessages;->cachedAccountAtMs:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x7d0

    cmp-long v3, v3, v5

    if-gez v3, :cond_13

    .line 1049
    return-object v2

    .line 1052
    :cond_13
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUidFromProvider()Ljava/lang/String;

    move-result-object v2

    .line 1053
    if-nez v2, :cond_1d

    .line 1054
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUidFromServiceManager()Ljava/lang/String;

    move-result-object v2

    .line 1056
    :cond_1d
    if-nez v2, :cond_21

    .line 1057
    const/4 v0, 0x0

    return-object v0

    .line 1059
    :cond_21
    sput-object v2, Ldev/fotok/bridge/FoTokDeletedMessages;->cachedAccountUid:Ljava/lang/String;

    .line 1060
    sput-wide v0, Ldev/fotok/bridge/FoTokDeletedMessages;->cachedAccountAtMs:J

    .line 1061
    return-object v2
.end method

.method private static currentAccountUidFromProvider()Ljava/lang/String;
    .registers 5

    .line 1066
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "X.0AUo"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1067
    const-string v2, "LIZIZ"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 1068
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->normalizeAccountUid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1b

    return-object v0

    .line 1069
    :catchall_1b
    move-exception v1

    .line 1070
    return-object v0
.end method

.method private static currentAccountUidFromServiceManager()Ljava/lang/String;
    .registers 9

    .line 1076
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.ss.android.ugc.aweme.framework.services.ServiceManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1078
    const-string v2, "get"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1079
    const-string v4, "com.ss.android.ugc.aweme.IAccountService"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 1081
    const-string v5, "getService"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/Class;

    aput-object v8, v7, v3

    invoke-virtual {v1, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v3

    .line 1082
    invoke-virtual {v1, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1083
    const-string v2, "LJIIJ"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1084
    const-string v2, "getCurUserId"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->normalizeAccountUid(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_1 .. :try_end_41} :catchall_42

    return-object v0

    .line 1085
    :catchall_42
    move-exception v1

    .line 1086
    return-object v0
.end method

.method private static declared-synchronized database()Landroid/database/sqlite/SQLiteDatabase;
    .registers 6

    const-class v0, Ldev/fotok/bridge/FoTokDeletedMessages;

    monitor-enter v0

    .line 539
    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->database:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v1, :cond_13

    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->database:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 540
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->database:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_78

    monitor-exit v0

    return-object v1

    .line 542
    :cond_13
    :try_start_13
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;
    :try_end_15
    .catchall {:try_start_13 .. :try_end_15} :catchall_78

    .line 543
    const/4 v2, 0x0

    if-nez v1, :cond_1a

    .line 544
    monitor-exit v0

    return-object v2

    .line 546
    :cond_1a
    :try_start_1a
    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v4, "fotok_deleted"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 547
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3a

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 548
    const-string v1, "FoTokDeletedMessages"

    const-string v3, "Unable to create deleted-message database directory"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_1a .. :try_end_38} :catchall_78

    .line 549
    monitor-exit v0

    return-object v2

    .line 551
    :cond_3a
    :try_start_3a
    new-instance v1, Ljava/io/File;

    const-string v4, "fotok_deleted_messages.db"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_41
    .catchall {:try_start_3a .. :try_end_41} :catchall_78

    .line 552
    nop

    .line 554
    nop

    .line 556
    :try_start_43
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x30000000

    invoke-static {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_4d
    .catchall {:try_start_43 .. :try_end_4d} :catchall_5d

    .line 557
    :try_start_4d
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->createArchiveSchema(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 558
    sput-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->database:Landroid/database/sqlite/SQLiteDatabase;

    .line 559
    const-string v3, "FoTokDeletedMessages"

    const-string v4, "Deleted-message database opened with WAL"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catchall {:try_start_4d .. :try_end_59} :catchall_5b

    .line 560
    monitor-exit v0

    return-object v1

    .line 561
    :catchall_5b
    move-exception v3

    goto :goto_5f

    :catchall_5d
    move-exception v3

    move-object v1, v2

    .line 562
    :goto_5f
    :try_start_5f
    const-string v4, "FoTokDeletedMessages"

    const-string v5, "Unable to open deleted-message database"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_78

    .line 563
    if-eqz v1, :cond_74

    .line 565
    :try_start_68
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    .line 568
    goto :goto_74

    .line 566
    :catchall_6c
    move-exception v1

    .line 567
    :try_start_6d
    const-string v3, "FoTokDeletedMessages"

    const-string v4, "Unable to close failed database connection"

    invoke-static {v3, v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 570
    :cond_74
    :goto_74
    sput-object v2, Ldev/fotok/bridge/FoTokDeletedMessages;->database:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_76
    .catchall {:try_start_6d .. :try_end_76} :catchall_78

    .line 571
    monitor-exit v0

    return-object v2

    .line 538
    :catchall_78
    move-exception v1

    :try_start_79
    monitor-exit v0
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_78

    throw v1
.end method

.method private static deleteRelativeMedia(Ljava/lang/String;)V
    .registers 1

    .line 951
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 952
    if-eqz p0, :cond_9

    .line 953
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 955
    :cond_9
    return-void
.end method

.method private static detectMediaKind(Lorg/json/JSONObject;Lorg/json/JSONObject;I)Ljava/lang/String;
    .registers 5

    .line 1242
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectKeys(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1243
    const-string v0, "sticker_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "sticker"

    if-nez v0, :cond_cd

    const-string v0, "sticker_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_cd

    .line 1244
    const-string v0, "sticker_type"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_cd

    const-string v0, "animated_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto/16 :goto_cd

    .line 1247
    :cond_2e
    const-string v0, "voice_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    const-string v0, "audio_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    .line 1248
    const-string v0, "audio_waveform"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ca

    const-string v0, "voice_duration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_50

    goto/16 :goto_ca

    .line 1251
    :cond_50
    const-string v0, "live_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "live_room"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    .line 1252
    const-string v0, "room_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "stream_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_71

    goto :goto_c7

    .line 1255
    :cond_71
    const-string v0, "video_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c4

    const-string v0, "play_addr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c4

    .line 1256
    const-string v0, "video_cover"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c4

    const-string v0, "aweme_id"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_92

    goto :goto_c4

    .line 1259
    :cond_92
    const-string v0, "image_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c1

    const-string v0, "image_list"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c1

    .line 1260
    const-string v0, "picture_url"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_ab

    goto :goto_c1

    .line 1263
    :cond_ab
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectKeys(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1264
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_bc

    .line 1265
    return-object v1

    .line 1267
    :cond_bc
    invoke-static {p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaKindForMessageType(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1261
    :cond_c1
    :goto_c1
    const-string p0, "image"

    return-object p0

    .line 1257
    :cond_c4
    :goto_c4
    const-string p0, "video"

    return-object p0

    .line 1253
    :cond_c7
    :goto_c7
    const-string p0, "live"

    return-object p0

    .line 1249
    :cond_ca
    :goto_ca
    const-string p0, "voice"

    return-object p0

    .line 1245
    :cond_cd
    :goto_cd
    return-object v1
.end method

.method private static diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;
    .registers 3

    .line 1236
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->cacheKey()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1237
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    if-gt v0, v1, :cond_11

    goto :goto_16

    :cond_11
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_16
    return-object p0
.end method

.method private static discardInvalidStickerMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 3

    .line 344
    iget-object p0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 345
    if-nez p0, :cond_9

    .line 346
    return-void

    .line 348
    :cond_9
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 349
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 350
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 351
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v1, :cond_20

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v0, :cond_23

    .line 352
    :cond_20
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 354
    :cond_23
    return-void
.end method

.method private static enrichRecalledSticker(Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Landroid/content/Context;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 4

    .line 330
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->from(Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object p0

    .line 331
    nop

    .line 332
    if-eqz p0, :cond_28

    iget-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_28

    .line 333
    invoke-virtual {p2, p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->withRemoteMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object p0

    .line 334
    if-eq p0, p2, :cond_27

    .line 335
    sget-object p1, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    sget-object p1, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->mediaMetadata(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 339
    :cond_27
    move-object p2, p0

    :cond_28
    invoke-static {p2, p3}, Ldev/fotok/bridge/FoTokDeletedMessages;->scheduleMediaCache(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Landroid/content/Context;)V

    .line 340
    return-object p2
.end method

.method private static exportAccount(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 13

    .line 831
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 832
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 833
    if-eqz v0, :cond_fb

    if-nez v1, :cond_c

    goto/16 :goto_fb

    .line 836
    :cond_c
    nop

    .line 837
    nop

    .line 838
    nop

    .line 840
    const/4 v9, 0x0

    :try_start_10
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "w"

    invoke-virtual {v0, p1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1a
    .catchall {:try_start_10 .. :try_end_1a} :catchall_d8

    .line 841
    if-eqz p1, :cond_d0

    .line 844
    :try_start_1c
    new-instance v10, Ljava/io/BufferedWriter;

    new-instance v0, Ljava/io/OutputStreamWriter;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v10, v0}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_cd

    .line 845
    :try_start_28
    const-string v0, "{\"schema\":\"fotok.deleted_messages.v1\",\"exported_at_ms\":"

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 846
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 847
    const-string v0, ",\"account_uid\":"

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 848
    invoke-static {p0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 849
    const-string v0, ",\"messages\":["

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 851
    const-string v2, "message_snapshots"

    sget-object v3, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->COLUMNS:[Ljava/lang/String;

    const-string v4, "account_uid=? AND recalled_at_ms IS NOT NULL"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v5

    const-string v8, "sent_at_ms ASC, id ASC"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 859
    const/4 p0, 0x1

    move v0, p0

    .line 860
    :goto_5d
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_bb

    .line 861
    invoke-static {v9}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->fromCursor(Landroid/database/Cursor;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object v1

    .line 862
    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 863
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 864
    const-string v4, "recalled_at_ms"

    iget-wide v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalledAtMs:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 865
    const-string v4, "media_kind"

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-static {v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->nullableJson(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 866
    const-string v4, "remote_url"

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    invoke-static {v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->nullableJson(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 867
    const-string v4, "cached"

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    const/4 v6, 0x0

    if-eqz v5, :cond_a1

    iget-object v1, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 868
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_a1

    move v1, p0

    goto :goto_a2

    :cond_a1
    move v1, v6

    .line 867
    :goto_a2
    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 869
    const-string v1, "archive"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 870
    if-nez v0, :cond_b1

    .line 871
    const/16 v0, 0x2c

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(I)V

    .line 873
    :cond_b1
    nop

    .line 874
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 875
    move v0, v6

    goto :goto_5d

    .line 876
    :cond_bb
    const-string p0, "]}"

    invoke-virtual {v10, p0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 877
    invoke-virtual {v10}, Ljava/io/BufferedWriter;->flush()V

    .line 878
    const-string p0, "JSON \u044d\u043a\u0441\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u043d"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->postToast(Ljava/lang/String;)V
    :try_end_c8
    .catchall {:try_start_28 .. :try_end_c8} :catchall_cb

    .line 882
    if-eqz v9, :cond_e5

    .line 883
    goto :goto_e2

    .line 879
    :catchall_cb
    move-exception v0

    goto :goto_db

    :catchall_cd
    move-exception v0

    move-object v10, v9

    goto :goto_db

    .line 842
    :cond_d0
    :try_start_d0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unable to open export destination"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d8
    .catchall {:try_start_d0 .. :try_end_d8} :catchall_cd

    .line 879
    :catchall_d8
    move-exception v0

    move-object p1, v9

    move-object v10, p1

    .line 880
    :goto_db
    :try_start_db
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u044d\u043a\u0441\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c JSON"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->postToast(Ljava/lang/String;)V
    :try_end_e0
    .catchall {:try_start_db .. :try_end_e0} :catchall_ed

    .line 882
    if-eqz v9, :cond_e5

    .line 883
    :goto_e2
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 885
    :cond_e5
    invoke-static {v10}, Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V

    .line 886
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V

    .line 887
    nop

    .line 888
    return-void

    .line 882
    :catchall_ed
    move-exception v0

    move-object p0, v0

    if-eqz v9, :cond_f4

    .line 883
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    .line 885
    :cond_f4
    invoke-static {v10}, Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V

    .line 886
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V

    .line 887
    throw p0

    .line 834
    :cond_fb
    :goto_fb
    return-void
.end method

.method public static exportTo(Landroid/content/Context;Landroid/net/Uri;)V
    .registers 3

    .line 518
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->init(Landroid/content/Context;)V

    .line 519
    if-nez p1, :cond_6

    .line 520
    return-void

    .line 522
    :cond_6
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUid()Ljava/lang/String;

    move-result-object p0

    .line 523
    if-nez p0, :cond_12

    .line 524
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u044c \u0442\u0435\u043a\u0443\u0449\u0438\u0439 \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->postToast(Ljava/lang/String;)V

    .line 525
    return-void

    .line 527
    :cond_12
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->export(Ljava/lang/String;Landroid/net/Uri;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 528
    return-void
.end method

.method private static findItemId(Ljava/lang/Object;I)Ljava/lang/String;
    .registers 7

    .line 1624
    const-string v0, ""

    if-eqz p0, :cond_97

    const/16 v1, 0xc

    if-le p1, v1, :cond_a

    goto/16 :goto_97

    .line 1627
    :cond_a
    instance-of v1, p0, Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-eqz v1, :cond_56

    .line 1628
    check-cast p0, Lorg/json/JSONObject;

    .line 1629
    const-string v1, "video_id"

    const-string v3, "item_id"

    const-string v4, "aweme_id"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 1630
    nop

    :goto_1c
    const/4 v3, 0x3

    if-ge v2, v3, :cond_33

    aget-object v3, v1, v2

    .line 1631
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->normalizeItemId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1632
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_30

    .line 1633
    return-object v3

    .line 1630
    :cond_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 1636
    :cond_33
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 1637
    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 1638
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->findItemId(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 1639
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_54

    .line 1640
    return-object v2

    .line 1642
    :cond_54
    goto :goto_37

    .line 1643
    :cond_55
    goto :goto_96

    :cond_56
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_77

    .line 1644
    check-cast p0, Lorg/json/JSONArray;

    .line 1645
    nop

    :goto_5d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_95

    .line 1646
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, p1, 0x1

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->findItemId(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 1647
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_74

    .line 1648
    return-object v1

    .line 1645
    :cond_74
    add-int/lit8 v2, v2, 0x1

    goto :goto_5d

    .line 1651
    :cond_77
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_95

    .line 1652
    check-cast p0, Ljava/lang/String;

    .line 1653
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->nestedJsonValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1654
    if-eqz v0, :cond_90

    .line 1655
    add-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findItemId(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object p1

    .line 1656
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_90

    .line 1657
    return-object p1

    .line 1660
    :cond_90
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->itemIdFromText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1651
    :cond_95
    nop

    .line 1662
    :goto_96
    return-object v0

    .line 1625
    :cond_97
    :goto_97
    return-object v0
.end method

.method private static findProtoString(Ljava/lang/Object;[I)Ljava/lang/String;
    .registers 4

    .line 1565
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->binaryValue(Ljava/lang/Object;)[B

    move-result-object p0

    .line 1566
    if-eqz p0, :cond_13

    if-eqz p1, :cond_13

    array-length v0, p1

    if-nez v0, :cond_c

    goto :goto_13

    .line 1569
    :cond_c
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findProtoString([BII[II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1567
    :cond_13
    :goto_13
    const-string p0, ""

    return-object p0
.end method

.method private static findProtoString([BII[II)Ljava/lang/String;
    .registers 15

    .line 1578
    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    .line 1579
    :goto_6
    aget p1, v1, v2

    const-string v3, ""

    if-ge p1, p2, :cond_83

    .line 1580
    invoke-static {p0, p2, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->readVarint([BI[I)J

    move-result-wide v4

    .line 1581
    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-gtz p1, :cond_17

    .line 1582
    return-object v3

    .line 1584
    :cond_17
    const/4 p1, 0x3

    ushr-long v8, v4, p1

    long-to-int p1, v8

    .line 1585
    const-wide/16 v8, 0x7

    and-long/2addr v4, v8

    long-to-int v4, v4

    .line 1586
    if-nez v4, :cond_2a

    .line 1587
    invoke-static {p0, p2, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->readVarint([BI[I)J

    move-result-wide v4

    cmp-long p1, v4, v6

    if-gez p1, :cond_77

    .line 1588
    return-object v3

    .line 1590
    :cond_2a
    if-ne v4, v0, :cond_33

    .line 1591
    aget p1, v1, v2

    add-int/lit8 p1, p1, 0x8

    aput p1, v1, v2

    goto :goto_77

    .line 1592
    :cond_33
    const/4 v5, 0x2

    if-ne v4, v5, :cond_6e

    .line 1593
    invoke-static {p0, p2, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->readVarint([BI[I)J

    move-result-wide v4

    .line 1594
    cmp-long v6, v4, v6

    if-ltz v6, :cond_6d

    aget v6, v1, v2

    sub-int v6, p2, v6

    int-to-long v6, v6

    cmp-long v6, v4, v6

    if-lez v6, :cond_48

    goto :goto_6d

    .line 1597
    :cond_48
    aget v6, v1, v2

    .line 1598
    long-to-int v4, v4

    add-int/2addr v4, v6

    .line 1599
    aget v5, p3, p4

    if-ne p1, v5, :cond_6a

    .line 1600
    array-length p1, p3

    sub-int/2addr p1, v0

    if-ne p4, p1, :cond_5d

    .line 1601
    new-instance p1, Ljava/lang/String;

    sub-int/2addr v4, v6

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v6, v4, p2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p1

    .line 1604
    :cond_5d
    add-int/lit8 p1, p4, 0x1

    invoke-static {p0, v6, v4, p3, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findProtoString([BII[II)Ljava/lang/String;

    move-result-object p1

    .line 1606
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6a

    .line 1607
    return-object p1

    .line 1610
    :cond_6a
    aput v4, v1, v2

    .line 1611
    goto :goto_77

    .line 1595
    :cond_6d
    :goto_6d
    return-object v3

    .line 1611
    :cond_6e
    const/4 p1, 0x5

    if-ne v4, p1, :cond_82

    .line 1612
    aget p1, v1, v2

    add-int/lit8 p1, p1, 0x4

    aput p1, v1, v2

    .line 1616
    :cond_77
    :goto_77
    aget p1, v1, v2

    if-ltz p1, :cond_81

    aget p1, v1, v2

    if-le p1, p2, :cond_80

    goto :goto_81

    .line 1619
    :cond_80
    goto :goto_6

    .line 1617
    :cond_81
    :goto_81
    return-object v3

    .line 1614
    :cond_82
    return-object v3

    .line 1620
    :cond_83
    return-object v3
.end method

.method private static findSnapshot(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 5

    .line 731
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 732
    if-nez v0, :cond_8

    .line 733
    const/4 p0, 0x0

    return-object p0

    .line 735
    :cond_8
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->conversationId:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->messageKey:Ljava/lang/String;

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "account_uid=? AND conversation_id=? AND message_key=?"

    invoke-static {v0, v2, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->querySnapshot(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object v1

    .line 739
    if-nez v1, :cond_32

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->serverMessageId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_23

    goto :goto_32

    .line 742
    :cond_23
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    iget-object p0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->serverMessageId:Ljava/lang/String;

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v1, "account_uid=? AND server_message_id=?"

    invoke-static {v0, v1, p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->querySnapshot(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object p0

    return-object p0

    .line 740
    :cond_32
    :goto_32
    return-object v1
.end method

.method private static findText(Ljava/lang/Object;I)Ljava/lang/String;
    .registers 9

    .line 1896
    const-string v0, ""

    if-eqz p0, :cond_8a

    const/16 v1, 0x8

    if-le p1, v1, :cond_a

    goto/16 :goto_8a

    .line 1899
    :cond_a
    instance-of v1, p0, Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-eqz v1, :cond_67

    .line 1900
    check-cast p0, Lorg/json/JSONObject;

    .line 1901
    const-string v1, "display_text"

    const-string v3, "desc"

    const-string v4, "text"

    const-string v5, "content"

    const-string v6, "title"

    filled-new-array {v4, v5, v6, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 1902
    nop

    :goto_20
    const/4 v3, 0x5

    if-ge v2, v3, :cond_45

    aget-object v3, v1, v2

    .line 1903
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1904
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_42

    .line 1905
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1906
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_42

    const-string v4, "https://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_42

    .line 1907
    return-object v3

    .line 1902
    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 1911
    :cond_45
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 1912
    :goto_49
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_88

    .line 1913
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->findText(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 1914
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_66

    .line 1915
    return-object v2

    .line 1917
    :cond_66
    goto :goto_49

    .line 1918
    :cond_67
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_88

    .line 1919
    check-cast p0, Lorg/json/JSONArray;

    .line 1920
    nop

    :goto_6e
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_89

    .line 1921
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, p1, 0x1

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->findText(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 1922
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_85

    .line 1923
    return-object v1

    .line 1920
    :cond_85
    add-int/lit8 v2, v2, 0x1

    goto :goto_6e

    .line 1918
    :cond_88
    nop

    .line 1927
    :cond_89
    return-object v0

    .line 1897
    :cond_8a
    :goto_8a
    return-object v0
.end method

.method private static findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 1754
    const-string v0, ""

    if-eqz p0, :cond_83

    const/16 v1, 0xc

    if-le p2, v1, :cond_a

    goto/16 :goto_83

    .line 1757
    :cond_a
    instance-of v1, p0, Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-eqz v1, :cond_4d

    .line 1758
    check-cast p0, Lorg/json/JSONObject;

    .line 1759
    array-length v1, p1

    :goto_12
    if-ge v2, v1, :cond_2a

    aget-object v3, p1, v2

    .line 1760
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, p2, 0x1

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->firstOpenableUri(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    .line 1761
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_27

    .line 1762
    return-object v3

    .line 1759
    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 1765
    :cond_2a
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 1766
    :goto_2e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1767
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 1768
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_4b

    .line 1769
    return-object v2

    .line 1771
    :cond_4b
    goto :goto_2e

    .line 1772
    :cond_4c
    goto :goto_82

    :cond_4d
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_6e

    .line 1773
    check-cast p0, Lorg/json/JSONArray;

    .line 1774
    nop

    :goto_54
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_81

    .line 1775
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, p2, 0x1

    invoke-static {v1, p1, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1776
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6b

    .line 1777
    return-object v1

    .line 1774
    :cond_6b
    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    .line 1780
    :cond_6e
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_81

    .line 1781
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->nestedJsonValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1782
    if-eqz p0, :cond_82

    .line 1783
    add-int/lit8 p2, p2, 0x1

    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1780
    :cond_81
    nop

    .line 1786
    :cond_82
    :goto_82
    return-object v0

    .line 1755
    :cond_83
    :goto_83
    return-object v0
.end method

.method private static firstOpenableUri(Ljava/lang/Object;I)Ljava/lang/String;
    .registers 6

    .line 1790
    const-string v0, ""

    if-eqz p0, :cond_87

    const/16 v1, 0xc

    if-le p1, v1, :cond_a

    goto/16 :goto_87

    .line 1793
    :cond_a
    instance-of v1, p0, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_3c

    .line 1794
    check-cast p0, Ljava/lang/String;

    .line 1795
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isOpenableUri(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1796
    return-object p0

    .line 1798
    :cond_18
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->nestedJsonValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1799
    if-eqz v1, :cond_25

    .line 1800
    add-int/lit8 p1, p1, 0x1

    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->firstOpenableUri(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1802
    :cond_25
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1803
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V

    .line 1804
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_34

    goto :goto_3b

    :cond_34
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    :goto_3b
    return-object v0

    .line 1806
    :cond_3c
    instance-of v1, p0, Lorg/json/JSONObject;

    if-eqz v1, :cond_64

    .line 1807
    check-cast p0, Lorg/json/JSONObject;

    .line 1808
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 1809
    :goto_46
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_85

    .line 1810
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->firstOpenableUri(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 1811
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_63

    .line 1812
    return-object v2

    .line 1814
    :cond_63
    goto :goto_46

    .line 1815
    :cond_64
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_85

    .line 1816
    check-cast p0, Lorg/json/JSONArray;

    .line 1817
    nop

    :goto_6b
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_86

    .line 1818
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, p1, 0x1

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->firstOpenableUri(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 1819
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_82

    .line 1820
    return-object v1

    .line 1817
    :cond_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_6b

    .line 1815
    :cond_85
    nop

    .line 1824
    :cond_86
    return-object v0

    .line 1791
    :cond_87
    :goto_87
    return-object v0
.end method

.method private static hasCachedMedia(Landroid/database/sqlite/SQLiteDatabase;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Z
    .registers 14

    .line 658
    nop

    .line 660
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_3
    const-string v4, "message_snapshots"

    const-string v0, "local_relative_path"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "account_uid=? AND conversation_id=? AND message_key=?"

    iget-object v0, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v3, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object p1, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    filled-new-array {v0, v3, p1}, [Ljava/lang/String;

    move-result-object v7

    const-string v11, "1"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, p0

    invoke-virtual/range {v3 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 669
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_3f

    invoke-interface {v2, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result p0

    if-eqz p0, :cond_2e

    goto :goto_3f

    .line 672
    :cond_2e
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_46

    if-eqz p0, :cond_39

    const/4 v1, 0x1

    .line 676
    :cond_39
    if-eqz v2, :cond_3e

    .line 677
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 672
    :cond_3e
    return v1

    .line 670
    :cond_3f
    :goto_3f
    nop

    .line 676
    if-eqz v2, :cond_45

    .line 677
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 670
    :cond_45
    return v1

    .line 673
    :catchall_46
    move-exception v0

    .line 674
    nop

    .line 676
    if-eqz v2, :cond_4d

    .line 677
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 674
    :cond_4d
    return v1
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    .line 127
    if-nez p0, :cond_3

    .line 128
    return-void

    .line 130
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 131
    if-eqz v0, :cond_a

    move-object p0, v0

    :cond_a
    sput-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 132
    sget-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isMainProcess(Landroid/content/Context;)Z

    move-result p0

    sput-boolean p0, Ldev/fotok/bridge/FoTokDeletedMessages;->mainProcess:Z

    .line 133
    sget-boolean p0, Ldev/fotok/bridge/FoTokDeletedMessages;->mainProcess:Z

    if-eqz p0, :cond_2b

    sget-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isEnabled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_21

    goto :goto_2b

    .line 136
    :cond_21
    sget-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->prune()Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 137
    return-void

    .line 134
    :cond_2b
    :goto_2b
    return-void
.end method

.method private static intValue(Ljava/lang/Object;)I
    .registers 2

    .line 1221
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 1201
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1202
    return-object v0

    .line 1205
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1206
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_16

    return-object p0

    .line 1207
    :catchall_16
    move-exception p0

    .line 1208
    return-object v0
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 478
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fotok.deleted.enabled"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static isMainProcess(Landroid/content/Context;)Z
    .registers 6

    .line 1099
    if-nez p0, :cond_4

    .line 1100
    const/4 p0, 0x0

    return p0

    .line 1102
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1103
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_17

    .line 1104
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1106
    :cond_17
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1107
    instance-of v1, p0, Landroid/app/ActivityManager;

    const/4 v2, 0x1

    if-nez v1, :cond_23

    .line 1108
    return v2

    .line 1110
    :cond_23
    check-cast p0, Landroid/app/ActivityManager;

    .line 1111
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    .line 1112
    if-nez p0, :cond_2c

    .line 1113
    return v2

    .line 1115
    :cond_2c
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 1116
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_34
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 1117
    iget v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v4, v1, :cond_4b

    .line 1118
    iget-object p0, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1120
    :cond_4b
    goto :goto_34

    .line 1121
    :cond_4c
    return v2
.end method

.method private static isOpenableUri(Ljava/lang/String;)Z
    .registers 2

    .line 1492
    if-eqz p0, :cond_2c

    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1493
    const-string v0, "snssdk1233://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1494
    const-string v0, "sslocal://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1495
    const-string v0, "aweme://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 1496
    const-string v0, "tiktok://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2c

    :cond_2a
    const/4 p0, 0x1

    goto :goto_2d

    :cond_2c
    const/4 p0, 0x0

    .line 1492
    :goto_2d
    return p0
.end method

.method private static isUrlCharacter(C)Z
    .registers 2

    .line 1487
    invoke-static {p0}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v0

    if-nez v0, :cond_11

    .line 1488
    const-string v0, "-._~:/?#[]@!$&()*+,;=%"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p0, 0x1

    .line 1487
    :goto_12
    return p0
.end method

.method private static isVideoNavigationUri(Ljava/lang/String;)Z
    .registers 4

    .line 1689
    const/4 v0, 0x0

    if-eqz p0, :cond_47

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_47

    .line 1692
    :cond_a
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1693
    const-string v1, "aweme://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_46

    .line 1694
    const-string v1, "snssdk1233://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_46

    .line 1695
    const-string v1, "sslocal://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_46

    .line 1698
    :cond_2a
    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_44

    .line 1699
    const-string v1, "tiktok.com/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_42

    .line 1700
    const-string v1, "douyin.com/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_44

    :cond_42
    move v0, v2

    goto :goto_45

    :cond_44
    nop

    .line 1698
    :goto_45
    return v0

    .line 1696
    :cond_46
    :goto_46
    return v2

    .line 1690
    :cond_47
    :goto_47
    return v0
.end method

.method private static itemIdFromText(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 1666
    const-string v0, ""

    if-nez p0, :cond_5

    .line 1667
    return-object v0

    .line 1669
    :cond_5
    const-string v1, "item_id="

    const-string v2, "video_id="

    const-string v3, "/video/"

    const-string v4, "aweme_id="

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 1670
    const/4 v2, 0x0

    :goto_12
    const/4 v3, 0x4

    if-ge v2, v3, :cond_4d

    aget-object v3, v1, v2

    .line 1671
    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 1672
    :goto_1b
    if-ltz v4, :cond_4a

    .line 1673
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    .line 1674
    move v5, v4

    .line 1675
    :goto_23
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_36

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_36

    .line 1676
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    .line 1678
    :cond_36
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->normalizeItemId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1679
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_45

    .line 1680
    return-object v4

    .line 1682
    :cond_45
    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 1683
    goto :goto_1b

    .line 1670
    :cond_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 1685
    :cond_4d
    return-object v0
.end method

.method private static limitPreview(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1181
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1182
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xf0

    if-gt v0, v1, :cond_1b

    goto :goto_35

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0xed

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_35
    return-object p0
.end method

.method private static listFiles(Ljava/io/File;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 1020
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1021
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1022
    if-nez p0, :cond_c

    .line 1023
    return-object v0

    .line 1025
    :cond_c
    array-length v1, p0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_26

    aget-object v3, p0, v2

    .line 1026
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_20

    .line 1027
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->listFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_23

    .line 1029
    :cond_20
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1025
    :goto_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 1032
    :cond_26
    return-object v0
.end method

.method private static longValue(Ljava/lang/Object;)J
    .registers 3

    .line 1217
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_d

    :cond_b
    const-wide/16 v0, 0x0

    :goto_d
    return-wide v0
.end method

.method public static markRecalled(Ljava/lang/Object;)V
    .registers 2

    .line 209
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 210
    if-eqz v0, :cond_24

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_24

    sget-boolean v0, Ldev/fotok/bridge/FoTokDeletedMessages;->mainProcess:Z

    if-nez v0, :cond_f

    goto :goto_24

    .line 213
    :cond_f
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->currentAccountUid()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->from(Ljava/lang/Object;Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object p0

    .line 214
    if-nez p0, :cond_1a

    .line 215
    return-void

    .line 217
    :cond_1a
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->recall(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 218
    return-void

    .line 211
    :cond_24
    :goto_24
    return-void
.end method

.method private static mediaKindForMessageType(I)Ljava/lang/String;
    .registers 1

    .line 1271
    sparse-switch p0, :sswitch_data_12

    .line 1293
    const-string p0, ""

    return-object p0

    .line 1276
    :sswitch_6
    const-string p0, "sticker"

    return-object p0

    .line 1291
    :sswitch_9
    const-string p0, "video"

    return-object p0

    .line 1281
    :sswitch_c
    const-string p0, "voice"

    return-object p0

    .line 1286
    :sswitch_f
    const-string p0, "image"

    return-object p0

    :sswitch_data_12
    .sparse-switch
        0x2 -> :sswitch_f
        0x3 -> :sswitch_c
        0x4 -> :sswitch_9
        0x5 -> :sswitch_6
        0xf -> :sswitch_6
        0x709 -> :sswitch_f
        0x70a -> :sswitch_f
        0x70b -> :sswitch_9
        0x70d -> :sswitch_6
        0x711 -> :sswitch_9
        0x715 -> :sswitch_c
        0x2712 -> :sswitch_6
        0x2713 -> :sswitch_f
        0x2714 -> :sswitch_9
        0x2716 -> :sswitch_c
        0x271b -> :sswitch_c
    .end sparse-switch
.end method

.method private static mediaRoot()Ljava/io/File;
    .registers 4

    .line 921
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 922
    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 923
    return-object v1

    .line 925
    :cond_6
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "fotok_deleted"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 926
    new-instance v0, Ljava/io/File;

    const-string v3, "media"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 927
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_25

    .line 928
    return-object v1

    .line 930
    :cond_25
    return-object v0
.end method

.method private static messageKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1229
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_22

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 1230
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "s:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1232
    :cond_22
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_3c

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "c:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3e

    :cond_3c
    const-string p0, ""

    :goto_3e
    return-object p0
.end method

.method private static nestedJsonValue(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 1856
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1857
    return-object v0

    .line 1859
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1860
    const-string v1, "{"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v1, "}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 1861
    :cond_18
    const-string v1, "["

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-string v1, "]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_29

    goto :goto_3e

    .line 1865
    :cond_29
    :try_start_29
    new-instance v1, Lorg/json/JSONTokener;

    invoke-direct {v1, p0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p0

    .line 1866
    instance-of v1, p0, Lorg/json/JSONObject;

    if-nez v1, :cond_3a

    instance-of v1, p0, Lorg/json/JSONArray;
    :try_end_38
    .catch Lorg/json/JSONException; {:try_start_29 .. :try_end_38} :catch_3c

    if-eqz v1, :cond_3b

    :cond_3a
    move-object v0, p0

    :cond_3b
    return-object v0

    .line 1867
    :catch_3c
    move-exception p0

    .line 1868
    return-object v0

    .line 1862
    :cond_3e
    :goto_3e
    return-object v0
.end method

.method private static normalizeAccountUid(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 1091
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1092
    return-object v0

    .line 1094
    :cond_4
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1095
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_18

    const-string v1, "0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_18

    :cond_17
    move-object v0, p0

    :cond_18
    :goto_18
    return-object v0
.end method

.method private static normalizeItemId(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 1704
    const-string v0, ""

    if-eqz p0, :cond_39

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p0, v1, :cond_9

    goto :goto_39

    .line 1707
    :cond_9
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1708
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-lt v1, v2, :cond_38

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_22

    goto :goto_38

    .line 1711
    :cond_22
    const/4 v1, 0x0

    :goto_23
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_37

    .line 1712
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_34

    .line 1713
    return-object v0

    .line 1711
    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    .line 1716
    :cond_37
    return-object p0

    .line 1709
    :cond_38
    :goto_38
    return-object v0

    .line 1705
    :cond_39
    :goto_39
    return-object v0
.end method

.method private static notifyStickerBinding(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 2

    .line 463
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->STICKER_BINDINGS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;

    .line 464
    if-nez p0, :cond_f

    .line 465
    return-void

    .line 467
    :cond_f
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;->textView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 468
    if-eqz v0, :cond_1c

    .line 469
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 471
    :cond_1c
    return-void
.end method

.method private static nullableJson(Ljava/lang/String;)Ljava/lang/Object;
    .registers 1

    .line 891
    if-nez p0, :cond_4

    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_4
    return-object p0
.end method

.method public static observe(Ljava/lang/Object;)V
    .registers 3

    .line 179
    :try_start_0
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->observeInternal(Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 182
    goto :goto_c

    .line 180
    :catchall_4
    move-exception p0

    .line 181
    const-string v0, "FoTokDeletedMessages"

    const-string v1, "Unable to observe direct message"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    :goto_c
    return-void
.end method

.method private static observeInternal(Ljava/lang/Object;)V
    .registers 5

    .line 186
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 187
    if-eqz p0, :cond_54

    if-eqz v0, :cond_54

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_54

    sget-boolean v0, Ldev/fotok/bridge/FoTokDeletedMessages;->mainProcess:Z

    if-nez v0, :cond_11

    goto :goto_54

    .line 191
    :cond_11
    const-string v0, "getConversationType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->intValue(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1f

    .line 192
    return-void

    .line 194
    :cond_1f
    const-string v0, "isRecalled"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->booleanValue(Ljava/lang/Object;)Z

    move-result v0

    .line 195
    const-string v1, "isDeleted"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->booleanValue(Ljava/lang/Object;)Z

    move-result v1

    .line 196
    const-string v2, "getMsgType"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->intValue(Ljava/lang/Object;)I

    move-result v2

    .line 197
    const v3, 0xc365

    if-nez v0, :cond_4b

    if-nez v1, :cond_4b

    if-ne v2, v3, :cond_47

    goto :goto_4b

    .line 204
    :cond_47
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->capture(Ljava/lang/Object;)V

    .line 205
    return-void

    .line 198
    :cond_4b
    :goto_4b
    if-eq v2, v3, :cond_50

    .line 199
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->capture(Ljava/lang/Object;)V

    .line 201
    :cond_50
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->markRecalled(Ljava/lang/Object;)V

    .line 202
    return-void

    .line 189
    :cond_54
    :goto_54
    return-void
.end method

.method private static openSnapshot(Landroid/content/Context;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 5

    .line 1125
    iget-object v0, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1126
    if-eqz v0, :cond_16

    const-string v1, "sticker"

    iget-object v2, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1127
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->showImage(Landroid/content/Context;Ljava/io/File;)V

    .line 1128
    return-void

    .line 1130
    :cond_16
    if-eqz v0, :cond_26

    const-string v1, "voice"

    iget-object v2, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 1131
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->playVoice(Landroid/content/Context;Ljava/io/File;)V

    .line 1132
    return-void

    .line 1134
    :cond_26
    iget-object v0, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    if-eqz v0, :cond_50

    iget-object v0, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_33

    goto :goto_50

    .line 1138
    :cond_33
    :try_start_33
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object p1, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1139
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1140
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_48
    .catchall {:try_start_33 .. :try_end_48} :catchall_49

    .line 1143
    goto :goto_4f

    .line 1141
    :catchall_49
    move-exception p1

    .line 1142
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1144
    :goto_4f
    return-void

    .line 1135
    :cond_50
    :goto_50
    return-void
.end method

.method private static parseObject(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    .line 1931
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_26

    .line 1935
    :cond_9
    :try_start_9
    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, p0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p0

    .line 1936
    instance-of v0, p0, Lorg/json/JSONObject;

    if-eqz v0, :cond_19

    check-cast p0, Lorg/json/JSONObject;

    goto :goto_1e

    :cond_19
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    :try_end_1e
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_1e} :catch_1f

    :goto_1e
    return-object p0

    .line 1937
    :catch_1f
    move-exception p0

    .line 1938
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 1932
    :cond_26
    :goto_26
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static persist(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 8

    .line 613
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 614
    if-nez v0, :cond_7

    .line 615
    return-void

    .line 617
    :cond_7
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->toValues()Landroid/content/ContentValues;

    move-result-object v1

    .line 618
    const/4 v2, 0x0

    const/4 v3, 0x4

    const-string v4, "message_snapshots"

    invoke-virtual {v0, v4, v2, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 620
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->toValues()Landroid/content/ContentValues;

    move-result-object v1

    .line 621
    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    iget-object v6, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    .line 630
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v2, v3, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    .line 621
    const-string v3, "account_uid=? AND conversation_id=? AND message_key=? AND recalled_at_ms IS NULL AND length(payload_json) < ?"

    invoke-virtual {v0, v4, v1, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 632
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 633
    if-eqz v1, :cond_42

    invoke-virtual {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->shouldCacheMedia(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 634
    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->hasCachedMedia(Landroid/database/sqlite/SQLiteDatabase;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 635
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->scheduleMediaCache(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Landroid/content/Context;)V

    .line 637
    :cond_42
    return-void
.end method

.method private static persistMediaMetadata(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    .registers 6

    .line 708
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 709
    if-nez v0, :cond_7

    .line 710
    return-void

    .line 712
    :cond_7
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 713
    const-string v2, "payload_json"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    const-string v2, "media_kind"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 715
    const-string v2, "remote_url"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 716
    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "message_snapshots"

    const-string v4, "account_uid=? AND conversation_id=? AND message_key=?"

    invoke-virtual {v0, v3, v1, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 721
    if-nez v2, :cond_4a

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4a

    .line 722
    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object p0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    filled-new-array {v2, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v2, "account_uid=? AND server_message_id=?"

    invoke-virtual {v0, v3, v1, v2, p0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 728
    :cond_4a
    return-void
.end method

.method private static persistRecall(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)V
    .registers 6

    .line 683
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 684
    if-nez v0, :cond_7

    .line 685
    return-void

    .line 687
    :cond_7
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 688
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "recalled_at_ms"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 689
    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->conversationId:Ljava/lang/String;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->messageKey:Ljava/lang/String;

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "message_snapshots"

    const-string v4, "account_uid=? AND conversation_id=? AND message_key=?"

    invoke-virtual {v0, v3, v1, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 698
    if-nez v2, :cond_42

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->serverMessageId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_42

    .line 699
    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    iget-object p0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->serverMessageId:Ljava/lang/String;

    filled-new-array {v2, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v2, "account_uid=? AND server_message_id=?"

    invoke-virtual {v0, v3, v1, v2, p0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 705
    :cond_42
    return-void
.end method

.method private static declared-synchronized playVoice(Landroid/content/Context;Ljava/io/File;)V
    .registers 5

    const-class v0, Ldev/fotok/bridge/FoTokDeletedMessages;

    monitor-enter v0

    .line 1164
    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_c

    .line 1165
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    .line 1167
    :cond_c
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    .line 1168
    sput-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1169
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 1170
    new-instance p1, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;

    const/4 v2, 0x0

    invoke-direct {p1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;-><init>(Ldev/fotok/bridge/FoTokDeletedMessages$1;)V

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 1171
    new-instance p1, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;

    invoke-direct {p1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;-><init>(Ldev/fotok/bridge/FoTokDeletedMessages$1;)V

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 1172
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 1173
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    .line 1174
    const-string p1, "\u0412\u043e\u0441\u043f\u0440\u043e\u0438\u0437\u0432\u0435\u0434\u0435\u043d\u0438\u0435 \u0433\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0433\u043e \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_37

    .line 1177
    goto :goto_3d

    .line 1175
    :catchall_37
    move-exception p1

    .line 1176
    :try_start_38
    const-string p1, "\u0413\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3d
    .catchall {:try_start_38 .. :try_end_3d} :catchall_3f

    .line 1178
    :goto_3d
    monitor-exit v0

    return-void

    .line 1163
    :catchall_3f
    move-exception p0

    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw p0
.end method

.method private static postToast(Ljava/lang/String;)V
    .registers 3

    .line 1186
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Ldev/fotok/bridge/FoTokDeletedMessages$ToastTask;

    invoke-direct {v1, p0}, Ldev/fotok/bridge/FoTokDeletedMessages$ToastTask;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1187
    return-void
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 531
    if-eqz p0, :cond_3

    goto :goto_5

    :cond_3
    sget-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 532
    :goto_5
    if-eqz p0, :cond_f

    .line 535
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    .line 533
    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "FoTok deleted-message context is unavailable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static preferredRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1722
    const-string v0, "live"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "play_url"

    const/4 v2, 0x4

    const-string v3, "share_url"

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v0, :cond_25

    .line 1723
    const/4 p2, 0x5

    new-array p2, p2, [Ljava/lang/String;

    aput-object v3, p2, v7

    const-string v0, "live_url"

    aput-object v0, p2, v6

    const-string v0, "room_url"

    aput-object v0, p2, v5

    const-string v0, "stream_url"

    aput-object v0, p2, v4

    aput-object v1, p2, v2

    goto :goto_83

    .line 1726
    :cond_25
    const-string v0, "video"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1727
    new-array p2, v2, [Ljava/lang/String;

    aput-object v3, p2, v7

    const-string v0, "video_url"

    aput-object v0, p2, v6

    const-string v0, "play_addr"

    aput-object v0, p2, v5

    const-string v0, "download_addr"

    aput-object v0, p2, v4

    goto :goto_83

    .line 1730
    :cond_3e
    const-string v0, "voice"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 1731
    new-array p2, v4, [Ljava/lang/String;

    const-string v0, "voice_url"

    aput-object v0, p2, v7

    const-string v0, "audio_url"

    aput-object v0, p2, v6

    aput-object v1, p2, v5

    goto :goto_83

    .line 1732
    :cond_53
    const-string v0, "sticker"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 1733
    new-array p2, v4, [Ljava/lang/String;

    const-string v0, "sticker_url"

    aput-object v0, p2, v7

    const-string v0, "static_url"

    aput-object v0, p2, v6

    const-string v0, "animated_url"

    aput-object v0, p2, v5

    goto :goto_83

    .line 1734
    :cond_6a
    const-string v0, "image"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_81

    .line 1735
    new-array p2, v4, [Ljava/lang/String;

    const-string v0, "image_url"

    aput-object v0, p2, v7

    const-string v0, "picture_url"

    aput-object v0, p2, v6

    const-string v0, "origin_url"

    aput-object v0, p2, v5

    goto :goto_83

    .line 1737
    :cond_81
    new-array p2, v7, [Ljava/lang/String;

    .line 1740
    :goto_83
    array-length v0, p2

    const/4 v1, 0x0

    if-nez v0, :cond_96

    .line 1741
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_8e

    goto :goto_95

    :cond_8e
    invoke-interface {p3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    :goto_95
    return-object v1

    .line 1743
    :cond_96
    invoke-static {p0, p2, v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 1744
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a4

    .line 1745
    invoke-static {p1, p2, v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 1747
    :cond_a4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_ab

    .line 1748
    return-object p0

    .line 1750
    :cond_ab
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b2

    goto :goto_b9

    :cond_b2
    invoke-interface {p3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    :goto_b9
    return-object v1
.end method

.method private static preferredVideoRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1504
    const-string v0, "deeplink"

    const-string v1, "web_url"

    const-string v2, "share_url"

    const-string v3, "schema"

    const-string v4, "deep_link"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1507
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 1508
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1d

    .line 1509
    invoke-static {p1, v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findUrlByKeys(Ljava/lang/Object;[Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 1511
    :cond_1d
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_27

    .line 1512
    invoke-static {p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->binaryVideoNavigationUrl(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1514
    :cond_27
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->isVideoNavigationUri(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1515
    return-object v2

    .line 1518
    :cond_2e
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findItemId(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object p0

    .line 1519
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3c

    .line 1520
    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findItemId(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object p0

    .line 1522
    :cond_3c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_46

    .line 1523
    invoke-static {p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->binaryVideoId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1525
    :cond_46
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const-string p2, "https://www.tiktok.com/@_/video/"

    if-lez p1, :cond_60

    .line 1526
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1528
    :cond_60
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_64
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_94

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1529
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->isVideoNavigationUri(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_77

    .line 1530
    return-object p1

    .line 1532
    :cond_77
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->itemIdFromText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1533
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_93

    .line 1534
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1536
    :cond_93
    goto :goto_64

    .line 1537
    :cond_94
    const-string p0, ""

    return-object p0
.end method

.method private static preview(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 1873
    const-string v0, "sticker"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1874
    const-string p0, "\u0421\u0442\u0438\u043a\u0435\u0440"

    return-object p0

    .line 1876
    :cond_b
    const-string v0, "voice"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1877
    const-string p0, "\u0413\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"

    return-object p0

    .line 1879
    :cond_16
    const-string v0, "image"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1880
    const-string p0, "\u0424\u043e\u0442\u043e"

    return-object p0

    .line 1882
    :cond_21
    const-string v0, "video"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1883
    const-string p0, "\u0412\u0438\u0434\u0435\u043e"

    return-object p0

    .line 1885
    :cond_2c
    const-string v0, "live"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_37

    .line 1886
    const-string p0, "\u042d\u0444\u0438\u0440"

    return-object p0

    .line 1888
    :cond_37
    const/4 p1, 0x0

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->findText(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object p0

    .line 1889
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_43

    .line 1890
    return-object p0

    .line 1892
    :cond_43
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u00b7 \u0442\u0438\u043f "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static prioritizeUrl(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1376
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1377
    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V

    .line 1378
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1379
    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V

    .line 1380
    goto :goto_c

    .line 1381
    :cond_1c
    return-object v0
.end method

.method private static prune()V
    .registers 11

    .line 772
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 773
    sget-object v1, Ldev/fotok/bridge/FoTokDeletedMessages;->context:Landroid/content/Context;

    .line 774
    if-eqz v0, :cond_49

    if-nez v1, :cond_b

    goto :goto_49

    .line 777
    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 778
    const-wide v4, 0x1cf7c5800L

    sub-long v4, v2, v4

    .line 779
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->retentionDays(Landroid/content/Context;)I

    move-result v1

    .line 780
    const-string v6, "message_snapshots"

    if-lez v1, :cond_37

    .line 781
    int-to-long v7, v1

    const-wide/32 v9, 0x5265c00

    mul-long/2addr v7, v9

    sub-long/2addr v2, v7

    .line 782
    nop

    .line 786
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 782
    const-string v2, "(recalled_at_ms IS NULL AND captured_at_ms < ?) OR (recalled_at_ms IS NOT NULL AND recalled_at_ms < ?)"

    invoke-virtual {v0, v6, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 787
    goto :goto_45

    .line 788
    :cond_37
    nop

    .line 791
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 788
    const-string v2, "recalled_at_ms IS NULL AND captured_at_ms < ?"

    invoke-virtual {v0, v6, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 793
    :goto_45
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->sweepOrphanMedia(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 794
    return-void

    .line 775
    :cond_49
    :goto_49
    return-void
.end method

.method private static publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 1365
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1366
    return-object v0

    .line 1369
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    return-object p0

    .line 1370
    :catchall_11
    move-exception p0

    .line 1371
    return-object v0
.end method

.method private static querySnapshot(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 14

    .line 750
    nop

    .line 752
    const/4 v1, 0x0

    :try_start_2
    const-string v3, "message_snapshots"

    sget-object v4, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->COLUMNS:[Ljava/lang/String;

    const-string v9, "captured_at_ms DESC"

    const-string v10, "1"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_2 .. :try_end_13} :catchall_25

    .line 761
    :try_start_13
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_1d

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->fromCursor(Landroid/database/Cursor;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object v1
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_23

    .line 765
    :cond_1d
    if-eqz p0, :cond_22

    .line 766
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 761
    :cond_22
    return-object v1

    .line 762
    :catchall_23
    move-exception v0

    goto :goto_27

    :catchall_25
    move-exception v0

    move-object p0, v1

    .line 763
    :goto_27
    nop

    .line 765
    if-eqz p0, :cond_2d

    .line 766
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 763
    :cond_2d
    return-object v1
.end method

.method private static readVarint([BI[I)J
    .registers 10

    .line 1445
    nop

    .line 1446
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/16 v4, 0x40

    if-ge v3, v4, :cond_24

    aget v4, p2, v2

    if-ge v4, p1, :cond_24

    .line 1447
    aget v4, p2, v2

    add-int/lit8 v5, v4, 0x1

    aput v5, p2, v2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 1448
    and-int/lit8 v5, v4, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    .line 1449
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_21

    .line 1450
    return-wide v0

    .line 1446
    :cond_21
    add-int/lit8 v3, v3, 0x7

    goto :goto_5

    .line 1453
    :cond_24
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private static relativePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 1037
    const-string v0, ""

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1038
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    .line 1039
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2b} :catch_2c

    :cond_2b
    return-object v0

    .line 1040
    :catch_2c
    move-exception p0

    .line 1041
    return-object v0
.end method

.method private static reserveStickerPreviewSpace(Landroid/widget/TextView;Landroid/graphics/drawable/BitmapDrawable;)V
    .registers 6

    .line 420
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    .line 421
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 422
    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 423
    nop

    .line 424
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v1

    .line 425
    invoke-virtual {p0}, Landroid/widget/TextView;->getLineHeight()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    add-int/2addr v1, p1

    .line 428
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result p1

    add-int/2addr v1, p1

    .line 429
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 431
    nop

    .line 432
    const/4 p1, 0x0

    move-object v0, p0

    :goto_35
    const/4 v1, 0x3

    if-ge p1, v1, :cond_56

    .line 433
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 434
    if-eqz v1, :cond_48

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v3, -0x2

    if-eq v2, v3, :cond_48

    .line 435
    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 436
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    :cond_48
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 439
    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :cond_51

    .line 440
    goto :goto_56

    .line 442
    :cond_51
    check-cast v0, Landroid/view/View;

    .line 432
    add-int/lit8 p1, p1, 0x1

    goto :goto_35

    .line 444
    :cond_56
    :goto_56
    invoke-virtual {p0}, Landroid/widget/TextView;->requestLayout()V

    .line 445
    return-void
.end method

.method private static resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 934
    const/4 v0, 0x0

    if-eqz p0, :cond_45

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_45

    .line 937
    :cond_a
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaRoot()Ljava/io/File;

    move-result-object v1

    .line 938
    if-nez v1, :cond_11

    .line 939
    return-object v0

    .line 942
    :cond_11
    :try_start_11
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    .line 943
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 944
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_3f} :catch_43

    if-eqz v1, :cond_42

    move-object v0, p0

    :cond_42
    return-object v0

    .line 945
    :catch_43
    move-exception p0

    .line 946
    return-object v0

    .line 935
    :cond_45
    :goto_45
    return-object v0
.end method

.method public static retentionDays(Landroid/content/Context;)I
    .registers 3

    .line 482
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fotok.deleted.retention_days"

    const/16 v1, 0x1e

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static retentionLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 486
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->retentionDays(Landroid/content/Context;)I

    move-result p0

    .line 487
    if-nez p0, :cond_9

    .line 488
    const-string p0, "\u041d\u0430\u0432\u0441\u0435\u0433\u0434\u0430"

    return-object p0

    .line 490
    :cond_9
    const/4 v0, 0x7

    if-ne p0, v0, :cond_f

    .line 491
    const-string p0, "7 \u0434\u043d\u0435\u0439"

    return-object p0

    .line 493
    :cond_f
    const/16 v0, 0x5a

    if-ne p0, v0, :cond_16

    .line 494
    const-string p0, "90 \u0434\u043d\u0435\u0439"

    return-object p0

    .line 496
    :cond_16
    const-string p0, "30 \u0434\u043d\u0435\u0439"

    return-object p0
.end method

.method private static scheduleMediaCache(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Landroid/content/Context;)V
    .registers 4

    .line 640
    if-eqz p0, :cond_54

    if-eqz p1, :cond_54

    .line 641
    invoke-virtual {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->shouldCacheMedia(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_54

    iget-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 642
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_13

    goto :goto_54

    .line 645
    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 646
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 647
    return-void

    .line 650
    :cond_42
    :try_start_42
    sget-object v0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;

    invoke-direct {v1, p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;-><init>(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_4c} :catch_4d

    .line 653
    goto :goto_53

    .line 651
    :catch_4d
    move-exception p0

    .line 652
    sget-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    :goto_53
    return-void

    .line 643
    :cond_54
    :goto_54
    return-void
.end method

.method public static setRetentionDays(Landroid/content/Context;I)V
    .registers 3

    .line 500
    if-eqz p1, :cond_e

    const/4 v0, 0x7

    if-eq p1, v0, :cond_e

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_e

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_e

    .line 501
    return-void

    .line 503
    :cond_e
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fotok.deleted.retention_days"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 504
    sget-object p0, Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->prune()Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 505
    return-void
.end method

.method private static sha256(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 1944
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1945
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 1946
    new-instance v1, Ljava/lang/StringBuilder;

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1947
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_1b
    if-ge v4, v2, :cond_38

    aget-byte v5, v0, v4

    .line 1948
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "%02x"

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v5, v8, v3

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1947
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 1950
    :cond_38
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3c
    .catchall {:try_start_0 .. :try_end_3c} :catchall_3d

    return-object p0

    .line 1951
    :catchall_3d
    move-exception v0

    .line 1952
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static showImage(Landroid/content/Context;Ljava/io/File;)V
    .registers 4

    .line 1147
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1148
    if-nez p1, :cond_10

    .line 1149
    const-string p1, "\u0421\u0442\u0438\u043a\u0435\u0440 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1150
    return-void

    .line 1152
    :cond_10
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1153
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 1154
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1155
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1156
    const-string p0, "\u0423\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0439 \u0441\u0442\u0438\u043a\u0435\u0440"

    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1157
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1158
    const-string p1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1159
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1160
    return-void
.end method

.method private static stickerPreviewDrawable(Landroid/widget/TextView;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Landroid/graphics/drawable/BitmapDrawable;
    .registers 9

    .line 358
    const-string v0, "sticker"

    iget-object v1, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 359
    return-object v1

    .line 361
    :cond_c
    iget-object p1, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 362
    if-nez p1, :cond_15

    .line 363
    return-object v1

    .line 366
    :cond_15
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 367
    const/4 v2, 0x1

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 368
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 369
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v3, :cond_b5

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v3, :cond_2e

    goto/16 :goto_b5

    .line 373
    :cond_2e
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 374
    const/high16 v4, 0x42800000    # 64.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 375
    move v4, v2

    .line 376
    :goto_44
    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v5, v4

    mul-int/lit8 v6, v3, 0x2

    if-gt v5, v6, :cond_b2

    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v5, v4

    if-le v5, v6, :cond_51

    goto :goto_b2

    .line 380
    :cond_51
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 381
    iput v4, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 382
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 383
    if-eqz p1, :cond_b1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_b1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gtz v0, :cond_6f

    goto :goto_b1

    .line 387
    :cond_6f
    int-to-float v0, v3

    .line 390
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v0, v1

    .line 391
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 389
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 387
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 392
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 393
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 394
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v2, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 395
    const/4 p0, 0x0

    invoke-virtual {v2, p0, p0, v1, v0}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 396
    return-object v2

    .line 384
    :cond_b1
    :goto_b1
    return-object v1

    .line 378
    :cond_b2
    :goto_b2
    mul-int/lit8 v4, v4, 0x2

    goto :goto_44

    .line 370
    :cond_b5
    :goto_b5
    return-object v1
.end method

.method private static stringValue(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    .line 1213
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_9
    return-object p0
.end method

.method private static sweepOrphanMedia(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 15

    .line 958
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaRoot()Ljava/io/File;

    move-result-object v0

    .line 959
    if-nez v0, :cond_7

    .line 960
    return-void

    .line 962
    :cond_7
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->listFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 963
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 964
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->relativePath(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 965
    nop

    .line 966
    nop

    .line 968
    const/4 v4, 0x0

    :try_start_22
    const-string v6, "message_snapshots"

    const-string v5, "id"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "local_relative_path=?"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v9

    const-string v13, "1"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v5, p0

    invoke-virtual/range {v5 .. v13}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 977
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0
    :try_end_3e
    .catchall {:try_start_22 .. :try_end_3e} :catchall_56

    .line 979
    if-eqz v4, :cond_43

    .line 980
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 983
    :cond_43
    if-eqz p0, :cond_51

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v3, ".part"

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_54

    .line 984
    :cond_51
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 986
    :cond_54
    move-object p0, v5

    goto :goto_f

    .line 979
    :catchall_56
    move-exception v0

    move-object p0, v0

    if-eqz v4, :cond_5d

    .line 980
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 982
    :cond_5d
    throw p0

    .line 987
    :cond_5e
    return-void
.end method

.method private static trimMediaCache()V
    .registers 8

    .line 990
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->mediaRoot()Ljava/io/File;

    move-result-object v0

    .line 991
    if-nez v0, :cond_7

    .line 992
    return-void

    .line 994
    :cond_7
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->listFiles(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 995
    nop

    .line 996
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 997
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 998
    goto :goto_12

    .line 999
    :cond_24
    const-wide/32 v4, 0x10000000

    cmp-long v1, v2, v4

    if-gtz v1, :cond_2c

    .line 1000
    return-void

    .line 1002
    :cond_2c
    new-instance v1, Ldev/fotok/bridge/FoTokDeletedMessages$1;

    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDeletedMessages$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1008
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 1009
    cmp-long v6, v2, v4

    if-gtz v6, :cond_49

    .line 1010
    goto :goto_55

    .line 1012
    :cond_49
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 1013
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_54

    .line 1014
    sub-long/2addr v2, v6

    .line 1016
    :cond_54
    goto :goto_38

    .line 1017
    :cond_55
    :goto_55
    return-void
.end method

.method private static updateCachedMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 10

    .line 896
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->database()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 897
    if-nez v0, :cond_7

    .line 898
    return-void

    .line 900
    :cond_7
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 901
    const-string v2, "local_relative_path"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 902
    const-string v2, "mime_type"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    const-string v2, "byte_count"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 904
    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "message_snapshots"

    const-string v4, "account_uid=? AND conversation_id=? AND message_key=?"

    invoke-virtual {v0, v3, v1, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 909
    if-nez v0, :cond_37

    .line 910
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->deleteRelativeMedia(Ljava/lang/String;)V

    .line 911
    return-void

    .line 913
    :cond_37
    invoke-virtual {p0, p1, p2, p3, p4}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->withCachedMedia(Ljava/lang/String;Ljava/lang/String;J)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    move-result-object p0

    .line 914
    sget-object p1, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 915
    const-string p1, "sticker"

    iget-object p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    .line 916
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->notifyStickerBinding(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    .line 918
    :cond_51
    return-void
.end method

.method private static watchSticker(Landroid/widget/TextView;Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    .registers 5

    .line 452
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;

    invoke-direct {v0, p0, p1, p3}, Ldev/fotok/bridge/FoTokDeletedMessages$StickerBinding;-><init>(Landroid/widget/TextView;Ljava/lang/Object;Ljava/lang/String;)V

    .line 453
    sget-object p1, Ldev/fotok/bridge/FoTokDeletedMessages;->STICKER_BINDINGS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    sget-object p1, Ldev/fotok/bridge/FoTokDeletedMessages;->MEMORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 455
    if-eqz p1, :cond_33

    iget-object p1, p1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 456
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->resolveRelativeMedia(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_33

    sget-object p1, Ldev/fotok/bridge/FoTokDeletedMessages;->STICKER_BINDINGS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 457
    invoke-virtual {p2}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    .line 458
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 460
    :cond_33
    return-void
.end method

.method private static wireStickerUrls(Ljava/lang/Object;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1338
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1339
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->binaryValue(Ljava/lang/Object;)[B

    move-result-object p0

    .line 1340
    if-eqz p0, :cond_6c

    array-length v1, p0

    if-nez v1, :cond_f

    goto :goto_6c

    .line 1344
    :cond_f
    :try_start_f
    const-string v1, "X.1I3c"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1345
    const-string v2, "ADAPTER"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1346
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1347
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "decode"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, [B

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1348
    new-array v3, v4, [Ljava/lang/Object;

    aput-object p0, v3, v7

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1349
    const-string v1, "sticker_card"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1350
    const-string v1, "sticker"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1351
    const-string v1, "url_list"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1352
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_51

    .line 1353
    return-object v0

    .line 1355
    :cond_51
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_57
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1356
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V
    :try_end_68
    .catchall {:try_start_f .. :try_end_68} :catchall_6a

    .line 1357
    goto :goto_57

    .line 1360
    :cond_69
    goto :goto_6b

    .line 1358
    :catchall_6a
    move-exception p0

    .line 1361
    :goto_6b
    return-object v0

    .line 1341
    :cond_6c
    :goto_6c
    return-object v0
.end method
