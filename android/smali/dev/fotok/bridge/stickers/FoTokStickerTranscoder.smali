.class public final Ldev/fotok/bridge/FoTokStickerTranscoder;
.super Ljava/lang/Object;
.source "FoTokStickerTranscoder.java"

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convert(Landroid/content/Context;[B)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "fotok-sticker-export"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 19
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_20

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_20

    .line 20
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unable to create sticker conversion directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_20
    :goto_20
    invoke-static {p1}, Ldev/fotok/bridge/FoTokStickerAnimation;->decode([B)Ldev/fotok/bridge/FoTokStickerAnimation;

    move-result-object v1

    .line 24
    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->frameCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v3, 0x0

    .line 25
    :goto_2d
    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokStickerFormat;->selected(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    .line 26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "sticker-"

    invoke-static {v4, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 27
    nop

    .line 29
    :try_start_4b
    invoke-static {p1, p0}, Ldev/fotok/bridge/FoTokStickerTranscoder;->matchesFormat([BLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 30
    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokStickerTranscoder;->writeBytes(Ljava/io/File;[B)V

    goto :goto_6a

    .line 31
    :cond_55
    if-nez v3, :cond_5b

    .line 32
    invoke-static {v0, v1, p0}, Ldev/fotok/bridge/FoTokStickerTranscoder;->writeStatic(Ljava/io/File;Ldev/fotok/bridge/FoTokStickerAnimation;Ljava/lang/String;)V

    goto :goto_6a

    .line 33
    :cond_5b
    const-string p1, "gif"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_67

    .line 34
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokStickerTranscoder;->writeGif(Ljava/io/File;Ldev/fotok/bridge/FoTokStickerAnimation;)V

    goto :goto_6a

    .line 36
    :cond_67
    invoke-static {v1, v0, p0}, Ldev/fotok/bridge/FoTokVideoEncoder;->write(Ldev/fotok/bridge/FoTokStickerAnimation;Ljava/io/File;Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_4b .. :try_end_6a} :catchall_71

    .line 38
    :goto_6a
    nop

    .line 39
    nop

    .line 41
    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->close()V

    .line 42
    nop

    .line 39
    return-object v0

    .line 41
    :catchall_71
    move-exception p0

    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->close()V

    .line 42
    nop

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 45
    throw p0
.end method

.method public static formatOf(Ljava/io/File;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 50
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 51
    if-ltz v0, :cond_1b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq v0, v1, :cond_1b

    .line 54
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :cond_1b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Sticker export has no file extension"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static matchesFormat([BLjava/lang/String;)Z
    .registers 10

    .line 58
    const-string v0, "gif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x47

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_2b

    .line 59
    array-length p1, p0

    if-lt p1, v2, :cond_29

    aget-byte p1, p0, v6

    if-ne p1, v1, :cond_29

    aget-byte p1, p0, v5

    const/16 v0, 0x49

    if-ne p1, v0, :cond_29

    aget-byte p1, p0, v3

    const/16 v0, 0x46

    if-ne p1, v0, :cond_29

    aget-byte p0, p0, v4

    const/16 p1, 0x38

    if-ne p0, p1, :cond_29

    goto :goto_2a

    :cond_29
    move v5, v6

    :goto_2a
    return v5

    .line 65
    :cond_2b
    const-string v0, "png"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v7, 0xff

    if-eqz v0, :cond_54

    .line 66
    array-length p1, p0

    const/16 v0, 0x8

    if-lt p1, v0, :cond_52

    aget-byte p1, p0, v6

    and-int/2addr p1, v7

    const/16 v0, 0x89

    if-ne p1, v0, :cond_52

    aget-byte p1, p0, v5

    const/16 v0, 0x50

    if-ne p1, v0, :cond_52

    aget-byte p1, p0, v3

    const/16 v0, 0x4e

    if-ne p1, v0, :cond_52

    aget-byte p0, p0, v4

    if-ne p0, v1, :cond_52

    goto :goto_53

    :cond_52
    move v5, v6

    :goto_53
    return v5

    .line 72
    :cond_54
    const-string v0, "jpg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bb

    const-string v0, "jpeg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    goto :goto_bb

    .line 78
    :cond_65
    const-string v0, "mp4"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_90

    .line 79
    array-length p1, p0

    const/16 v0, 0xc

    if-lt p1, v0, :cond_8e

    aget-byte p1, p0, v2

    const/16 v0, 0x66

    if-ne p1, v0, :cond_8e

    const/4 p1, 0x5

    aget-byte p1, p0, p1

    const/16 v0, 0x74

    if-ne p1, v0, :cond_8e

    const/4 p1, 0x6

    aget-byte p1, p0, p1

    const/16 v0, 0x79

    if-ne p1, v0, :cond_8e

    const/4 p1, 0x7

    aget-byte p0, p0, p1

    const/16 p1, 0x70

    if-ne p0, p1, :cond_8e

    goto :goto_8f

    :cond_8e
    move v5, v6

    :goto_8f
    return v5

    .line 85
    :cond_90
    const-string v0, "webm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ba

    .line 86
    array-length p1, p0

    if-lt p1, v2, :cond_b8

    aget-byte p1, p0, v6

    and-int/2addr p1, v7

    const/16 v0, 0x1a

    if-ne p1, v0, :cond_b8

    aget-byte p1, p0, v5

    and-int/2addr p1, v7

    const/16 v0, 0x45

    if-ne p1, v0, :cond_b8

    aget-byte p1, p0, v3

    and-int/2addr p1, v7

    const/16 v0, 0xdf

    if-ne p1, v0, :cond_b8

    aget-byte p0, p0, v4

    and-int/2addr p0, v7

    const/16 p1, 0xa3

    if-ne p0, p1, :cond_b8

    goto :goto_b9

    :cond_b8
    move v5, v6

    :goto_b9
    return v5

    .line 92
    :cond_ba
    return v6

    .line 73
    :cond_bb
    :goto_bb
    array-length p1, p0

    if-lt p1, v4, :cond_d0

    aget-byte p1, p0, v6

    and-int/2addr p1, v7

    if-ne p1, v7, :cond_d0

    aget-byte p1, p0, v5

    and-int/2addr p1, v7

    const/16 v0, 0xd8

    if-ne p1, v0, :cond_d0

    aget-byte p0, p0, v3

    and-int/2addr p0, v7

    if-ne p0, v7, :cond_d0

    goto :goto_d1

    :cond_d0
    move v5, v6

    :goto_d1
    return v5
.end method

.method private static writeBytes(Ljava/io/File;[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 98
    :try_start_6
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 99
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_11

    .line 101
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 102
    nop

    .line 103
    return-void

    .line 101
    :catchall_11
    move-exception p0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 102
    throw p0
.end method

.method private static writeGif(Ljava/io/File;Ldev/fotok/bridge/FoTokStickerAnimation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 108
    :try_start_6
    new-instance p0, Ldev/fotok/bridge/FoTokGifEncoder;

    .line 109
    invoke-virtual {p1}, Ldev/fotok/bridge/FoTokStickerAnimation;->width()I

    move-result v2

    invoke-virtual {p1}, Ldev/fotok/bridge/FoTokStickerAnimation;->height()I

    move-result v3

    invoke-direct {p0, v0, v2, v3}, Ldev/fotok/bridge/FoTokGifEncoder;-><init>(Ljava/io/OutputStream;II)V

    .line 110
    nop

    :goto_14
    invoke-virtual {p1}, Ldev/fotok/bridge/FoTokStickerAnimation;->frameCount()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 111
    invoke-virtual {p1, v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->renderFrame(I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1e
    .catchall {:try_start_6 .. :try_end_1e} :catchall_39

    .line 113
    :try_start_1e
    invoke-virtual {p1, v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->frameDurationMs(I)I

    move-result v3

    invoke-virtual {p0, v2, v3}, Ldev/fotok/bridge/FoTokGifEncoder;->addFrame(Landroid/graphics/Bitmap;I)V
    :try_end_25
    .catchall {:try_start_1e .. :try_end_25} :catchall_2c

    .line 115
    :try_start_25
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 116
    nop

    .line 110
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 115
    :catchall_2c
    move-exception p0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 116
    throw p0

    .line 118
    :cond_31
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokGifEncoder;->finish()V
    :try_end_34
    .catchall {:try_start_25 .. :try_end_34} :catchall_39

    .line 120
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 121
    nop

    .line 122
    return-void

    .line 120
    :catchall_39
    move-exception p0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 121
    throw p0
.end method

.method private static writeStatic(Ljava/io/File;Ldev/fotok/bridge/FoTokStickerAnimation;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldev/fotok/bridge/FoTokStickerAnimation;->renderFrame(I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 127
    nop

    .line 129
    :try_start_6
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 130
    const-string v2, "jpg"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    const-string v2, "jpeg"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    goto :goto_1b

    :cond_19
    move-object p2, p1

    goto :goto_3a

    .line 131
    :cond_1b
    :goto_1b
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_29
    .catchall {:try_start_6 .. :try_end_29} :catchall_67

    .line 132
    :try_start_29
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 133
    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 134
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 135
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 138
    :goto_3a
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_3f
    .catchall {:try_start_29 .. :try_end_3f} :catchall_65

    .line 140
    const/16 p0, 0x64

    :try_start_41
    invoke-virtual {p2, v1, p0, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p0

    if-eqz p0, :cond_58

    .line 143
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_4a
    .catchall {:try_start_41 .. :try_end_4a} :catchall_60

    .line 145
    :try_start_4a
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_65

    .line 146
    nop

    .line 148
    if-eq p2, p1, :cond_53

    .line 149
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 151
    :cond_53
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 152
    nop

    .line 153
    return-void

    .line 141
    :cond_58
    :try_start_58
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Android failed to encode the static sticker"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_60
    .catchall {:try_start_58 .. :try_end_60} :catchall_60

    .line 145
    :catchall_60
    move-exception p0

    :try_start_61
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 146
    throw p0
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_65

    .line 148
    :catchall_65
    move-exception p0

    goto :goto_69

    :catchall_67
    move-exception p0

    move-object p2, p1

    :goto_69
    if-eq p2, p1, :cond_6e

    .line 149
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 151
    :cond_6e
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 152
    throw p0
.end method
