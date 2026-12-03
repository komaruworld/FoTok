.class final Ldev/fotok/bridge/FoTokStickerAnimation;
.super Ljava/lang/Object;
.source "FoTokStickerAnimation.java"

.implements Ljava/lang/AutoCloseable;

.field private static final DEFAULT_FRAME_DURATION_MS:I = 0x64

.field private static final MAX_DIMENSION:I = 0x800

.field private static final MAX_FRAMES:I = 0x258

.field private final canvas:Landroid/graphics/Canvas;

.field private final canvasBitmap:Landroid/graphics/Bitmap;

.field private final disposeImage:Ljava/lang/reflect/Method;

.field private final durations:[I

.field private final getFrame:Ljava/lang/reflect/Method;

.field private final gif:Z

.field private final image:Ljava/lang/Object;

.field private final paint:Landroid/graphics/Paint;

.field private final staticBitmap:Landroid/graphics/Bitmap;

.method private constructor <init>(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;ZII[ILandroid/graphics/Bitmap;)V
    .registers 9

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->image:Ljava/lang/Object;

    .line 39
    iput-object p2, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->getFrame:Ljava/lang/reflect/Method;

    .line 40
    iput-object p3, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->disposeImage:Ljava/lang/reflect/Method;

    .line 41
    iput-boolean p4, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->gif:Z

    .line 42
    iput-object p7, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->durations:[I

    .line 43
    iput-object p8, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->staticBitmap:Landroid/graphics/Bitmap;

    .line 44
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p5, p6, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    .line 45
    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvas:Landroid/graphics/Canvas;

    .line 46
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->paint:Landroid/graphics/Paint;

    .line 47
    return-void
.end method

.method private clearCanvas()V
    .registers 4

    .line 225
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvas:Landroid/graphics/Canvas;

    const/4 v1, 0x0

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 226
    return-void
.end method

.method private clearRect(Landroid/graphics/Rect;)V
    .registers 5

    .line 229
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 230
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 231
    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 232
    return-void
.end method

.method public static decode([B)Ldev/fotok/bridge/FoTokStickerAnimation;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    move-object/from16 v1, p0

    invoke-static {v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->isGif([B)Z

    move-result v6

    .line 52
    if-eqz v6, :cond_b

    .line 53
    const-string v0, "com.facebook.animated.gif.GifImage"

    goto :goto_d

    .line 54
    :cond_b
    const-string v0, "com.facebook.animated.webp.WebPImage"

    .line 55
    :goto_d
    if-eqz v6, :cond_12

    const-string v2, "createFromByteArray"

    goto :goto_14

    :cond_12
    const-string v2, "create"

    .line 57
    :goto_14
    const/4 v11, 0x1

    const/4 v12, 0x0

    :try_start_16
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 58
    new-array v3, v11, [Ljava/lang/Class;

    const-class v4, [B

    aput-object v4, v3, v12

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 59
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 60
    const-string v2, "getWidth"

    new-array v4, v12, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v12, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v7

    .line 61
    const-string v2, "getHeight"

    new-array v4, v12, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v12, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v8

    .line 62
    const-string v2, "getFrameCount"

    new-array v4, v12, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v12, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v2

    .line 63
    invoke-static {v7, v8, v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->validateDimensions(III)V

    .line 64
    const-string v4, "getFrameDurations"

    new-array v5, v12, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v12, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 65
    new-instance v5, Ldev/fotok/bridge/FoTokStickerAnimation;

    const-string v9, "getFrame"

    new-array v10, v11, [Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v10, v12

    .line 67
    invoke-virtual {v0, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    const-string v10, "dispose"

    new-array v13, v12, [Ljava/lang/Class;

    .line 68
    invoke-virtual {v0, v10, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 72
    invoke-static {v4, v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->normalizeDurations([II)[I

    move-result-object v2

    const/4 v10, 0x0

    move-object v4, v9

    move-object v9, v2

    move-object v2, v5

    move-object v5, v0

    invoke-direct/range {v2 .. v10}, Ldev/fotok/bridge/FoTokStickerAnimation;-><init>(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;ZII[ILandroid/graphics/Bitmap;)V
    :try_end_98
    .catchall {:try_start_16 .. :try_end_98} :catchall_99

    .line 65
    return-object v2

    .line 74
    :catchall_99
    move-exception v0

    .line 75
    array-length v2, v1

    invoke-static {v1, v12, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v21

    .line 76
    if-eqz v21, :cond_c6

    .line 79
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1, v11}, Ldev/fotok/bridge/FoTokStickerAnimation;->validateDimensions(III)V

    .line 80
    new-instance v13, Ldev/fotok/bridge/FoTokStickerAnimation;

    .line 85
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v18

    .line 86
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v19

    const/16 v0, 0x3e8

    filled-new-array {v0}, [I

    move-result-object v20

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v13 .. v21}, Ldev/fotok/bridge/FoTokStickerAnimation;-><init>(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;ZII[ILandroid/graphics/Bitmap;)V

    .line 80
    return-object v13

    .line 77
    :cond_c6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported sticker image"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static integer(Ljava/lang/Object;)I
    .registers 1

    .line 186
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static isGif([B)Z
    .registers 5

    .line 190
    array-length v0, p0

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-lt v0, v1, :cond_21

    aget-byte v0, p0, v2

    const/16 v1, 0x47

    if-ne v0, v1, :cond_21

    const/4 v0, 0x1

    aget-byte v1, p0, v0

    const/16 v3, 0x49

    if-ne v1, v3, :cond_21

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    const/16 v3, 0x46

    if-ne v1, v3, :cond_21

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    const/16 v1, 0x38

    if-ne p0, v1, :cond_21

    move v2, v0

    :cond_21
    return v2
.end method

.method private static normalizeDurations([II)[I
    .registers 6

    .line 198
    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    .line 199
    const/16 p0, 0x3e8

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 201
    :cond_a
    new-array v0, p1, [I

    .line 202
    const/4 v1, 0x0

    :goto_d
    if-ge v1, p1, :cond_2a

    .line 204
    if-eqz p0, :cond_17

    array-length v2, p0

    if-ge v1, v2, :cond_17

    .line 205
    aget v2, p0, v1

    goto :goto_19

    .line 206
    :cond_17
    const/16 v2, 0x64

    .line 207
    :goto_19
    const/16 v3, 0x2710

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, 0x14

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v0, v1

    .line 202
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 209
    :cond_2a
    return-object v0
.end method

.method private static validateDimensions(III)V
    .registers 6

    .line 213
    if-lez p0, :cond_11

    if-lez p1, :cond_11

    const/16 v0, 0x800

    if-gt p0, v0, :cond_11

    if-gt p1, v0, :cond_11

    if-lez p2, :cond_11

    const/16 v0, 0x258

    if-gt p2, v0, :cond_11

    .line 222
    return-void

    .line 219
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsafe sticker dimensions: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", frames="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .registers 4

    .line 172
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 173
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->staticBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_e

    .line 174
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->staticBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 176
    :cond_e
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->image:Ljava/lang/Object;

    if-eqz v0, :cond_22

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->disposeImage:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_22

    .line 178
    :try_start_16
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->disposeImage:Ljava/lang/reflect/Method;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->image:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_21

    .line 181
    goto :goto_22

    .line 179
    :catchall_21
    move-exception v0

    .line 183
    :cond_22
    :goto_22
    return-void
.end method

.method public frameCount()I
    .registers 2

    .line 93
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->durations:[I

    array-length v0, v0

    return v0
.end method

.method public frameDurationMs(I)I
    .registers 3

    .line 97
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->durations:[I

    aget p1, v0, p1

    return p1
.end method

.method public height()I
    .registers 2

    .line 101
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    return v0
.end method

.method public renderFrame(I)Landroid/graphics/Bitmap;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 105
    move-object/from16 v1, p0

    iget-object v0, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->staticBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1d

    .line 106
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->clearCanvas()V

    .line 107
    iget-object v0, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->canvas:Landroid/graphics/Canvas;

    iget-object v4, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->staticBitmap:Landroid/graphics/Bitmap;

    iget-object v5, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4, v2, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 108
    iget-object v0, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 111
    :cond_1d
    iget-object v0, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->getFrame:Ljava/lang/reflect/Method;

    iget-object v4, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->image:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 112
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 113
    const-string v5, "dispose"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 114
    nop

    .line 116
    const/4 v6, 0x0

    :try_start_3b
    const-string v7, "getWidth"

    new-array v8, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v4, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v7

    .line 117
    const-string v8, "getHeight"

    new-array v9, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v8, v4, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v8

    .line 118
    const-string v9, "getXOffset"

    new-array v10, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v3, [Ljava/lang/Object;

    invoke-virtual {v9, v4, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v9

    .line 119
    const-string v10, "getYOffset"

    new-array v11, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    new-array v11, v3, [Ljava/lang/Object;

    invoke-virtual {v10, v4, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v10

    .line 120
    new-instance v11, Landroid/graphics/Rect;

    add-int v12, v9, v7

    add-int v13, v10, v8

    invoke-direct {v11, v9, v10, v12, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 123
    nop

    .line 124
    nop

    .line 125
    nop

    .line 126
    iget-boolean v12, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->gif:Z
    :try_end_91
    .catchall {:try_start_3b .. :try_end_91} :catchall_150

    const-string v13, "LIZ"

    const/4 v14, 0x3

    if-eqz v12, :cond_b4

    .line 127
    :try_start_96
    new-array v12, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v13, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    new-array v13, v3, [Ljava/lang/Object;

    invoke-virtual {v12, v4, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Ldev/fotok/bridge/FoTokStickerAnimation;->integer(Ljava/lang/Object;)I

    move-result v12

    .line 128
    if-ne v12, v14, :cond_b2

    .line 129
    iget-object v13, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v13, v15, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v6

    move v13, v3

    goto :goto_e0

    .line 128
    :cond_b2
    move v13, v3

    goto :goto_e0

    .line 132
    :cond_b4
    new-array v12, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v13, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    new-array v13, v3, [Ljava/lang/Object;

    invoke-virtual {v12, v4, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 133
    const-string v13, "LIZIZ"

    new-array v15, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v13, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    new-array v15, v3, [Ljava/lang/Object;

    invoke-virtual {v13, v4, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    .line 134
    if-nez v12, :cond_df

    .line 135
    invoke-direct {v1, v11}, Ldev/fotok/bridge/FoTokStickerAnimation;->clearRect(Landroid/graphics/Rect;)V

    .line 139
    :cond_df
    move v12, v3

    :goto_e0
    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 140
    invoke-static {v7, v8, v15}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v15
    :try_end_e6
    .catchall {:try_start_96 .. :try_end_e6} :catchall_150

    .line 142
    :try_start_e6
    const-string v2, "renderFrame"

    move/from16 v16, v3

    new-array v3, v14, [Ljava/lang/Class;

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v17, v3, v16

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v18, 0x1

    aput-object v17, v3, v18

    const-class v17, Landroid/graphics/Bitmap;

    const/4 v14, 0x2

    aput-object v17, v3, v14

    .line 143
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 144
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3, v15}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    iget-object v0, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->canvas:Landroid/graphics/Canvas;

    int-to-float v2, v9

    int-to-float v3, v10

    iget-object v7, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v15, v2, v3, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_117
    .catchall {:try_start_e6 .. :try_end_117} :catchall_14b

    .line 147
    :try_start_117
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 148
    nop

    .line 150
    iget-object v0, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v3, v16

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 151
    if-nez v13, :cond_13b

    if-ne v12, v14, :cond_12a

    goto :goto_13b

    .line 153
    :cond_12a
    const/4 v2, 0x3

    if-ne v12, v2, :cond_13e

    if-eqz v6, :cond_13e

    .line 154
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokStickerAnimation;->clearCanvas()V

    .line 155
    iget-object v2, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->canvas:Landroid/graphics/Canvas;

    iget-object v3, v1, Ldev/fotok/bridge/FoTokStickerAnimation;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7, v7, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_13e

    .line 152
    :cond_13b
    :goto_13b
    invoke-direct {v1, v11}, Ldev/fotok/bridge/FoTokStickerAnimation;->clearRect(Landroid/graphics/Rect;)V
    :try_end_13e
    .catchall {:try_start_117 .. :try_end_13e} :catchall_150

    .line 157
    :cond_13e
    :goto_13e
    nop

    .line 159
    if-eqz v6, :cond_144

    .line 160
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 162
    :cond_144
    const/4 v3, 0x0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    return-object v0

    .line 147
    :catchall_14b
    move-exception v0

    :try_start_14c
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 148
    throw v0
    :try_end_150
    .catchall {:try_start_14c .. :try_end_150} :catchall_150

    .line 159
    :catchall_150
    move-exception v0

    if-eqz v6, :cond_156

    .line 160
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 162
    :cond_156
    const/4 v3, 0x0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v5, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    throw v0
.end method

.method public width()I
    .registers 2

    .line 167
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerAnimation;->canvasBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    return v0
.end method
