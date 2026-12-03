.class final Ldev/fotok/bridge/FoTokVideoEncoder;
.super Ljava/lang/Object;
.source "FoTokVideoEncoder.java"

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;
    }
.end annotation

.field private static final CODEC_TIMEOUT_US:J = 0x2710L

.field private static final MAX_CODEC_IDLE_ATTEMPTS:I = 0x3e8

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(I)I
    .registers 2

    .line 100
    const/16 v0, 0xff

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static drain(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 107
    const/4 v1, 0x0

    move v2, v1

    .line 109
    :goto_7
    if-eqz p3, :cond_c

    const-wide/16 v3, 0x2710

    goto :goto_e

    :cond_c
    const-wide/16 v3, 0x0

    :goto_e
    invoke-virtual {p0, v0, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    .line 110
    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v3, v4, :cond_27

    .line 111
    if-eqz p3, :cond_26

    .line 112
    add-int/2addr v2, v5

    .line 113
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_1e

    goto :goto_7

    .line 114
    :cond_1e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video encoder timed out while draining output"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 118
    :cond_26
    return-void

    .line 120
    :cond_27
    nop

    .line 121
    const/4 v2, -0x2

    if-ne v3, v2, :cond_4b

    .line 122
    # getter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z
    invoke-static {p2}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$000(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)Z

    move-result v2

    if-nez v2, :cond_43

    .line 125
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v2

    # setter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->trackIndex:I
    invoke-static {p2, v2}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$102(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;I)I

    .line 126
    invoke-virtual {p1}, Landroid/media/MediaMuxer;->start()V

    .line 127
    # setter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z
    invoke-static {p2, v5}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$002(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)Z

    .line 128
    goto :goto_94

    .line 123
    :cond_43
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video output format changed twice"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 130
    :cond_4b
    if-gez v3, :cond_4e

    .line 131
    goto :goto_94

    .line 134
    :cond_4e
    invoke-virtual {p0, v3}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 135
    if-eqz v2, :cond_97

    .line 138
    iget v4, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_5c

    .line 139
    iput v1, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 141
    :cond_5c
    iget v4, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v4, :cond_89

    .line 142
    # getter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z
    invoke-static {p2}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$000(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)Z

    move-result v4

    if-eqz v4, :cond_81

    .line 145
    iget v4, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 146
    iget v4, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v5, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v4, v5

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 147
    # getter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->trackIndex:I
    invoke-static {p2}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$100(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)I

    move-result v4

    invoke-virtual {p1, v4, v2, v0}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_89

    .line 143
    :cond_81
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video sample arrived before the output format"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 149
    :cond_89
    :goto_89
    invoke-virtual {p0, v3, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 150
    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_93

    .line 151
    return-void

    .line 153
    :cond_93
    nop

    .line 109
    :goto_94
    move v2, v1

    goto/16 :goto_7

    .line 136
    :cond_97
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video encoder returned a null output buffer"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static even(I)I
    .registers 1

    .line 157
    add-int/lit8 p0, p0, 0x1

    and-int/lit8 p0, p0, -0x2

    return p0
.end method

.method private static padToEven(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 5

    .line 161
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_d

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-ne v0, p2, :cond_d

    .line 162
    return-object p0

    .line 164
    :cond_d
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 165
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p2, p0, v1, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 166
    return-object p1
.end method

.method private static queueEndOfStream(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;J)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    const/4 v0, 0x0

    move v1, v0

    .line 174
    :goto_2
    const-wide/16 v2, 0x2710

    invoke-virtual {p0, v2, v3}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v5

    .line 175
    if-ltz v5, :cond_13

    .line 176
    const/4 v7, 0x0

    const/4 v10, 0x4

    const/4 v6, 0x0

    move-object v4, p0

    move-wide v8, p3

    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 178
    return-void

    .line 180
    :cond_13
    move-object v4, p0

    move-wide v8, p3

    invoke-static {v4, p1, p2, v0}, Ldev/fotok/bridge/FoTokVideoEncoder;->drain(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)V

    .line 181
    add-int/lit8 v1, v1, 0x1

    .line 182
    const/16 p0, 0x3e8

    if-ge v1, p0, :cond_21

    .line 185
    move-object p0, v4

    move-wide p3, v8

    goto :goto_2

    .line 183
    :cond_21
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Video encoder timed out before end of stream"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static queueFrame(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Landroid/graphics/Bitmap;IJ)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 196
    invoke-static/range {p3 .. p4}, Ldev/fotok/bridge/FoTokVideoEncoder;->toYuv420(Landroid/graphics/Bitmap;I)[B

    move-result-object v1

    .line 197
    const/4 v7, 0x0

    move v2, v7

    .line 199
    :goto_6
    const-wide/16 v3, 0x2710

    invoke-virtual {p0, v3, v4}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v3

    .line 200
    if-ltz v3, :cond_3a

    .line 201
    invoke-virtual {p0, v3}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 202
    if-eqz v2, :cond_32

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    array-length v5, v1

    if-lt v4, v5, :cond_32

    .line 205
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 206
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 207
    move v2, v3

    array-length v3, v1

    const/4 v6, 0x0

    move v1, v2

    const/4 v2, 0x0

    move-object v0, p0

    move-wide v4, p5

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 208
    invoke-static {p0, p1, p2, v7}, Ldev/fotok/bridge/FoTokVideoEncoder;->drain(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)V

    .line 209
    return-void

    .line 203
    :cond_32
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Video encoder input buffer is too small"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 211
    :cond_3a
    invoke-static {p0, p1, p2, v7}, Ldev/fotok/bridge/FoTokVideoEncoder;->drain(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)V

    .line 212
    add-int/lit8 v2, v2, 0x1

    .line 213
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_44

    .line 216
    goto :goto_6

    .line 214
    :cond_44
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Video encoder timed out while queuing a frame"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static selectColorFormat(Landroid/media/MediaCodec;Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    nop

    .line 221
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getCodecInfo()Landroid/media/MediaCodecInfo;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p0

    iget-object p0, p0, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_e
    if-ge v1, v0, :cond_28

    aget v3, p0, v1

    .line 222
    const/16 v4, 0x13

    if-ne v3, v4, :cond_17

    .line 223
    return v3

    .line 225
    :cond_17
    const v4, 0x7f420888

    if-ne v3, v4, :cond_1d

    .line 226
    goto :goto_24

    .line 227
    :cond_1d
    if-nez v2, :cond_25

    const/16 v4, 0x15

    if-ne v3, v4, :cond_25

    .line 230
    nop

    .line 221
    :goto_24
    move v2, v3

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 233
    :cond_28
    if-eqz v2, :cond_2b

    .line 236
    return v2

    .line 234
    :cond_2b
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No supported YUV420 encoder format for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static toYuv420(Landroid/graphics/Bitmap;I)[B
    .registers 18

    .line 240
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 241
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 242
    mul-int v8, v3, v7

    .line 243
    new-array v1, v8, [I

    .line 244
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 245
    mul-int/lit8 v0, v8, 0x3

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [B

    .line 246
    const/16 v2, 0x15

    const/4 v5, 0x1

    move/from16 v6, p1

    if-ne v6, v2, :cond_24

    move v2, v5

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    .line 248
    :goto_25
    nop

    .line 249
    div-int/lit8 v6, v8, 0x4

    .line 251
    const/4 v9, 0x0

    :goto_29
    if-ge v9, v7, :cond_bb

    .line 252
    const/4 v10, 0x0

    :goto_2c
    if-ge v10, v3, :cond_b7

    .line 253
    mul-int v11, v9, v3

    add-int/2addr v11, v10

    aget v12, v1, v11

    .line 254
    ushr-int/lit8 v13, v12, 0x18

    and-int/lit16 v13, v13, 0xff

    .line 255
    ushr-int/lit8 v14, v12, 0x10

    and-int/lit16 v14, v14, 0xff

    mul-int/2addr v14, v13

    div-int/lit16 v14, v14, 0xff

    .line 256
    ushr-int/lit8 v15, v12, 0x8

    and-int/lit16 v15, v15, 0xff

    mul-int/2addr v15, v13

    div-int/lit16 v15, v15, 0xff

    .line 257
    and-int/lit16 v12, v12, 0xff

    mul-int/2addr v12, v13

    div-int/lit16 v12, v12, 0xff

    .line 258
    mul-int/lit8 v13, v14, 0x42

    mul-int/lit16 v4, v15, 0x81

    add-int/2addr v13, v4

    mul-int/lit8 v4, v12, 0x19

    add-int/2addr v13, v4

    add-int/lit16 v13, v13, 0x80

    shr-int/lit8 v4, v13, 0x8

    add-int/lit8 v4, v4, 0x10

    .line 259
    invoke-static {v4}, Ldev/fotok/bridge/FoTokVideoEncoder;->clamp(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v0, v11

    .line 261
    and-int/lit8 v4, v10, 0x1

    if-nez v4, :cond_b3

    and-int/lit8 v4, v9, 0x1

    if-nez v4, :cond_b3

    .line 262
    div-int/lit8 v4, v9, 0x2

    div-int/lit8 v11, v3, 0x2

    mul-int/2addr v4, v11

    div-int/lit8 v11, v10, 0x2

    add-int/2addr v4, v11

    .line 263
    mul-int/lit8 v11, v14, -0x26

    mul-int/lit8 v13, v15, 0x4a

    sub-int/2addr v11, v13

    mul-int/lit8 v13, v12, 0x70

    add-int/2addr v11, v13

    add-int/lit16 v11, v11, 0x80

    shr-int/lit8 v11, v11, 0x8

    add-int/lit16 v11, v11, 0x80

    .line 264
    mul-int/lit8 v14, v14, 0x70

    mul-int/lit8 v15, v15, 0x5e

    sub-int/2addr v14, v15

    mul-int/lit8 v12, v12, 0x12

    sub-int/2addr v14, v12

    add-int/lit16 v14, v14, 0x80

    shr-int/lit8 v12, v14, 0x8

    add-int/lit16 v12, v12, 0x80

    .line 265
    if-eqz v2, :cond_a0

    .line 266
    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v8

    invoke-static {v11}, Ldev/fotok/bridge/FoTokVideoEncoder;->clamp(I)I

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v0, v4

    .line 267
    add-int/2addr v4, v5

    invoke-static {v12}, Ldev/fotok/bridge/FoTokVideoEncoder;->clamp(I)I

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v0, v4

    goto :goto_b3

    .line 269
    :cond_a0
    add-int v13, v8, v4

    invoke-static {v11}, Ldev/fotok/bridge/FoTokVideoEncoder;->clamp(I)I

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v0, v13

    .line 270
    add-int v11, v8, v6

    add-int/2addr v11, v4

    invoke-static {v12}, Ldev/fotok/bridge/FoTokVideoEncoder;->clamp(I)I

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v0, v11

    .line 252
    :cond_b3
    :goto_b3
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2c

    .line 251
    :cond_b7
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_29

    .line 275
    :cond_bb
    return-object v0
.end method

.method public static write(Ldev/fotok/bridge/FoTokStickerAnimation;Ljava/io/File;Ljava/lang/String;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "mp4"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    const-string v3, "video/avc"

    goto :goto_11

    :cond_f
    const-string v3, "video/x-vnd.on2.vp8"

    .line 25
    :goto_11
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1b

    .line 26
    move v1, v2

    goto :goto_1c

    .line 27
    :cond_1b
    move v1, v4

    .line 28
    :goto_1c
    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokStickerAnimation;->width()I

    move-result v5

    invoke-static {v5}, Ldev/fotok/bridge/FoTokVideoEncoder;->even(I)I

    move-result v5

    .line 29
    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokStickerAnimation;->height()I

    move-result v6

    invoke-static {v6}, Ldev/fotok/bridge/FoTokVideoEncoder;->even(I)I

    move-result v6

    .line 31
    invoke-static {v3}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v7

    .line 32
    nop

    .line 33
    nop

    .line 34
    new-instance v9, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;

    invoke-direct {v9}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;-><init>()V

    .line 36
    const/4 v8, 0x0

    :try_start_38
    invoke-static {v7, v3}, Ldev/fotok/bridge/FoTokVideoEncoder;->selectColorFormat(Landroid/media/MediaCodec;Ljava/lang/String;)I

    move-result v11

    .line 37
    invoke-static {v3, v5, v6}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v3

    .line 38
    const-string v10, "color-format"

    invoke-virtual {v3, v10, v11}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 39
    const-string v10, "bitrate"

    mul-int v12, v5, v6

    mul-int/lit8 v12, v12, 0x6

    const v13, 0x3e800

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-virtual {v3, v10, v12}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 40
    const-string v10, "frame-rate"

    const/16 v12, 0x1e

    invoke-virtual {v3, v10, v12}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 41
    const-string v10, "i-frame-interval"

    invoke-virtual {v3, v10, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 42
    invoke-virtual {v7, v3, v8, v8, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 43
    invoke-virtual {v7}, Landroid/media/MediaCodec;->start()V
    :try_end_67
    .catchall {:try_start_38 .. :try_end_67} :catchall_fa

    .line 44
    nop

    .line 46
    move-object v3, v8

    :try_start_69
    new-instance v8, Landroid/media/MediaMuxer;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10, v1}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_72
    .catchall {:try_start_69 .. :try_end_72} :catchall_f5

    .line 47
    nop

    .line 48
    nop

    .line 50
    const-wide/16 v12, 0x0

    move-object v10, v3

    :goto_77
    :try_start_77
    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokStickerAnimation;->frameCount()I

    move-result v1

    if-ge v2, v1, :cond_a3

    .line 51
    invoke-virtual {v0, v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->renderFrame(I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_81
    .catchall {:try_start_77 .. :try_end_81} :catchall_ea

    .line 52
    move-object v3, v10

    :try_start_82
    invoke-static {v1, v5, v6}, Ldev/fotok/bridge/FoTokVideoEncoder;->padToEven(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 53
    if-eq v10, v1, :cond_8b

    .line 54
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 56
    :cond_8b
    if-eqz v3, :cond_90

    .line 57
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_90
    .catchall {:try_start_82 .. :try_end_90} :catchall_e7

    .line 59
    :cond_90
    nop

    .line 60
    :try_start_91
    invoke-static/range {v7 .. v13}, Ldev/fotok/bridge/FoTokVideoEncoder;->queueFrame(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Landroid/graphics/Bitmap;IJ)V

    .line 61
    invoke-virtual {v0, v2}, Ldev/fotok/bridge/FoTokStickerAnimation;->frameDurationMs(I)I

    move-result v1
    :try_end_98
    .catchall {:try_start_91 .. :try_end_98} :catchall_a1

    int-to-long v14, v1

    const-wide/16 v16, 0x3e8

    mul-long v14, v14, v16

    add-long/2addr v12, v14

    .line 50
    add-int/lit8 v2, v2, 0x1

    goto :goto_77

    .line 73
    :catchall_a1
    move-exception v0

    goto :goto_ec

    .line 63
    :cond_a3
    move-object v3, v10

    if-eqz v3, :cond_df

    .line 66
    move-object v10, v3

    :try_start_a7
    invoke-static/range {v7 .. v13}, Ldev/fotok/bridge/FoTokVideoEncoder;->queueFrame(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Landroid/graphics/Bitmap;IJ)V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_ea

    .line 67
    const-wide/16 v0, 0x1

    add-long/2addr v12, v0

    :try_start_ad
    invoke-static {v7, v8, v9, v12, v13}, Ldev/fotok/bridge/FoTokVideoEncoder;->queueEndOfStream(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;J)V

    .line 68
    invoke-static {v7, v8, v9, v4}, Ldev/fotok/bridge/FoTokVideoEncoder;->drain(Landroid/media/MediaCodec;Landroid/media/MediaMuxer;Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;Z)V

    .line 69
    # getter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z
    invoke-static {v9}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$000(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)Z

    move-result v0
    :try_end_b7
    .catchall {:try_start_ad .. :try_end_b7} :catchall_e7

    if-eqz v0, :cond_d7

    .line 73
    if-eqz v3, :cond_be

    .line 74
    :try_start_bb
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_f2

    .line 78
    :cond_be
    nop

    .line 80
    :try_start_bf
    invoke-virtual {v7}, Landroid/media/MediaCodec;->stop()V
    :try_end_c2
    .catchall {:try_start_bf .. :try_end_c2} :catchall_c3

    .line 83
    goto :goto_c4

    .line 81
    :catchall_c3
    move-exception v0

    .line 85
    :goto_c4
    invoke-virtual {v7}, Landroid/media/MediaCodec;->release()V

    .line 86
    nop

    .line 87
    # getter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z
    invoke-static {v9}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$000(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 89
    :try_start_ce
    invoke-virtual {v8}, Landroid/media/MediaMuxer;->stop()V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_d2

    .line 92
    goto :goto_d3

    .line 90
    :catchall_d2
    move-exception v0

    .line 94
    :cond_d3
    :goto_d3
    invoke-virtual {v8}, Landroid/media/MediaMuxer;->release()V

    .line 97
    return-void

    .line 70
    :cond_d7
    :try_start_d7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Video encoder produced no track"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 64
    :cond_df
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Sticker has no frames"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e7
    .catchall {:try_start_d7 .. :try_end_e7} :catchall_e7

    .line 73
    :catchall_e7
    move-exception v0

    move-object v10, v3

    goto :goto_ec

    :catchall_ea
    move-exception v0

    move-object v3, v10

    :goto_ec
    if-eqz v10, :cond_f1

    .line 74
    :try_start_ee
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 76
    :cond_f1
    throw v0
    :try_end_f2
    .catchall {:try_start_ee .. :try_end_f2} :catchall_f2

    .line 78
    :catchall_f2
    move-exception v0

    move-object v1, v0

    goto :goto_f8

    :catchall_f5
    move-exception v0

    move-object v1, v0

    move-object v8, v3

    :goto_f8
    move v2, v4

    goto :goto_fd

    :catchall_fa
    move-exception v0

    move-object v3, v8

    move-object v1, v0

    :goto_fd
    if-eqz v2, :cond_104

    .line 80
    :try_start_ff
    invoke-virtual {v7}, Landroid/media/MediaCodec;->stop()V
    :try_end_102
    .catchall {:try_start_ff .. :try_end_102} :catchall_103

    .line 83
    goto :goto_104

    .line 81
    :catchall_103
    move-exception v0

    .line 85
    :cond_104
    :goto_104
    invoke-virtual {v7}, Landroid/media/MediaCodec;->release()V

    .line 86
    if-eqz v8, :cond_117

    .line 87
    # getter for: Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->started:Z
    invoke-static {v9}, Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;->access$000(Ldev/fotok/bridge/FoTokVideoEncoder$EncoderState;)Z

    move-result v0

    if-eqz v0, :cond_114

    .line 89
    :try_start_10f
    invoke-virtual {v8}, Landroid/media/MediaMuxer;->stop()V
    :try_end_112
    .catchall {:try_start_10f .. :try_end_112} :catchall_113

    .line 92
    goto :goto_114

    .line 90
    :catchall_113
    move-exception v0

    .line 94
    :cond_114
    :goto_114
    invoke-virtual {v8}, Landroid/media/MediaMuxer;->release()V

    .line 96
    :cond_117
    throw v1
.end method
