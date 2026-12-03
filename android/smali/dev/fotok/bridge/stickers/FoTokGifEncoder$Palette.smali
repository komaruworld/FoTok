.class final Ldev/fotok/bridge/FoTokGifEncoder$Palette;
.super Ljava/lang/Object;
.source "FoTokGifEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokGifEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Palette"
.end annotation

.field private static final ALPHA_THRESHOLD:I = 0x80

.field private static final HISTOGRAM_SIZE:I = 0x8000

.field private static final MAX_OPAQUE_COLORS:I = 0xff

.field private final colorCount:I

.field private final colors:[I

.method constructor <init>([II)V
    .registers 3

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    iput-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colors:[I

    .line 286
    iput p2, p0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colorCount:I

    .line 287
    return-void
.end method

.method private static bestSplitIndex(Ljava/util/List;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;",
            ">;)I"
        }
    .end annotation

    .line 405
    nop

    .line 406
    nop

    .line 407
    const/4 v0, -0x1

    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_29

    .line 408
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    .line 409
    invoke-virtual {v4}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->canSplit()Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-virtual {v4}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->score()J

    move-result-wide v5

    cmp-long v5, v5, v1

    if-lez v5, :cond_26

    .line 410
    invoke-virtual {v4}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->score()J

    move-result-wide v0

    .line 411
    move-wide v1, v0

    move v0, v3

    .line 407
    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 414
    :cond_29
    return v0
.end method

.method public static create([I)Ldev/fotok/bridge/FoTokGifEncoder$Palette;
    .registers 20

    .line 290
    move-object/from16 v0, p0

    const v1, 0x8000

    new-array v2, v1, [I

    .line 291
    new-array v3, v1, [J

    .line 292
    new-array v4, v1, [J

    .line 293
    new-array v5, v1, [J

    .line 294
    array-length v6, v0

    const/4 v8, 0x0

    :goto_f
    const/16 v9, 0xff

    const/4 v10, 0x1

    if-ge v8, v6, :cond_4c

    aget v11, v0, v8

    .line 295
    ushr-int/lit8 v12, v11, 0x18

    and-int/2addr v12, v9

    const/16 v13, 0x80

    if-ge v12, v13, :cond_22

    .line 296
    move/from16 v17, v8

    const/16 v16, 0x0

    goto :goto_49

    .line 298
    :cond_22
    ushr-int/lit8 v12, v11, 0x10

    and-int/2addr v12, v9

    .line 299
    ushr-int/lit8 v13, v11, 0x8

    and-int/2addr v9, v13

    .line 300
    and-int/lit16 v11, v11, 0xff

    .line 301
    invoke-static {v12, v9, v11}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->histogramKey(III)I

    move-result v13

    .line 302
    aget v14, v2, v13

    add-int/2addr v14, v10

    aput v14, v2, v13

    .line 303
    aget-wide v14, v3, v13

    move/from16 v17, v8

    const/16 v16, 0x0

    int-to-long v7, v12

    add-long/2addr v14, v7

    aput-wide v14, v3, v13

    .line 304
    aget-wide v7, v4, v13

    int-to-long v9, v9

    add-long/2addr v7, v9

    aput-wide v7, v4, v13

    .line 305
    aget-wide v7, v5, v13

    int-to-long v9, v11

    add-long/2addr v7, v9

    aput-wide v7, v5, v13

    .line 294
    :goto_49
    add-int/lit8 v8, v17, 0x1

    goto :goto_f

    .line 308
    :cond_4c
    const/16 v16, 0x0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 309
    move/from16 v6, v16

    :goto_55
    if-ge v6, v1, :cond_7c

    .line 310
    aget v7, v2, v6

    .line 311
    if-nez v7, :cond_5d

    .line 312
    move-object v15, v2

    goto :goto_75

    .line 314
    :cond_5d
    new-instance v8, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;

    aget-wide v11, v3, v6

    int-to-long v13, v7

    div-long/2addr v11, v13

    long-to-int v11, v11

    aget-wide v17, v4, v6

    move-object v15, v2

    div-long v1, v17, v13

    long-to-int v1, v1

    aget-wide v17, v5, v6

    div-long v13, v17, v13

    long-to-int v2, v13

    invoke-direct {v8, v11, v1, v2, v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;-><init>(IIII)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    :goto_75
    add-int/lit8 v6, v6, 0x1

    move-object v2, v15

    const v1, 0x8000

    goto :goto_55

    .line 322
    :cond_7c
    const/16 v1, 0x100

    new-array v2, v1, [I

    .line 323
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8c

    .line 324
    new-instance v0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;

    invoke-direct {v0, v2, v10}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;-><init>([II)V

    return-object v0

    .line 326
    :cond_8c
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 327
    new-instance v4, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    invoke-direct {v4, v0}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;-><init>(Ljava/util/List;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    :goto_99
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v9, :cond_be

    .line 329
    invoke-static {v3}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->bestSplitIndex(Ljava/util/List;)I

    move-result v0

    .line 330
    if-gez v0, :cond_a6

    .line 331
    goto :goto_be

    .line 333
    :cond_a6
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    invoke-virtual {v4}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->split()[Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    move-result-object v4

    .line 334
    if-nez v4, :cond_b3

    .line 335
    goto :goto_be

    .line 337
    :cond_b3
    aget-object v5, v4, v16

    invoke-interface {v3, v0, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 338
    aget-object v0, v4, v10

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    goto :goto_99

    .line 341
    :cond_be
    :goto_be
    nop

    .line 342
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v10

    :goto_c4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_da

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    .line 343
    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->averageColor()I

    move-result v4

    aput v4, v2, v3

    .line 344
    move v3, v5

    goto :goto_c4

    .line 345
    :cond_da
    add-int/lit8 v0, v3, -0x1

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aget v0, v2, v0

    .line 346
    invoke-static {v2, v3, v1, v0}, Ljava/util/Arrays;->fill([IIII)V

    .line 347
    new-instance v0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;

    invoke-direct {v0, v2, v3}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;-><init>([II)V

    return-object v0
.end method

.method private static distribute([I[III)V
    .registers 7

    .line 418
    add-int/lit8 v0, p2, 0x2

    aget v1, p0, v0

    mul-int/lit8 v2, p3, 0x7

    add-int/2addr v1, v2

    aput v1, p0, v0

    .line 419
    aget p0, p1, p2

    mul-int/lit8 v1, p3, 0x3

    add-int/2addr p0, v1

    aput p0, p1, p2

    .line 420
    add-int/lit8 p2, p2, 0x1

    aget p0, p1, p2

    mul-int/lit8 v1, p3, 0x5

    add-int/2addr p0, v1

    aput p0, p1, p2

    .line 421
    aget p0, p1, v0

    add-int/2addr p0, p3

    aput p0, p1, v0

    .line 422
    return-void
.end method

.method private static histogramKey(III)I
    .registers 3

    .line 425
    ushr-int/lit8 p0, p0, 0x3

    shl-int/lit8 p0, p0, 0xa

    ushr-int/lit8 p1, p1, 0x3

    shl-int/lit8 p1, p1, 0x5

    or-int/2addr p0, p1

    ushr-int/lit8 p1, p2, 0x3

    or-int/2addr p0, p1

    return p0
.end method

.method private nearest(III[I)I
    .registers 12

    .line 429
    invoke-static {p1, p2, p3}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->histogramKey(III)I

    move-result v0

    .line 430
    aget v1, p4, v0

    .line 431
    if-ltz v1, :cond_9

    .line 432
    return v1

    .line 434
    :cond_9
    nop

    .line 435
    nop

    .line 436
    const/4 v1, 0x1

    const v2, 0x7fffffff

    move v3, v2

    move v2, v1

    :goto_11
    iget v4, p0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colorCount:I

    if-ge v1, v4, :cond_36

    .line 437
    iget-object v4, p0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colors:[I

    aget v4, v4, v1

    .line 438
    ushr-int/lit8 v5, v4, 0x10

    and-int/lit16 v5, v5, 0xff

    sub-int v5, p1, v5

    .line 439
    ushr-int/lit8 v6, v4, 0x8

    and-int/lit16 v6, v6, 0xff

    sub-int v6, p2, v6

    .line 440
    and-int/lit16 v4, v4, 0xff

    sub-int v4, p3, v4

    .line 441
    mul-int/2addr v5, v5

    mul-int/2addr v6, v6

    add-int/2addr v5, v6

    mul-int/2addr v4, v4

    add-int/2addr v5, v4

    .line 445
    if-ge v5, v3, :cond_33

    .line 446
    nop

    .line 447
    move v2, v1

    move v3, v5

    .line 436
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 450
    :cond_36
    aput v2, p4, v0

    .line 451
    return v2
.end method

.method public colors()[I
    .registers 2

    .line 351
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colors:[I

    return-object v0
.end method

.method public map([III)[B
    .registers 23

    .line 355
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    array-length v3, v1

    new-array v3, v3, [B

    .line 356
    const v4, 0x8000

    new-array v4, v4, [I

    .line 357
    const/4 v5, -0x1

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 358
    add-int/lit8 v5, v2, 0x2

    new-array v6, v5, [I

    .line 359
    new-array v7, v5, [I

    .line 360
    new-array v8, v5, [I

    .line 361
    new-array v9, v5, [I

    .line 362
    new-array v10, v5, [I

    .line 363
    new-array v5, v5, [I

    .line 365
    const/4 v11, 0x0

    move-object v12, v9

    move-object v9, v5

    move-object v5, v6

    move-object v6, v12

    move-object v12, v8

    move-object v8, v7

    move-object v7, v10

    move-object v10, v12

    move v12, v11

    :goto_2a
    move/from16 v13, p3

    if-ge v12, v13, :cond_ce

    .line 366
    invoke-static {v6, v11}, Ljava/util/Arrays;->fill([II)V

    .line 367
    invoke-static {v7, v11}, Ljava/util/Arrays;->fill([II)V

    .line 368
    invoke-static {v9, v11}, Ljava/util/Arrays;->fill([II)V

    .line 369
    move v14, v11

    :goto_38
    if-ge v14, v2, :cond_b1

    .line 370
    mul-int v15, v12, v2

    add-int/2addr v15, v14

    .line 371
    move/from16 v16, v11

    aget v11, v1, v15

    .line 372
    ushr-int/lit8 v1, v11, 0x18

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x80

    if-ge v1, v2, :cond_4e

    .line 373
    aput-byte v16, v3, v15

    .line 374
    move-object/from16 v17, v3

    goto :goto_a6

    .line 377
    :cond_4e
    ushr-int/lit8 v1, v11, 0x10

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, v14, 0x1

    aget v17, v5, v2

    # invokes: Ldev/fotok/bridge/FoTokGifEncoder;->divideError(I)I
    invoke-static/range {v17 .. v17}, Ldev/fotok/bridge/FoTokGifEncoder;->access$400(I)I

    move-result v17

    add-int v1, v1, v17

    # invokes: Ldev/fotok/bridge/FoTokGifEncoder;->clamp(I)I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder;->access$500(I)I

    move-result v1

    .line 378
    move/from16 v17, v2

    ushr-int/lit8 v2, v11, 0x8

    and-int/lit16 v2, v2, 0xff

    aget v18, v8, v17

    # invokes: Ldev/fotok/bridge/FoTokGifEncoder;->divideError(I)I
    invoke-static/range {v18 .. v18}, Ldev/fotok/bridge/FoTokGifEncoder;->access$400(I)I

    move-result v18

    add-int v2, v2, v18

    # invokes: Ldev/fotok/bridge/FoTokGifEncoder;->clamp(I)I
    invoke-static {v2}, Ldev/fotok/bridge/FoTokGifEncoder;->access$500(I)I

    move-result v2

    .line 379
    and-int/lit16 v11, v11, 0xff

    aget v17, v10, v17

    # invokes: Ldev/fotok/bridge/FoTokGifEncoder;->divideError(I)I
    invoke-static/range {v17 .. v17}, Ldev/fotok/bridge/FoTokGifEncoder;->access$400(I)I

    move-result v17

    add-int v11, v11, v17

    # invokes: Ldev/fotok/bridge/FoTokGifEncoder;->clamp(I)I
    invoke-static {v11}, Ldev/fotok/bridge/FoTokGifEncoder;->access$500(I)I

    move-result v11

    .line 380
    move-object/from16 v17, v3

    invoke-direct {v0, v1, v2, v11, v4}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->nearest(III[I)I

    move-result v3

    .line 381
    move/from16 v18, v1

    int-to-byte v1, v3

    aput-byte v1, v17, v15

    .line 382
    iget-object v1, v0, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colors:[I

    aget v1, v1, v3

    .line 383
    ushr-int/lit8 v3, v1, 0x10

    and-int/lit16 v3, v3, 0xff

    sub-int v3, v18, v3

    .line 384
    ushr-int/lit8 v15, v1, 0x8

    and-int/lit16 v15, v15, 0xff

    sub-int/2addr v2, v15

    .line 385
    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v11, v1

    .line 386
    invoke-static {v5, v6, v14, v3}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->distribute([I[III)V

    .line 387
    invoke-static {v8, v7, v14, v2}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->distribute([I[III)V

    .line 388
    invoke-static {v10, v9, v14, v11}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->distribute([I[III)V

    .line 369
    :goto_a6
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v11, v16

    move-object/from16 v3, v17

    goto :goto_38

    .line 391
    :cond_b1
    move-object/from16 v17, v3

    move/from16 v16, v11

    .line 392
    nop

    .line 393
    nop

    .line 394
    nop

    .line 395
    nop

    .line 396
    nop

    .line 397
    nop

    .line 398
    nop

    .line 399
    nop

    .line 365
    add-int/lit8 v12, v12, 0x1

    move-object v1, v6

    move-object v6, v5

    move-object v5, v1

    move-object v1, v8

    move-object v8, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v9

    move-object v9, v1

    move-object/from16 v1, p1

    move/from16 v2, p2

    goto/16 :goto_2a

    .line 401
    :cond_ce
    move-object/from16 v17, v3

    return-object v17
.end method
