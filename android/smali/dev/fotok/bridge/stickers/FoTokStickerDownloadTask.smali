.class public final Ldev/fotok/bridge/FoTokStickerDownloadTask;
.super Ljava/lang/Object;
.source "FoTokStickerDownloadTask.java"

# interfaces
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

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->urls:Ljava/util/List;

    .line 40
    iput-object p3, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->id:Ljava/lang/String;

    .line 41
    iput-object p4, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->sourceFormat:Ljava/lang/String;

    .line 42
    invoke-static {p2}, Ldev/fotok/bridge/FoTokStickerOriginal;->snapshot(Ljava/util/List;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->original:[Ljava/lang/String;

    .line 43
    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 141
    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_10

    .line 142
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4

    .line 144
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

    .line 268
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 269
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 271
    :try_start_b
    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 272
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_1f

    .line 275
    :try_start_11
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_1a

    .line 277
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 278
    nop

    .line 279
    nop

    .line 280
    return-void

    .line 277
    :catchall_1a
    move-exception p1

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 278
    throw p1

    .line 274
    :catchall_1f
    move-exception p1

    .line 275
    :try_start_20
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_28

    .line 277
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 278
    nop

    .line 279
    throw p1

    .line 277
    :catchall_28
    move-exception p1

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 278
    throw p1
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    nop

    .line 148
    nop

    .line 150
    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_82

    .line 151
    const/16 v1, 0x3a98

    :try_start_10
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 152
    const/16 v1, 0x4e20

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 153
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 154
    const-string v1, "User-Agent"

    const-string v2, "TikTok"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 156
    const/16 v2, 0xc8

    if-lt v1, v2, :cond_67

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_67

    .line 159
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 160
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 161
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 163
    const/4 v3, 0x0

    move v4, v3

    .line 164
    :goto_3e
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_56

    .line 165
    add-int/2addr v4, v5

    .line 166
    const/high16 v6, 0x2000000

    if-gt v4, v6, :cond_4e

    .line 169
    invoke-virtual {v1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_3e

    .line 167
    :cond_4e
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Sticker exceeds the 32 MiB safety limit"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 171
    :cond_56
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_5a
    .catchall {:try_start_10 .. :try_end_5a} :catchall_80

    .line 173
    if-eqz v0, :cond_61

    .line 175
    :try_start_5c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    .line 178
    goto :goto_61

    .line 176
    :catchall_60
    move-exception v0

    .line 180
    :cond_61
    :goto_61
    if-eqz p0, :cond_66

    .line 181
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 171
    :cond_66
    return-object v1

    .line 157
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

    .line 173
    :catchall_80
    move-exception v1

    goto :goto_84

    :catchall_82
    move-exception v1

    move-object p0, v0

    :goto_84
    if-eqz v0, :cond_8b

    .line 175
    :try_start_86
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8a

    .line 178
    goto :goto_8b

    .line 176
    :catchall_8a
    move-exception v0

    .line 180
    :cond_8b
    :goto_8b
    if-eqz p0, :cond_90

    .line 181
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 183
    :cond_90
    throw v1
.end method

.method private static originalFormat(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 120
    const-string v0, "image/jpeg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 121
    const-string p0, "jpg"

    return-object p0

    .line 123
    :cond_b
    const-string v0, "image/png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 124
    const-string p0, "png"

    return-object p0

    .line 126
    :cond_16
    const-string v0, "image/webp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 127
    const-string p0, "webp"

    return-object p0

    .line 129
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

    .line 132
    :cond_32
    const-string v0, "image/avif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    .line 133
    const-string p0, "avif"

    return-object p0

    .line 135
    :cond_3d
    const/4 p0, 0x0

    return-object p0

    .line 130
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

    .line 187
    invoke-static {p2}, Ldev/fotok/bridge/FoTokStickerFormat;->mimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-direct {p0, p1, p2, v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publish(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    return-void
.end method

.method private publish(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok_sticker_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->id:Ljava/lang/String;

    .line 193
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

    .line 194
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    const-string v1, "fotok.download.sticker_folder"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 195
    if-eqz v0, :cond_57

    .line 196
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 197
    :try_start_44
    iget-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-static {p1, v0, p4, p3, p2}, Ldev/fotok/bridge/FoTokDownloadFolder;->save(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_49
    .catchall {:try_start_44 .. :try_end_49} :catchall_4d

    .line 198
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 196
    goto :goto_64

    :catchall_4d
    move-exception p1

    :try_start_4e
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_56

    :catchall_52
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_56
    throw p1

    .line 199
    :cond_57
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_61

    .line 200
    invoke-direct {p0, p1, p4, p3, p2}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publishWithMediaStore(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_64

    .line 202
    :cond_61
    invoke-direct {p0, p1, p4, p3, p2}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publishLegacy(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    :goto_64
    return-void
.end method

.method private publishLegacy(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    invoke-static {p4}, Ldev/fotok/bridge/FoTokStickerFormat;->isVideo(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_9

    .line 210
    sget-object p4, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    goto :goto_b

    .line 211
    :cond_9
    sget-object p4, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 212
    :goto_b
    new-instance v0, Ljava/io/File;

    .line 213
    invoke-static {p4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p4

    const-string v1, "FoTok/Stickers"

    invoke-direct {v0, p4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 214
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p4

    if-nez p4, :cond_2b

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p4

    if-eqz p4, :cond_23

    goto :goto_2b

    .line 215
    :cond_23
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unable to create the sticker gallery directory"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 217
    :cond_2b
    :goto_2b
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    invoke-static {p1, p4}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 219
    iget-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    .line 220
    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    .line 219
    const/4 p4, 0x0

    invoke-static {p1, p2, p3, p4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 221
    return-void
.end method

.method private publishWithMediaStore(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 226
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    const-string p2, "mime_type"

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    const-string p2, "relative_path"

    invoke-static {p4}, Ldev/fotok/bridge/FoTokStickerFormat;->relativeDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "is_pending"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 231
    iget-object p2, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    .line 232
    invoke-static {p4}, Ldev/fotok/bridge/FoTokStickerFormat;->mediaCollection(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    invoke-virtual {p2, p4, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p4

    .line 233
    if-eqz p4, :cond_90

    .line 236
    nop

    .line 238
    const/4 v0, 0x0

    :try_start_34
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 239
    const-string p1, "w"

    invoke-virtual {p2, p4, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_3f
    .catchall {:try_start_34 .. :try_end_3f} :catchall_8b

    .line 240
    if-eqz p1, :cond_80

    .line 245
    :try_start_41
    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 246
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_72

    .line 249
    :try_start_47
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_6d

    .line 251
    :try_start_4a
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 252
    nop

    .line 253
    nop

    .line 254
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 255
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, p3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 256
    invoke-virtual {p2, p4, p1, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_65

    .line 259
    nop

    .line 261
    nop

    .line 265
    return-void

    .line 257
    :cond_65
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore did not publish the sticker"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 251
    :catchall_6d
    move-exception p3

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 252
    :goto_71
    throw p3
    :try_end_72
    .catchall {:try_start_4a .. :try_end_72} :catchall_8b

    .line 248
    :catchall_72
    move-exception p3

    .line 249
    :try_start_73
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_7b

    .line 251
    :try_start_76
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 252
    nop

    .line 253
    throw p3

    .line 251
    :catchall_7b
    move-exception p3

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    goto :goto_71

    .line 241
    :cond_80
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 242
    new-instance p1, Ljava/io/IOException;

    const-string p3, "MediaStore output stream returned null"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_8b
    .catchall {:try_start_76 .. :try_end_8b} :catchall_8b

    .line 261
    :catchall_8b
    move-exception p1

    .line 262
    invoke-virtual {p2, p4, v0, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 264
    throw p1

    .line 234
    :cond_90
    new-instance p1, Ljava/io/IOException;

    const-string p2, "MediaStore insert returned null"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static sanitizeId(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 283
    const-string v0, "sticker"

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_28

    .line 286
    :cond_b
    const-string v1, "[^A-Za-z0-9_-]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 287
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 288
    return-object v0

    .line 290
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

    .line 284
    :cond_28
    :goto_28
    return-object v0
.end method

.method private saveOriginal()Z
    .registers 15

    .line 80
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

    if-eqz v3, :cond_ca

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_19} :catch_cb

    .line 81
    nop

    .line 83
    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_1c
    invoke-static {v3}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->download(Ljava/lang/String;)[B

    move-result-object v3

    .line 84
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 85
    iput-boolean v4, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 86
    array-length v7, v3

    invoke-static {v3, v1, v7, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 87
    iget-object v7, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    invoke-static {v7}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->originalFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 88
    if-eqz v7, :cond_a6

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v8, :cond_a6

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v8, :cond_3c

    goto :goto_a6

    .line 91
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

    .line 92
    iget v10, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-long v10, v10

    iget v12, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-long v12, v12

    mul-long/2addr v10, v12

    cmp-long v8, v10, v8

    if-gez v8, :cond_5d

    .line 108
    goto :goto_a6

    .line 95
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

    move-result-object v5

    .line 96
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_81
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_1c .. :try_end_81} :catch_b7
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_81} :catch_aa
    .catchall {:try_start_1c .. :try_end_81} :catchall_a8

    .line 97
    :try_start_81
    invoke-virtual {v8, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_9c

    .line 98
    :try_start_84
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 99
    iget-object v3, v6, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    const-string v6, "original_"

    invoke-direct {p0, v5, v7, v3, v6}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publish(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget-object v3, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    const-string v6, "\u0424\u043e\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e"

    invoke-static {v3, v6}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_95
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_84 .. :try_end_95} :catch_b7
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_95} :catch_aa
    .catchall {:try_start_84 .. :try_end_95} :catchall_a8

    .line 101
    nop

    .line 108
    if-eqz v5, :cond_9b

    .line 109
    :try_start_98
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_9b} :catch_cb

    .line 101
    :cond_9b
    return v4

    .line 96
    :catchall_9c
    move-exception v3

    :try_start_9d
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_a1

    goto :goto_a5

    :catchall_a1
    move-exception v6

    :try_start_a2
    invoke-virtual {v3, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a5
    throw v3
    :try_end_a6
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_a2 .. :try_end_a6} :catch_b7
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a6} :catch_aa
    .catchall {:try_start_a2 .. :try_end_a6} :catchall_a8

    .line 108
    :cond_a6
    :goto_a6
    goto/16 :goto_d

    :catchall_a8
    move-exception v2

    goto :goto_c4

    .line 105
    :catch_aa
    move-exception v3

    .line 106
    :try_start_ab
    const-string v3, "Original photo unavailable; retaining sticker fallback"

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b0
    .catchall {:try_start_ab .. :try_end_b0} :catchall_a8

    .line 108
    if-eqz v5, :cond_b5

    .line 109
    :try_start_b2
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_b5} :catch_cb

    .line 112
    :cond_b5
    goto/16 :goto_d

    .line 102
    :catch_b7
    move-exception v2

    .line 103
    :try_start_b8
    iget-object v2, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V
    :try_end_bd
    .catchall {:try_start_b8 .. :try_end_bd} :catchall_a8

    .line 104
    nop

    .line 108
    if-eqz v5, :cond_c3

    .line 109
    :try_start_c0
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 104
    :cond_c3
    return v4

    .line 108
    :goto_c4
    if-eqz v5, :cond_c9

    .line 109
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 111
    :cond_c9
    throw v2
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_ca} :catch_cb

    .line 115
    :cond_ca
    goto :goto_d1

    .line 113
    :catch_cb
    move-exception v2

    .line 114
    const-string v2, "Original photo lookup unavailable; retaining sticker fallback"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :goto_d1
    return v1
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 47
    const-string v0, "Unable to delete temporary sticker export "

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->saveOriginal()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 48
    return-void

    .line 50
    :cond_9
    nop

    .line 51
    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->urls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "FoTokStickerDownload"

    if-eqz v4, :cond_f2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 52
    nop

    .line 54
    nop

    .line 56
    :try_start_22
    invoke-static {v3}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stripUrlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->download(Ljava/lang/String;)[B

    move-result-object v4

    .line 55
    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokPhotoDownloader;->decryptForUrl(Ljava/lang/String;[B)[B

    move-result-object v4

    .line 57
    iget-object v6, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-static {v6, v4}, Ldev/fotok/bridge/FoTokStickerTranscoder;->convert(Landroid/content/Context;[B)Ljava/io/File;

    move-result-object v4
    :try_end_34
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_22 .. :try_end_34} :catch_b0
    .catchall {:try_start_22 .. :try_end_34} :catchall_75

    .line 58
    :try_start_34
    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerTranscoder;->formatOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    .line 59
    invoke-direct {p0, v4, v6}, Ldev/fotok/bridge/FoTokStickerDownloadTask;->publish(Ljava/io/File;Ljava/lang/String;)V

    .line 60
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
    .catch Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable; {:try_start_34 .. :try_end_53} :catch_72
    .catchall {:try_start_34 .. :try_end_53} :catchall_70

    .line 69
    if-eqz v4, :cond_6f

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_6f

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    :cond_6f
    return-void

    .line 65
    :catchall_70
    move-exception v6

    goto :goto_78

    .line 62
    :catch_72
    move-exception v1

    move-object v2, v4

    goto :goto_b1

    .line 65
    :catchall_75
    move-exception v4

    move-object v6, v4

    move-object v4, v2

    .line 66
    :goto_78
    nop

    .line 67
    :try_start_79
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
    :try_end_8f
    .catchall {:try_start_79 .. :try_end_8f} :catchall_ae

    .line 69
    if-eqz v4, :cond_ab

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_ab

    .line 70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :cond_ab
    move-object v3, v6

    goto/16 :goto_12

    .line 69
    :catchall_ae
    move-exception v1

    goto :goto_d5

    .line 62
    :catch_b0
    move-exception v1

    .line 63
    :goto_b1
    :try_start_b1
    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V
    :try_end_b6
    .catchall {:try_start_b1 .. :try_end_b6} :catchall_d3

    .line 69
    if-eqz v2, :cond_d2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_d2

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :cond_d2
    return-void

    .line 69
    :catchall_d3
    move-exception v1

    move-object v4, v2

    :goto_d5
    if-eqz v4, :cond_f1

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_f1

    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_f1
    throw v1

    .line 74
    :cond_f2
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

    .line 75
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadTask;->context:Landroid/content/Context;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u043b\u0438 \u043f\u0440\u0435\u043e\u0431\u0440\u0430\u0437\u043e\u0432\u0430\u0442\u044c \u0441\u0442\u0438\u043a\u0435\u0440"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 76
    return-void
.end method
