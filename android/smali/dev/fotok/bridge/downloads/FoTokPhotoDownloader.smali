.class public final Ldev/fotok/bridge/FoTokPhotoDownloader;
.super Ljava/lang/Object;
.source "FoTokPhotoDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;
    }
.end annotation


# static fields
.field private static final BUFFER_SIZE:I = 0x2000

.field private static final DISPLAY_FULL:Ljava/lang/String; = "full"

.field private static final DISPLAY_PLAY:Ljava/lang/String; = "play"

.field private static final DISPLAY_PREVIEW:Ljava/lang/String; = "preview"

.field private static final GCM_NONCE_BYTES:I = 0xc

.field private static final GCM_TAG_BITS:I = 0x80

.field private static final IMAGE_MEDIA_TYPE:Ljava/lang/String; = "IMG"

.field private static final MAX_DOWNLOAD_BYTES:I = 0x4000000

.field private static final RELATIVE_DIRECTORY:Ljava/lang/String; = "Pictures/FoTok"

.field private static final TAG:Ljava/lang/String; = "FoTokPhotoDownload"

.field private static final URL_KEY_MARKER:Ljava/lang/String; = "%%secretKey="

.field private static final URL_KEY_SEPARATOR:Ljava/lang/String; = "%%"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static baseName(Ljava/lang/Object;Z)Ljava/lang/String;
    .registers 4

    .line 245
    const-string v0, "_photo"

    if-eqz p1, :cond_2c

    .line 246
    const-string p1, "getMsgId"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 247
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok_dm_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "message"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 249
    :cond_2c
    instance-of p1, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-eqz p1, :cond_37

    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getCid()Ljava/lang/String;

    move-result-object p0

    goto :goto_38

    :cond_37
    const/4 p0, 0x0

    .line 250
    :goto_38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok_comment_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "comment"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static closeQuietly(Ljava/io/InputStream;)V
    .registers 1

    .line 533
    if-nez p0, :cond_3

    .line 534
    return-void

    .line 537
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 540
    goto :goto_8

    .line 538
    :catchall_7
    move-exception p0

    .line 541
    :goto_8
    return-void
.end method

.method private static commentPhotos(Ljava/lang/Object;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;"
        }
    .end annotation

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    instance-of v1, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-nez v1, :cond_a

    .line 146
    return-object v0

    .line 148
    :cond_a
    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getImageList()Ljava/util/List;

    move-result-object p0

    .line 149
    if-nez p0, :cond_13

    .line 150
    return-object v0

    .line 152
    :cond_13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 153
    instance-of v2, v1, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;

    if-nez v2, :cond_26

    .line 154
    goto :goto_17

    .line 156
    :cond_26
    check-cast v1, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;

    .line 157
    new-instance v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 158
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getOriginUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 159
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getCropUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 160
    iget-object v1, v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_47

    .line 161
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    :cond_47
    goto :goto_17

    .line 164
    :cond_48
    return-object v0
.end method

.method private static decode([BLjava/lang/String;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    if-eqz p1, :cond_43

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_43

    .line 283
    :cond_9
    :try_start_9
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->hexToBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 284
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 285
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v2, "AES"

    invoke-direct {v1, p1, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance p1, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v2, 0x80

    const/4 v3, 0x0

    const/16 v4, 0xc

    invoke-direct {p1, v2, p0, v3, v4}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[BII)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 289
    array-length p1, p0

    sub-int/2addr p1, v4

    invoke-virtual {v0, p0, v4, p1}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->requireImage([B)[B

    move-result-object p0
    :try_end_32
    .catchall {:try_start_9 .. :try_end_32} :catchall_33

    return-object p0

    .line 290
    :catchall_33
    move-exception p1

    .line 292
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->mimeType([B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3b

    .line 293
    return-object p0

    .line 295
    :cond_3b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unable to decrypt the DM photo"

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 280
    :cond_43
    :goto_43
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->requireImage([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static decryptForUrl(Ljava/lang/String;[B)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    const-string v0, "%%secretKey="

    if-nez p0, :cond_6

    const/4 v1, -0x1

    goto :goto_a

    :cond_6
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 72
    :goto_a
    if-gez v1, :cond_d

    .line 73
    return-object p1

    .line 75
    :cond_d
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->decode([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static download(Landroid/content/Context;Ljava/lang/Object;Z)V
    .registers 5

    .line 85
    if-eqz p2, :cond_7

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->messagePhotos(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_b

    :cond_7
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->commentPhotos(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 87
    :goto_b
    if-eqz p2, :cond_f

    const/4 v1, 0x0

    goto :goto_15

    :cond_f
    const-string v1, "fotok.download.sticker_folder"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 88
    :goto_15
    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->baseName(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->downloadPhotos(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Landroid/net/Uri;)V

    .line 89
    return-void
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 370
    nop

    .line 371
    nop

    .line 373
    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_62

    .line 374
    const/16 v1, 0x3a98

    :try_start_10
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 375
    const/16 v1, 0x4e20

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 376
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 377
    const-string v1, "User-Agent"

    const-string v2, "TikTok Android"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-string v1, "Referer"

    const-string v2, "https://www.tiktok.com/"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 380
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_47

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_47

    .line 383
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 384
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readLimited(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_3e
    .catchall {:try_start_10 .. :try_end_3e} :catchall_60

    .line 386
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 387
    if-eqz p0, :cond_46

    .line 388
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 384
    :cond_46
    return-object v1

    .line 381
    :cond_47
    :try_start_47
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Photo request failed with HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_60
    .catchall {:try_start_47 .. :try_end_60} :catchall_60

    .line 386
    :catchall_60
    move-exception v1

    goto :goto_64

    :catchall_62
    move-exception v1

    move-object p0, v0

    :goto_64
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 387
    if-eqz p0, :cond_6c

    .line 388
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 390
    :cond_6c
    throw v1
.end method

.method private static downloadPhotos(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Landroid/net/Uri;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ")V"
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 94
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0439\u0442\u0438 \u0444\u043e\u0442\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 95
    return-void

    .line 97
    :cond_c
    nop

    .line 98
    const/4 v0, 0x0

    move v1, v0

    :goto_f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v0, v2, :cond_4e

    .line 99
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v3, :cond_36

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_37

    :cond_36
    move-object v2, p2

    .line 101
    :goto_37
    :try_start_37
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    invoke-static {p0, v3, v2, p3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->save(Landroid/content/Context;Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;Ljava/lang/String;Landroid/net/Uri;)Z

    move-result v2
    :try_end_41
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_37 .. :try_end_41} :catch_49

    if-eqz v2, :cond_45

    .line 102
    add-int/lit8 v1, v1, 0x1

    .line 107
    :cond_45
    nop

    .line 98
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 104
    :catch_49
    move-exception p1

    .line 105
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V

    .line 106
    return-void

    .line 109
    :cond_4e
    if-nez v1, :cond_56

    .line 110
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0444\u043e\u0442\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_86

    .line 111
    :cond_56
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ne p2, v3, :cond_62

    .line 112
    const-string p1, "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_86

    .line 114
    :cond_62
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0444\u043e\u0442\u043e: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u0438\u0437 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 116
    :goto_86
    return-void
.end method

.method static downloadPost(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;)V"
        }
    .end annotation

    .line 79
    const-string v0, "getAid"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "photo"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 80
    const-string v0, "fotok.download.media_folder"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FoTok_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_photo"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->downloadPhotos(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Landroid/net/Uri;)V

    .line 82
    return-void
.end method

.method private static extension(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 351
    const-string v0, "image/png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 352
    const-string p0, ".png"

    return-object p0

    .line 354
    :cond_b
    const-string v0, "image/gif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 355
    const-string p0, ".gif"

    return-object p0

    .line 357
    :cond_16
    const-string v0, "image/webp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 358
    const-string p0, ".webp"

    return-object p0

    .line 360
    :cond_21
    const-string v0, "image/avif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 361
    const-string p0, ".avif"

    return-object p0

    .line 363
    :cond_2c
    const-string v0, "image/heic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    .line 364
    const-string p0, ".heic"

    return-object p0

    .line 366
    :cond_37
    const-string p0, ".jpg"

    return-object p0
.end method

.method public static hasCommentPhotos(Ljava/lang/Object;)Z
    .registers 1

    .line 52
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->commentPhotos(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static hasMessagePhotos(Ljava/lang/Object;)Z
    .registers 1

    .line 57
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->messagePhotos(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static hexToBytes(Ljava/lang/String;)[B
    .registers 6

    .line 307
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 308
    new-array v1, v0, [B

    .line 309
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_1f

    .line 310
    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 309
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 312
    :cond_1f
    return-object v1
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 489
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 490
    return-object v0

    .line 493
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 494
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_16

    return-object p0

    .line 495
    :catchall_16
    move-exception p0

    .line 496
    return-object v0
.end method

.method private static isImageAttachment(Ljava/lang/Object;)Z
    .registers 3

    .line 224
    const-string v0, "mediaType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 225
    instance-of v1, v0, Ljava/lang/Enum;

    if-eqz v1, :cond_17

    .line 226
    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    const-string v0, "IMG"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 228
    :cond_17
    const-string v0, "mimeType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 229
    if-eqz p0, :cond_29

    const-string v0, "image/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x1

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    :goto_2a
    return p0
.end method

.method private static localFile(Ljava/lang/Object;)Ljava/io/File;
    .registers 4

    .line 233
    const-string v0, "localPath"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 234
    const/4 v0, 0x0

    if-eqz p0, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_33

    .line 237
    :cond_10
    const-string v1, "file://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 238
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 240
    :cond_20
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_32

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result p0

    if-eqz p0, :cond_32

    move-object v0, v1

    :cond_32
    return-object v0

    .line 235
    :cond_33
    :goto_33
    return-object v0
.end method

.method private static messagePhotos(Ljava/lang/Object;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;"
        }
    .end annotation

    .line 168
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 169
    const-string v1, "getAttachments"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 170
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_10

    .line 171
    return-object v0

    .line 173
    :cond_10
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 174
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 176
    const-string v3, "displayType"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "play"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 177
    return-object v0

    .line 179
    :cond_34
    invoke-static {v2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->isImageAttachment(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 180
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    :cond_3d
    goto :goto_1b

    .line 183
    :cond_3e
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->preferredQuality(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_46
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 184
    new-instance v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    .line 185
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->localFile(Ljava/lang/Object;)Ljava/io/File;

    move-result-object v3

    const-string v4, "getSecretKey"

    invoke-static {v1, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 186
    const-string v3, "mediaUrlStruct"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 187
    const-string v4, "url_list"

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 188
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_8b

    .line 189
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_79
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 190
    invoke-static {v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 191
    goto :goto_79

    .line 193
    :cond_8b
    const-string v3, "getEncryptUrl"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 194
    const-string v3, "remoteUrl"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 195
    iget-object v1, v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    if-nez v1, :cond_ad

    iget-object v1, v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b0

    .line 196
    :cond_ad
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_b0
    goto :goto_46

    .line 199
    :cond_b1
    return-object v0
.end method

.method private static mimeType([B)Ljava/lang/String;
    .registers 11

    .line 316
    const/4 v0, 0x0

    if-eqz p0, :cond_c9

    array-length v1, p0

    const/16 v2, 0xc

    if-ge v1, v2, :cond_a

    goto/16 :goto_c9

    .line 319
    :cond_a
    const/4 v1, 0x0

    aget-byte v2, p0, v1

    const/16 v3, 0xff

    and-int/2addr v2, v3

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1d

    aget-byte v2, p0, v4

    and-int/2addr v2, v3

    const/16 v5, 0xd8

    if-ne v2, v5, :cond_1d

    .line 320
    const-string p0, "image/jpeg"

    return-object p0

    .line 322
    :cond_1d
    aget-byte v2, p0, v1

    and-int/2addr v2, v3

    const/16 v3, 0x89

    const/4 v5, 0x3

    const/16 v6, 0x50

    const/16 v7, 0x47

    const/4 v8, 0x2

    if-ne v2, v3, :cond_3b

    aget-byte v2, p0, v4

    if-ne v2, v6, :cond_3b

    aget-byte v2, p0, v8

    const/16 v3, 0x4e

    if-ne v2, v3, :cond_3b

    aget-byte v2, p0, v5

    if-ne v2, v7, :cond_3b

    .line 323
    const-string p0, "image/png"

    return-object p0

    .line 325
    :cond_3b
    aget-byte v2, p0, v1

    const/16 v3, 0x49

    const/16 v9, 0x46

    if-ne v2, v7, :cond_4e

    aget-byte v2, p0, v4

    if-ne v2, v3, :cond_4e

    aget-byte v2, p0, v8

    if-ne v2, v9, :cond_4e

    .line 326
    const-string p0, "image/gif"

    return-object p0

    .line 328
    :cond_4e
    aget-byte v1, p0, v1

    const/16 v2, 0x52

    const/16 v7, 0x8

    if-ne v1, v2, :cond_81

    aget-byte v1, p0, v4

    if-ne v1, v3, :cond_81

    aget-byte v1, p0, v8

    if-ne v1, v9, :cond_81

    aget-byte v1, p0, v5

    if-ne v1, v9, :cond_81

    aget-byte v1, p0, v7

    const/16 v2, 0x57

    if-ne v1, v2, :cond_81

    const/16 v1, 0x9

    aget-byte v1, p0, v1

    const/16 v2, 0x45

    if-ne v1, v2, :cond_81

    const/16 v1, 0xa

    aget-byte v1, p0, v1

    const/16 v2, 0x42

    if-ne v1, v2, :cond_81

    const/16 v1, 0xb

    aget-byte v1, p0, v1

    if-ne v1, v6, :cond_81

    .line 336
    const-string p0, "image/webp"

    return-object p0

    .line 338
    :cond_81
    const/4 v1, 0x4

    aget-byte v2, p0, v1

    const/16 v3, 0x66

    if-ne v2, v3, :cond_c8

    const/4 v2, 0x5

    aget-byte v2, p0, v2

    const/16 v3, 0x74

    if-ne v2, v3, :cond_c8

    const/4 v2, 0x6

    aget-byte v2, p0, v2

    const/16 v3, 0x79

    if-ne v2, v3, :cond_c8

    const/4 v2, 0x7

    aget-byte v2, p0, v2

    const/16 v3, 0x70

    if-ne v2, v3, :cond_c8

    .line 339
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p0, v7, v1}, Ljava/lang/String;-><init>([BII)V

    .line 340
    const-string p0, "avi"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_ad

    .line 341
    const-string p0, "image/avif"

    return-object p0

    .line 343
    :cond_ad
    const-string p0, "hei"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c5

    const-string p0, "mif"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_c5

    const-string p0, "hev"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c8

    .line 344
    :cond_c5
    const-string p0, "image/heic"

    return-object p0

    .line 347
    :cond_c8
    return-object v0

    .line 317
    :cond_c9
    :goto_c9
    return-object v0
.end method

.method private static postImage(Ljava/lang/Object;Ljava/lang/String;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .registers 2

    .line 139
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 140
    instance-of p1, p0, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    if-eqz p1, :cond_b

    check-cast p0, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method static postPhotos(Ljava/lang/Object;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;"
        }
    .end annotation

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    const-string v1, "getPhotoModeImageInfo"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "getImageList"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 121
    instance-of v1, p0, Ljava/lang/Iterable;

    if-nez v1, :cond_16

    .line 122
    return-object v0

    .line 124
    :cond_16
    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 125
    if-nez v1, :cond_29

    .line 126
    goto :goto_1c

    .line 128
    :cond_29
    new-instance v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    const-string v3, "displayImageNoWatermark"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->postImage(Ljava/lang/Object;Ljava/lang/String;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 130
    const-string v3, "targetMultiRateImageUrl"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->postImage(Ljava/lang/Object;Ljava/lang/String;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 131
    const-string v3, "dynamicImage"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->postImage(Ljava/lang/Object;Ljava/lang/String;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 132
    const-string v3, "thumbnail"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->postImage(Ljava/lang/Object;Ljava/lang/String;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 133
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    goto :goto_1c

    .line 135
    :cond_57
    return-object v0
.end method

.method private static preferredQuality(Ljava/util/List;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 206
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 207
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 208
    const-string v4, "displayType"

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 209
    const-string v5, "full"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 210
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 211
    :cond_2f
    const-string v5, "preview"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 212
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 214
    :cond_3b
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    :goto_3e
    goto :goto_13

    .line 217
    :cond_3f
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_46

    .line 218
    return-object v0

    .line 220
    :cond_46
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4d

    move-object v1, v2

    :cond_4d
    return-object v1
.end method

.method private static publish(Landroid/content/Context;[BLjava/lang/String;Landroid/net/Uri;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 419
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->mimeType([B)Ljava/lang/String;

    move-result-object v0

    .line 420
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "_"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->extension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 421
    if-eqz p3, :cond_32

    .line 422
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {p0, p3, p2, v0, v1}, Ldev/fotok/bridge/FoTokDownloadFolder;->save(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    goto :goto_3f

    .line 423
    :cond_32
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt p3, v1, :cond_3c

    .line 424
    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publishWithMediaStore(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    .line 426
    :cond_3c
    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publishLegacy(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V

    .line 428
    :goto_3f
    return-void
.end method

.method private static publishLegacy(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 470
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 472
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "FoTok"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 473
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_22

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_22

    .line 474
    :cond_1a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unable to create the photo gallery directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 476
    :cond_22
    :goto_22
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 477
    new-instance p2, Ljava/io/FileOutputStream;

    const/4 v0, 0x0

    invoke-direct {p2, v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 479
    :try_start_2d
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 480
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_49

    .line 482
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 483
    nop

    .line 484
    nop

    .line 485
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p2

    .line 484
    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 486
    return-void

    .line 482
    :catchall_49
    move-exception p0

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 483
    throw p0
.end method

.method private static publishWithMediaStore(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 432
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 433
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    const-string p2, "mime_type"

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    const-string p2, "relative_path"

    const-string p3, "Pictures/FoTok"

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "is_pending"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 438
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 439
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 440
    if-eqz p2, :cond_70

    .line 443
    nop

    .line 445
    const/4 v0, 0x0

    :try_start_2e
    const-string v1, "w"

    invoke-virtual {p0, p2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_34
    .catchall {:try_start_2e .. :try_end_34} :catchall_6b

    .line 446
    if-eqz v1, :cond_63

    .line 450
    :try_start_36
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 451
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_5e

    .line 453
    :try_start_3c
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 454
    nop

    .line 455
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 456
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 457
    invoke-virtual {p0, p2, p1, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_56

    .line 460
    nop

    .line 462
    nop

    .line 466
    return-void

    .line 458
    :cond_56
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore did not publish the photo"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 453
    :catchall_5e
    move-exception p1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 454
    throw p1

    .line 447
    :cond_63
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore output stream returned null"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6b
    .catchall {:try_start_3c .. :try_end_6b} :catchall_6b

    .line 462
    :catchall_6b
    move-exception p1

    .line 463
    invoke-virtual {p0, p2, v0, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 465
    throw p1

    .line 441
    :cond_70
    new-instance p0, Ljava/io/IOException;

    const-string p1, "MediaStore insert returned null"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 501
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 502
    return-object v0

    .line 505
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 506
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    return-object p0

    .line 507
    :catchall_11
    move-exception p0

    .line 508
    return-object v0
.end method

.method private static readFile(Ljava/io/File;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 396
    :try_start_5
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readLimited(Ljava/io/InputStream;)[B

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->requireImage([B)[B

    move-result-object p0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_11

    .line 398
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 396
    return-object p0

    .line 398
    :catchall_11
    move-exception p0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 399
    throw p0
.end method

.method private static readLimited(Ljava/io/InputStream;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 403
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 404
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 405
    const/4 v2, 0x0

    move v3, v2

    .line 407
    :goto_b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_23

    .line 408
    add-int/2addr v3, v4

    .line 409
    const/high16 v5, 0x4000000

    if-gt v3, v5, :cond_1b

    .line 412
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_b

    .line 410
    :cond_1b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Photo exceeds the 64 MiB safety limit"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 414
    :cond_23
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static requireImage([B)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 300
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->mimeType([B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 303
    return-object p0

    .line 301
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Photo response is not an image"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 522
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_26

    .line 525
    :cond_9
    const-string v0, "[^A-Za-z0-9_-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 526
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 527
    return-object p1

    .line 529
    :cond_18
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x30

    if-le p1, v0, :cond_25

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_25
    return-object p0

    .line 523
    :cond_26
    :goto_26
    return-object p1
.end method

.method private static save(Landroid/content/Context;Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;Ljava/lang/String;Landroid/net/Uri;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable;
        }
    .end annotation

    .line 255
    iget-object v0, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    const/4 v1, 0x1

    const-string v2, "FoTokPhotoDownload"

    if-eqz v0, :cond_2b

    .line 257
    :try_start_7
    iget-object v0, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readFile(Ljava/io/File;)[B

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {p0, v0, p2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publish(Landroid/content/Context;[BLjava/lang/String;Landroid/net/Uri;)V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_12

    .line 258
    return v1

    .line 259
    :catchall_12
    move-exception v0

    .line 260
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Local DM photo copy failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    :cond_2b
    iget-object v0, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 265
    :try_start_3d
    invoke-static {v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->download(Ljava/lang/String;)[B

    move-result-object v4

    iget-object v5, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->secretKey:Ljava/lang/String;

    invoke-static {v4, v5}, Ldev/fotok/bridge/FoTokPhotoDownloader;->decode([BLjava/lang/String;)[B

    move-result-object v4

    .line 266
    invoke-static {p0, v4, p2, p3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publish(Landroid/content/Context;[BLjava/lang/String;Landroid/net/Uri;)V
    :try_end_4a
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_3d .. :try_end_4a} :catch_63
    .catchall {:try_start_3d .. :try_end_4a} :catchall_4b

    .line 267
    return v1

    .line 270
    :catchall_4b
    move-exception v4

    .line 271
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Photo candidate failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 273
    goto :goto_31

    .line 268
    :catch_63
    move-exception p0

    .line 269
    throw p0

    .line 274
    :cond_65
    const/4 p0, 0x0

    return p0
.end method

.method private static stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 513
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 514
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_b

    check-cast p0, Ljava/lang/String;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method static stringValue(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    .line 518
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    :cond_4
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_8
    return-object p0
.end method

.method public static stripUrlKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 62
    if-nez p0, :cond_4

    .line 63
    const/4 p0, 0x0

    return-object p0

    .line 65
    :cond_4
    const-string v0, "%%"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 66
    if-ltz v0, :cond_11

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_11
    return-object p0
.end method
