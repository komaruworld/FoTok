.class public final Ldev/fotok/bridge/FoTokStickerDownloadTask;
.super Ljava/lang/Object;
.source "FoTokStickerDownloadTask.java"
.implements Ljava/lang/Runnable;

# static fields

.field private static final BUFFER_SIZE:I = 0x2000

.field private static final MAX_DOWNLOAD_BYTES:I = 0x2000000

.field private static final TAG:Ljava/lang/String; = "FoTokStickerDownload"

# instance fields

.field private final context:Landroid/content/Context;

.field private final id:Ljava/lang/String;

.field private final original:[Ljava/lang/String;

.field private final sourceFormat:Ljava/lang/String;

.field private final urls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

# direct methods

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->urls:Ljava/util/List;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->id:Ljava/lang/String;

    iput-object p4, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->sourceFormat:Ljava/lang/String;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokStickerOriginal;->snapshot(Ljava/util/List;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->original:[Ljava/lang/String;

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    new-array v0, v0, [B

    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_10

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4

    :cond_10
    return-void
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    :try_start_b
    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_1f

    :try_start_11
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_1a

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    nop

    nop

    return-void

    :catchall_1a
    move-exception p1

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    throw p1

    :catchall_1f
    move-exception p1

    :try_start_20
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_28

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    nop

    throw p1

    :catchall_28
    move-exception p1

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    throw p1
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    nop

    nop

    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_82

    const/16 v1, 0x3a98

    :try_start_10
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x4e20

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v1, "User-Agent"

    const-string v2, "TikTok"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_67

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_67

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_3e
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_56

    add-int/2addr v4, v5

    const/high16 v6, 0x2000000

    if-gt v4, v6, :cond_4e

    invoke-virtual {v1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3e

    :cond_4e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Sticker exceeds the 32 MiB safety limit"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_56
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_5a
    .catchall {:try_start_10 .. :try_end_5a} :catchall_80

    if-eqz v0, :cond_61

    :try_start_5c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_61

    :catchall_60
    move-exception v0

    :cond_61
    :goto_61
    if-eqz p0, :cond_66

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_66
    return-object v1

    :cond_67
    :try_start_67
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sticker request failed with HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_80
    .catchall {:try_start_67 .. :try_end_80} :catchall_80

    :catchall_80
    move-exception v1

    goto :goto_84

    :catchall_82
    move-exception v1

    move-object p0, v0

    :goto_84
    if-eqz v0, :cond_8b

    :try_start_86
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8a

    goto :goto_8b

    :catchall_8a
    move-exception v0

    :cond_8b
    :goto_8b
    if-eqz p0, :cond_90

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_90
    throw v1
.end method

.method private static originalFormat(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "image/jpeg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "jpg"

    return-object p0

    :cond_b
    const-string v0, "image/png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "png"

    return-object p0

    :cond_16
    const-string v0, "image/webp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "webp"

    return-object p0

    :cond_21
    const-string v0, "image/heif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    const-string v0, "image/heic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_3f

    :cond_32
    const-string v0, "image/avif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    const-string p0, "avif"

    return-object p0

    :cond_3d
    const/4 p0, 0x0

    return-object p0

    :cond_3f
    :goto_3f
    const-string p0, "heic"

    return-object p0
.end method

.method private publish(Ljava/io/File;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2}, Ldev/fotok/bridge/FoTokStickerFormat;->mimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-direct {p0, p1, p2, v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publish(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private publish(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok_sticker_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->id:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "_"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "."

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_3f

    invoke-direct {p0, p1, p4, p3, p2}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publishWithMediaStore(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_42

    :cond_3f
    invoke-direct {p0, p1, p4, p3, p2}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publishLegacy(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_42
    return-void
.end method

.method private publishLegacy(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p4}, Ldev/fotok/bridge/FoTokStickerFormat;->isVideo(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_9

    sget-object p4, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    goto :goto_b

    :cond_9
    sget-object p4, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    :goto_b
    new-instance v0, Ljava/io/File;

    invoke-static {p4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p4

    const-string v1, "FoTok/Stickers"

    invoke-direct {v0, p4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p4

    if-nez p4, :cond_2b

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p4

    if-eqz p4, :cond_23

    goto :goto_2b

    :cond_23
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unable to create the sticker gallery directory"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2b
    :goto_2b
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1, p4}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->copyFile(Ljava/io/File;Ljava/io/File;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-static {p1, p2, p3, p4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    return-void
.end method

.method private publishWithMediaStore(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "mime_type"

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "relative_path"

    invoke-static {p4}, Ldev/fotok/bridge/FoTokStickerFormat;->relativeDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "is_pending"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object p2, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-static {p4}, Ldev/fotok/bridge/FoTokStickerFormat;->mediaCollection(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    invoke-virtual {p2, p4, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p4

    if-eqz p4, :cond_8d

    nop

    const/4 v0, 0x0

    :try_start_34
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p1, "w"

    invoke-virtual {p2, p4, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_3f
    .catchall {:try_start_34 .. :try_end_3f} :catchall_88

    if-eqz p1, :cond_7d

    :try_start_41
    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_72

    :try_start_47
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_6d

    :try_start_4a
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    nop

    nop

    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p2, p4, p1, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_65

    nop

    nop

    return-void

    :cond_65
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore did not publish the sticker"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_6d
    move-exception p3

    :goto_6e
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    throw p3
    :try_end_72
    .catchall {:try_start_4a .. :try_end_72} :catchall_88

    :catchall_72
    move-exception p3

    :try_start_73
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_7b

    :try_start_76
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    nop

    throw p3

    :catchall_7b
    move-exception p3

    goto :goto_6e

    :cond_7d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore output stream returned null"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_88
    .catchall {:try_start_76 .. :try_end_88} :catchall_88

    :catchall_88
    move-exception p1

    invoke-virtual {p2, p4, v0, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    throw p1

    :cond_8d
    new-instance p1, Ljava/io/IOException;

    const-string p2, "MediaStore insert returned null"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static sanitizeId(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "sticker"

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_28

    :cond_b
    const-string v1, "[^A-Za-z0-9_-]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    return-object v0

    :cond_1a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x30

    if-le v0, v1, :cond_27

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_27
    return-object p0

    :cond_28
    :goto_28
    return-object v0
.end method

.method private saveOriginal()Z
    .registers 15

    const-string v0, "FoTokStickerDownload"

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->original:[Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokStickerOriginal;->resolve([Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_bd

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_19} :catch_be

    nop

    const/4 v4, 0x0

    :try_start_1b
    invoke-static {v3}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->download(Ljava/lang/String;)[B

    move-result-object v3

    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v6, 0x1

    iput-boolean v6, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length v7, v3

    invoke-static {v3, v1, v7, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget-object v7, v5, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {v7}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->originalFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a6

    iget v8, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v8, :cond_a6

    iget v8, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v8, :cond_3c

    goto :goto_a6

    :cond_3c
    iget-object v8, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->original:[Ljava/lang/String;

    const/4 v9, 0x4

    aget-object v8, v8, v9

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    int-to-long v8, v8

    iget-object v10, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->original:[Ljava/lang/String;

    const/4 v11, 0x5

    aget-object v10, v10, v11

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    int-to-long v10, v10

    mul-long/2addr v8, v10

    iget v10, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-long v10, v10

    iget v12, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-long v12, v12

    mul-long/2addr v10, v12

    cmp-long v8, v10, v8

    if-gez v8, :cond_5d

    goto :goto_a6

    :cond_5d
    const-string v8, "sticker-original-"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v10

    invoke-static {v8, v9, v10}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_81} :catch_aa
    .catchall {:try_start_1b .. :try_end_81} :catchall_a8

    :try_start_81
    invoke-virtual {v8, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_9c

    :try_start_84
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    iget-object v3, v5, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    const-string v5, "original_"

    invoke-direct {p0, v4, v7, v3, v5}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publish(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    const-string v5, "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"

    invoke-static {v3, v5}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_95} :catch_aa
    .catchall {:try_start_84 .. :try_end_95} :catchall_a8

    nop

    if-eqz v4, :cond_9b

    :try_start_98
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_9b} :catch_be

    :cond_9b
    return v6

    :catchall_9c
    move-exception v3

    :try_start_9d
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_a1

    goto :goto_a5

    :catchall_a1
    move-exception v5

    :try_start_a2
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a5
    throw v3
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a6} :catch_aa
    .catchall {:try_start_a2 .. :try_end_a6} :catchall_a8

    :cond_a6
    :goto_a6
    goto/16 :goto_d

    :catchall_a8
    move-exception v2

    goto :goto_b7

    :catch_aa
    move-exception v3

    :try_start_ab
    const-string v3, "Original photo unavailable; retaining sticker fallback"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b0
    .catchall {:try_start_ab .. :try_end_b0} :catchall_a8

    if-eqz v4, :cond_b5

    :try_start_b2
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_b5
    goto/16 :goto_d

    :goto_b7
    if-eqz v4, :cond_bc

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_bc
    throw v2
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_bd} :catch_be

    :cond_bd
    goto :goto_c4

    :catch_be
    move-exception v2

    const-string v2, "Original photo lookup unavailable; retaining sticker fallback"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_c4
    return v1
.end method

# virtual methods

.method public run()V
    .registers 11

    const-string v0, "Unable to delete temporary sticker export "

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->saveOriginal()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    :cond_9
    nop

    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "FoTokStickerDownload"

    if-eqz v4, :cond_c9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    nop

    nop

    :try_start_22
    invoke-static {v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stripUrlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->download(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->decryptForUrl(Ljava/lang/String;[B)[B

    move-result-object v4

    iget-object v6, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-static {v6, v4}, Ldev/fotok/bridge/FoTokStickerTranscoder;->convert(Landroid/content/Context;[B)Ljava/io/File;

    move-result-object v4
    :try_end_34
    .catchall {:try_start_22 .. :try_end_34} :catchall_72

    :try_start_34
    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerTranscoder;->formatOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v4, v6}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publish(Ljava/io/File;Ljava/lang/String;)V

    iget-object v7, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0421\u0442\u0438\u043a\u0435\u0440 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d \u043a\u0430\u043a ."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_34 .. :try_end_53} :catchall_70

    if-eqz v4, :cond_6f

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_6f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6f
    return-void

    :catchall_70
    move-exception v6

    goto :goto_75

    :catchall_72
    move-exception v4

    move-object v6, v4

    move-object v4, v2

    :goto_75
    nop

    :try_start_76
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Sticker CDN candidate failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8c
    .catchall {:try_start_76 .. :try_end_8c} :catchall_ab

    if-eqz v4, :cond_a8

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_a8

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a8
    move-object v3, v6

    goto/16 :goto_12

    :catchall_ab
    move-exception v1

    if-eqz v4, :cond_c8

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_c8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c8
    throw v1

    :cond_c9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Every sticker candidate failed; source format="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->sourceFormat:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u043b\u0438 \u043f\u0440\u0435\u043e\u0431\u0440\u0430\u0437\u043e\u0432\u0430\u0442\u044c \u0441\u0442\u0438\u043a\u0435\u0440"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
