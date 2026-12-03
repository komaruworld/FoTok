.class public final Ldev/fotok/bridge/FoTokPhotoDownloader;
.super Ljava/lang/Object;
.source "FoTokPhotoDownloader.java"

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;
    }
.end annotation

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

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static baseName(Ljava/lang/Object;Z)Ljava/lang/String;
    .registers 4

    .line 204
    const-string v0, "_photo"

    if-eqz p1, :cond_2c

    .line 205
    const-string p1, "getMsgId"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 206
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "message"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok_dm_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 208
    :cond_2c
    instance-of p1, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-eqz p1, :cond_37

    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getCid()Ljava/lang/String;

    move-result-object p0

    goto :goto_38

    :cond_37
    const/4 p0, 0x0

    .line 209
    :goto_38
    const-string p1, "comment"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok_comment_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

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

    .line 486
    if-nez p0, :cond_3

    .line 487
    return-void

    .line 490
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 493
    goto :goto_8

    .line 491
    :catchall_7
    move-exception p0

    .line 494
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

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    instance-of v1, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-nez v1, :cond_a

    .line 105
    return-object v0

    .line 107
    :cond_a
    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getImageList()Ljava/util/List;

    move-result-object p0

    .line 108
    if-nez p0, :cond_13

    .line 109
    return-object v0

    .line 111
    :cond_13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 112
    instance-of v2, v1, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;

    if-nez v2, :cond_26

    .line 113
    goto :goto_17

    .line 115
    :cond_26
    check-cast v1, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;

    .line 116
    new-instance v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 117
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getOriginUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 118
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getCropUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    .line 119
    iget-object v1, v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_47

    .line 120
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    :cond_47
    goto :goto_17

    .line 123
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

    .line 235
    if-eqz p1, :cond_43

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_43

    .line 239
    :cond_9
    :try_start_9
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->hexToBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 240
    const-string v0, "AES/GCM/NoPadding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 241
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

    .line 245
    array-length p1, p0

    sub-int/2addr p1, v4

    invoke-virtual {v0, p0, v4, p1}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->requireImage([B)[B

    move-result-object p0
    :try_end_32
    .catchall {:try_start_9 .. :try_end_32} :catchall_33

    return-object p0

    .line 246
    :catchall_33
    move-exception p1

    .line 248
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->mimeType([B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3b

    .line 249
    return-object p0

    .line 251
    :cond_3b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unable to decrypt the DM photo"

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 236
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
    .registers 8

    .line 80
    if-eqz p2, :cond_7

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->messagePhotos(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_b

    :cond_7
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->commentPhotos(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 81
    :goto_b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 82
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0439\u0442\u0438 \u0444\u043e\u0442\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 83
    return-void

    .line 85
    :cond_17
    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->baseName(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p1

    .line 86
    nop

    .line 87
    const/4 p2, 0x0

    move v1, p2

    :goto_1e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge p2, v2, :cond_57

    .line 88
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v3, :cond_45

    add-int/lit8 v2, p2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_46

    :cond_45
    move-object v2, p1

    .line 89
    :goto_46
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    invoke-static {p0, v3, v2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->save(Landroid/content/Context;Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 90
    add-int/lit8 v1, v1, 0x1

    .line 87
    :cond_54
    add-int/lit8 p2, p2, 0x1

    goto :goto_1e

    .line 93
    :cond_57
    if-nez v1, :cond_5f

    .line 94
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0444\u043e\u0442\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_8f

    .line 95
    :cond_5f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v3, :cond_6b

    .line 96
    const-string p1, "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_8f

    .line 98
    :cond_6b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0444\u043e\u0442\u043e: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u0438\u0437 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 100
    :goto_8f
    return-void
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 326
    nop

    .line 327
    nop

    .line 329
    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_62

    .line 330
    const/16 v1, 0x3a98

    :try_start_10
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 331
    const/16 v1, 0x4e20

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 332
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 333
    const-string v1, "User-Agent"

    const-string v2, "TikTok Android"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const-string v1, "Referer"

    const-string v2, "https://www.tiktok.com/"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 336
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_47

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_47

    .line 339
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 340
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readLimited(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_3e
    .catchall {:try_start_10 .. :try_end_3e} :catchall_60

    .line 342
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 343
    if-eqz p0, :cond_46

    .line 344
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 340
    :cond_46
    return-object v1

    .line 337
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

    .line 342
    :catchall_60
    move-exception v1

    goto :goto_64

    :catchall_62
    move-exception v1

    move-object p0, v0

    :goto_64
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 343
    if-eqz p0, :cond_6c

    .line 344
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 346
    :cond_6c
    throw v1
.end method

.method private static extension(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 307
    const-string v0, "image/png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 308
    const-string p0, ".png"

    return-object p0

    .line 310
    :cond_b
    const-string v0, "image/gif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 311
    const-string p0, ".gif"

    return-object p0

    .line 313
    :cond_16
    const-string v0, "image/webp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 314
    const-string p0, ".webp"

    return-object p0

    .line 316
    :cond_21
    const-string v0, "image/avif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 317
    const-string p0, ".avif"

    return-object p0

    .line 319
    :cond_2c
    const-string v0, "image/heic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    .line 320
    const-string p0, ".heic"

    return-object p0

    .line 322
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

    .line 263
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 264
    new-array v1, v0, [B

    .line 265
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_1f

    .line 266
    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 265
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 268
    :cond_1f
    return-object v1
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 442
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 443
    return-object v0

    .line 446
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 447
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_16

    return-object p0

    .line 448
    :catchall_16
    move-exception p0

    .line 449
    return-object v0
.end method

.method private static isImageAttachment(Ljava/lang/Object;)Z
    .registers 3

    .line 183
    const-string v0, "mediaType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 184
    instance-of v1, v0, Ljava/lang/Enum;

    if-eqz v1, :cond_17

    .line 185
    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    const-string v0, "IMG"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 187
    :cond_17
    const-string v0, "mimeType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 188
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

    .line 192
    const-string v0, "localPath"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 193
    const/4 v0, 0x0

    if-eqz p0, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_33

    .line 196
    :cond_10
    const-string v1, "file://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 197
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 199
    :cond_20
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_32

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result p0

    if-eqz p0, :cond_32

    move-object v0, v1

    :cond_32
    return-object v0

    .line 194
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

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    const-string v1, "getAttachments"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 129
    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_10

    .line 130
    return-object v0

    .line 132
    :cond_10
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 133
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 135
    const-string v3, "displayType"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "play"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    .line 136
    return-object v0

    .line 138
    :cond_34
    invoke-static {v2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->isImageAttachment(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 139
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    :cond_3d
    goto :goto_1b

    .line 142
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

    .line 143
    new-instance v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;

    .line 144
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->localFile(Ljava/lang/Object;)Ljava/io/File;

    move-result-object v3

    const-string v4, "getSecretKey"

    invoke-static {v1, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 145
    const-string v3, "mediaUrlStruct"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 146
    const-string v4, "url_list"

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 147
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_8b

    .line 148
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_79
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 149
    invoke-static {v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 150
    goto :goto_79

    .line 152
    :cond_8b
    const-string v3, "getEncryptUrl"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 153
    const-string v3, "remoteUrl"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 154
    iget-object v1, v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    if-nez v1, :cond_ad

    iget-object v1, v2, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b0

    .line 155
    :cond_ad
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    :cond_b0
    goto :goto_46

    .line 158
    :cond_b1
    return-object v0
.end method

.method private static mimeType([B)Ljava/lang/String;
    .registers 11

    .line 272
    const/4 v0, 0x0

    if-eqz p0, :cond_c9

    array-length v1, p0

    const/16 v2, 0xc

    if-ge v1, v2, :cond_a

    goto/16 :goto_c9

    .line 275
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

    .line 276
    const-string p0, "image/jpeg"

    return-object p0

    .line 278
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

    .line 279
    const-string p0, "image/png"

    return-object p0

    .line 281
    :cond_3b
    aget-byte v2, p0, v1

    const/16 v3, 0x49

    const/16 v9, 0x46

    if-ne v2, v7, :cond_4e

    aget-byte v2, p0, v4

    if-ne v2, v3, :cond_4e

    aget-byte v2, p0, v8

    if-ne v2, v9, :cond_4e

    .line 282
    const-string p0, "image/gif"

    return-object p0

    .line 284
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

    .line 292
    const-string p0, "image/webp"

    return-object p0

    .line 294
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

    .line 295
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p0, v7, v1}, Ljava/lang/String;-><init>([BII)V

    .line 296
    const-string p0, "avi"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_ad

    .line 297
    const-string p0, "image/avif"

    return-object p0

    .line 299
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

    .line 300
    :cond_c5
    const-string p0, "image/heic"

    return-object p0

    .line 303
    :cond_c8
    return-object v0

    .line 273
    :cond_c9
    :goto_c9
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

    .line 163
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 164
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 165
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 166
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 167
    const-string v4, "displayType"

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 168
    const-string v5, "full"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 169
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 170
    :cond_2f
    const-string v5, "preview"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 171
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    .line 173
    :cond_3b
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    :goto_3e
    goto :goto_13

    .line 176
    :cond_3f
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_46

    .line 177
    return-object v0

    .line 179
    :cond_46
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4d

    move-object v1, v2

    :cond_4d
    return-object v1
.end method

.method private static publish(Landroid/content/Context;[BLjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 374
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->mimeType([B)Ljava/lang/String;

    move-result-object v0

    .line 375
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->extension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v4, "_"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 376
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_31

    .line 377
    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publishWithMediaStore(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V

    goto :goto_34

    .line 379
    :cond_31
    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publishLegacy(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V

    .line 381
    :goto_34
    return-void
.end method

.method private static publishLegacy(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 423
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 425
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "FoTok"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 426
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_22

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_22

    .line 427
    :cond_1a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unable to create the photo gallery directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 429
    :cond_22
    :goto_22
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 430
    new-instance p2, Ljava/io/FileOutputStream;

    const/4 v0, 0x0

    invoke-direct {p2, v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 432
    :try_start_2d
    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 433
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_49

    .line 435
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 436
    nop

    .line 437
    nop

    .line 438
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p2

    .line 437
    const/4 p3, 0x0

    invoke-static {p0, p1, p2, p3}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 439
    return-void

    .line 435
    :catchall_49
    move-exception p0

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 436
    throw p0
.end method

.method private static publishWithMediaStore(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 385
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 386
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    const-string p2, "mime_type"

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    const-string p2, "relative_path"

    const-string p3, "Pictures/FoTok"

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "is_pending"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 391
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 392
    sget-object p2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p2

    .line 393
    if-eqz p2, :cond_70

    .line 396
    nop

    .line 398
    const/4 v0, 0x0

    :try_start_2e
    const-string v1, "w"

    invoke-virtual {p0, p2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_34
    .catchall {:try_start_2e .. :try_end_34} :catchall_6b

    .line 399
    if-eqz v1, :cond_63

    .line 403
    :try_start_36
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 404
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_5e

    .line 406
    :try_start_3c
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 407
    nop

    .line 408
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 409
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 410
    invoke-virtual {p0, p2, p1, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_56

    .line 413
    nop

    .line 415
    nop

    .line 419
    return-void

    .line 411
    :cond_56
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore did not publish the photo"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 406
    :catchall_5e
    move-exception p1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 407
    throw p1

    .line 400
    :cond_63
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore output stream returned null"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6b
    .catchall {:try_start_3c .. :try_end_6b} :catchall_6b

    .line 415
    :catchall_6b
    move-exception p1

    .line 416
    invoke-virtual {p0, p2, v0, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 418
    throw p1

    .line 394
    :cond_70
    new-instance p0, Ljava/io/IOException;

    const-string p1, "MediaStore insert returned null"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 454
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 455
    return-object v0

    .line 458
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 459
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_11

    return-object p0

    .line 460
    :catchall_11
    move-exception p0

    .line 461
    return-object v0
.end method

.method private static readFile(Ljava/io/File;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 352
    :try_start_5
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readLimited(Ljava/io/InputStream;)[B

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->requireImage([B)[B

    move-result-object p0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_11

    .line 354
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 352
    return-object p0

    .line 354
    :catchall_11
    move-exception p0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->closeQuietly(Ljava/io/InputStream;)V

    .line 355
    throw p0
.end method

.method private static readLimited(Ljava/io/InputStream;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 359
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 360
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 361
    const/4 v2, 0x0

    move v3, v2

    .line 363
    :goto_b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_23

    .line 364
    add-int/2addr v3, v4

    .line 365
    const/high16 v5, 0x4000000

    if-gt v3, v5, :cond_1b

    .line 368
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_b

    .line 366
    :cond_1b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Photo exceeds the 64 MiB safety limit"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 370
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

    .line 256
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->mimeType([B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 259
    return-object p0

    .line 257
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Photo response is not an image"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sanitize(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 475
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_26

    .line 478
    :cond_9
    const-string v0, "[^A-Za-z0-9_-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 479
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 480
    return-object p1

    .line 482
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

    .line 476
    :cond_26
    :goto_26
    return-object p1
.end method

.method private static save(Landroid/content/Context;Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;Ljava/lang/String;)Z
    .registers 10

    .line 213
    iget-object v0, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    const/4 v1, 0x1

    const-string v2, "FoTokPhotoDownload"

    if-eqz v0, :cond_2e

    .line 215
    :try_start_7
    iget-object v0, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readFile(Ljava/io/File;)[B

    move-result-object v0

    invoke-static {p0, v0, p2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publish(Landroid/content/Context;[BLjava/lang/String;)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_11

    .line 216
    return v1

    .line 217
    :catchall_11
    move-exception v0

    .line 218
    iget-object v3, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Local DM photo copy failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 221
    :cond_2e
    iget-object v0, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_66

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 223
    :try_start_40
    invoke-static {v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->download(Ljava/lang/String;)[B

    move-result-object v4

    iget-object v5, p1, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->secretKey:Ljava/lang/String;

    invoke-static {v4, v5}, Ldev/fotok/bridge/FoTokPhotoDownloader;->decode([BLjava/lang/String;)[B

    move-result-object v4

    .line 224
    invoke-static {p0, v4, p2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->publish(Landroid/content/Context;[BLjava/lang/String;)V
    :try_end_4d
    .catchall {:try_start_40 .. :try_end_4d} :catchall_4e

    .line 225
    return v1

    .line 226
    :catchall_4e
    move-exception v4

    .line 227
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

    .line 229
    goto :goto_34

    .line 230
    :cond_66
    const/4 p0, 0x0

    return p0
.end method

.method private static stringField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 466
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 467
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

    .line 471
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
