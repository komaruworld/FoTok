.class final Ldev/fotok/bridge/FoTokMediaDownloadTask;
.super Ljava/lang/Object;
.source "FoTokMediaDownloadTask.java"

.implements Ljava/lang/Runnable;

.field private static final TAG:Ljava/lang/String; = "FoTokMedia"

.field private final avatar:Z

.field private final audio:Z

.field private final context:Landroid/content/Context;

.field private final image:Z

.field private final variant:Ldev/fotok/bridge/FoTokMediaVariant;

.method constructor <init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->avatar:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;ZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    iput-boolean p4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->avatar:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;ZZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    iput-boolean p4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    iput-boolean p5, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->avatar:Z

    return-void
.end method

.method private static closeQuietly(Ljava/lang/AutoCloseable;)V
    .registers 1

    if-nez p0, :cond_3

    return-void

    :cond_3
    :try_start_3
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception p0

    :goto_8
    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x4000

    new-array v0, v0, [B

    const/4 v2, 0x0

    :cond_4
    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_11

    if-lez v1, :cond_4

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    const/4 v2, 0x1

    goto :goto_4

    :cond_11
    return v2
.end method

.method private deleteQuietly(Landroid/net/Uri;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception p1

    :goto_c
    return-void
.end method

.method private static extension(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "image/png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :check_webp

    const-string p0, ".png"

    return-object p0

    :check_webp
    const-string v0, "image/webp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :check_gif

    const-string p0, ".webp"

    return-object p0

    :check_gif
    const-string v0, "image/gif"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :check_jpeg

    const-string p0, ".gif"

    return-object p0

    :check_jpeg
    if-eqz p0, :check_audio

    const-string v0, "image/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :check_audio

    const-string p0, ".jpg"

    return-object p0

    :check_audio
    const-string v0, "audio/mpeg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :check_other_audio

    const-string p0, ".mp3"

    return-object p0

    :check_other_audio
    if-eqz p0, :video

    const-string v0, "audio/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :video

    const-string p0, ".m4a"

    return-object p0

    :video
    const-string p0, ".mp4"

    return-object p0
.end method

.method private static rejectedContentType(Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :accepted

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "text/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :rejected

    const-string v0, "json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :rejected

    const-string v0, "xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :rejected

    const-string v0, "html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :accepted

    :rejected
    const/4 v0, 0x1

    return v0

    :accepted
    const/4 v0, 0x0

    return v0
.end method

.method private insertDestination(Ljava/lang/String;)Landroid/net/Uri;
    .registers 5

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    iget-object v2, v2, Ldev/fotok/bridge/FoTokMediaVariant;->fileBaseName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->extension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "mime_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt p1, v1, :cond_47

    nop

    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    if-eqz p1, :check_audio_path

    const-string p1, "Pictures/FoTok"

    goto :set_relative_path

    :check_audio_path
    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    if-eqz p1, :video_path

    const-string p1, "Music/FoTok"

    goto :set_relative_path

    :video_path
    const-string p1, "Movies/FoTok"

    :set_relative_path
    const-string v1, "relative_path"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "is_pending"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_47
    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    if-eqz p1, :check_audio_collection

    sget-object p1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :insert_media

    :check_audio_collection
    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    if-eqz p1, :video_collection

    sget-object p1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :insert_media

    :video_collection
    sget-object p1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    :insert_media
    iget-object v1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private publish(Landroid/net/Uri;)V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_7

    return-void

    :cond_7
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_pending"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private resolveMimeType(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    if-eqz v1, :resolve_audio

    if-eqz p1, :fallback_image

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fallback_image

    const/16 v0, 0x3b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :trim_image_mime

    return-object p1

    :trim_image_mime
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :fallback_image
    const-string p1, "image/jpeg"

    return-object p1

    :resolve_audio
    if-eqz v0, :resolve_video

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "audio/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/16 v0, 0x3b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1b

    goto :goto_20

    :cond_1b
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :goto_20
    return-object p1

    :cond_21
    const-string p1, "audio/mp4"

    return-object p1

    :resolve_video
    const-string p1, "video/mp4"

    return-object p1
.end method

.method public run()V
    .registers 10

    nop

    iget-object v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    iget-object v0, v0, Ldev/fotok/bridge/FoTokMediaVariant;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    nop

    nop

    nop

    nop

    :try_start_1b
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_d7

    const/16 v3, 0x4e20

    :try_start_28
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v3, "User-Agent"

    const-string v4, "TikTok Android"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Referer"

    const-string v4, "https://www.tiktok.com/"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-lt v3, v4, :cond_b8

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_b8

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->rejectedContentType(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :valid_content_type

    new-instance v4, Ljava/io/IOException;

    const-string v5, "Media request returned non-media content"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    :valid_content_type

    invoke-direct {p0, v3}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->resolveMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    if-nez v4, :default_destination

    iget-object v4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    iget-object v5, v5, Ldev/fotok/bridge/FoTokMediaVariant;->fileBaseName:Ljava/lang/String;

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->extension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v2, v5, v6, v3}, Ldev/fotok/bridge/FoTokDownloadFolder;->saveMedia(Landroid/content/Context;Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :default_destination

    const/4 v3, 0x0

    goto/16 :media_saved

    :default_destination
    invoke-direct {p0, v3}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->insertDestination(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3
    :try_end_58
    .catchall {:try_start_28 .. :try_end_58} :catchall_d1

    if-eqz v3, :cond_b0

    :try_start_5a
    iget-object v4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_64
    .catchall {:try_start_5a .. :try_end_64} :catchall_a9

    :try_start_64
    const-string v6, "w"

    invoke-virtual {v4, v3, v6}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v4
    :try_end_6a
    .catchall {:try_start_64 .. :try_end_6a} :catchall_a1

    if-eqz v4, :cond_99

    :try_start_6c
    invoke-static {v5, v4}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Z

    move-result v6

    if-nez v6, :copied_media

    new-instance v6, Ljava/io/IOException;

    const-string v7, "Media response is empty"

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v6

    :copied_media

    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->closeQuietly(Ljava/lang/AutoCloseable;)V
    :try_end_75
    .catchall {:try_start_6c .. :try_end_75} :catchall_91

    nop

    :try_start_76
    invoke-static {v5}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->closeQuietly(Ljava/lang/AutoCloseable;)V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_a1

    nop

    :try_start_7a
    invoke-direct {p0, v3}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->publish(Landroid/net/Uri;)V

    :media_saved
    iget-object v4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    iget-boolean v5, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    if-eqz v5, :check_audio_success

    iget-boolean v5, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->avatar:Z

    if-eqz v5, :story_success

    const-string v5, "\u0410\u0432\u0430\u0442\u0430\u0440\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430"

    goto :show_success

    :story_success
    const-string v5, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0441\u043a\u0430\u0447\u0430\u043d\u0430"

    goto :show_success

    :check_audio_success
    iget-boolean v5, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    if-eqz v5, :video_success

    const-string v5, "\u0417\u0432\u0443\u043a \u0441\u043a\u0430\u0447\u0430\u043d"

    goto :show_success

    :video_success
    const-string v5, "\u0412\u0438\u0434\u0435\u043e \u0441\u043a\u0430\u0447\u0430\u043d\u043e"

    :show_success
    invoke-static {v4, v5}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_8b
    .catchall {:try_start_7a .. :try_end_8b} :catchall_a9

    if-eqz v2, :cond_90

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_90
    return-void

    :catchall_91
    move-exception v6

    move-object v8, v3

    move-object v3, v2

    move-object v2, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v8

    goto :goto_dc

    :cond_99
    :try_start_99
    new-instance v6, Ljava/io/IOException;

    const-string v7, "MediaStore output stream is null"

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v6
    :try_end_a1
    .catchall {:try_start_99 .. :try_end_a1} :catchall_91

    :catchall_a1
    move-exception v4

    move-object v6, v3

    move-object v3, v2

    move-object v2, v4

    move-object v4, v6

    move-object v6, v5

    move-object v5, v1

    goto :goto_dc

    :catchall_a9
    move-exception v4

    move-object v5, v3

    move-object v3, v2

    move-object v2, v4

    move-object v4, v5

    move-object v5, v1

    goto :goto_db

    :cond_b0
    :try_start_b0
    new-instance v4, Ljava/io/IOException;

    const-string v5, "MediaStore insert returned null"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_b8
    .catchall {:try_start_b0 .. :try_end_b8} :catchall_a9

    :cond_b8
    :try_start_b8
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Media request failed with HTTP "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_d1
    .catchall {:try_start_b8 .. :try_end_d1} :catchall_d1

    :catchall_d1
    move-exception v3

    move-object v4, v3

    move-object v3, v2

    move-object v2, v4

    move-object v4, v1

    goto :goto_da

    :catchall_d7
    move-exception v2

    move-object v3, v1

    move-object v4, v3

    :goto_da
    move-object v5, v4

    :goto_db
    move-object v6, v5

    :goto_dc
    nop

    :try_start_dd
    invoke-static {v5}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->closeQuietly(Ljava/lang/AutoCloseable;)V

    invoke-static {v6}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->closeQuietly(Ljava/lang/AutoCloseable;)V

    if-eqz v4, :cond_e8

    invoke-direct {p0, v4}, Ldev/fotok/bridge/FoTokMediaDownloadTask;->deleteQuietly(Landroid/net/Uri;)V
    :try_end_e8
    .catchall {:try_start_dd .. :try_end_e8} :catchall_ef

    :cond_e8
    if-eqz v3, :cond_ed

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_ed
    instance-of v4, v2, Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable;

    if-eqz v4, :try_next_url

    iget-object v4, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    invoke-static {v4}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V

    return-void

    :try_next_url
    goto/16 :goto_b

    :catchall_ef
    move-exception v0

    if-eqz v3, :cond_f5

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_f5
    throw v0

    :cond_f6
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    if-eqz v0, :check_audio_log

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->avatar:Z

    if-eqz v0, :image_failure_log

    const-string v0, "Avatar download failed"

    goto :write_failure_log

    :image_failure_log
    const-string v0, "Image download failed"

    goto :write_failure_log

    :check_audio_log
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    if-eqz v0, :video_failure_log

    const-string v0, "Audio download failed"

    goto :write_failure_log

    :video_failure_log
    const-string v0, "Video download failed"

    :write_failure_log
    const-string v1, "FoTokMedia"

    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->context:Landroid/content/Context;

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->image:Z

    if-eqz v1, :check_audio_failure

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->avatar:Z

    if-eqz v1, :story_failure

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0443"

    goto :show_failure

    :story_failure
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0441\u0442\u043e\u0440\u0438\u044e"

    goto :show_failure

    :check_audio_failure
    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokMediaDownloadTask;->audio:Z

    if-eqz v1, :video_failure

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0437\u0432\u0443\u043a"

    goto :show_failure

    :video_failure
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0432\u0438\u0434\u0435\u043e"

    :show_failure
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
