.class public final Ldev/fotok/bridge/FoTokIconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "FoTokIconDrawable.java"

.field private final iconSlot:Ljava/lang/String;

.field private final filledSlot:Ljava/lang/String;

.field private filledIcon:Ldev/fotok/bridge/FoTokIconDrawable;

.field private final intrinsicWidth:I

.field private final intrinsicHeight:I

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final pathBounds:Landroid/graphics/RectF;

.field private final style:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconDrawable;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->style:Ljava/lang/String;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokIconDrawable;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2d

    const/16 v0, 0x5f

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->iconSlot:Ljava/lang/String;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconRoles;->filledSlot(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    iput-object p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->filledSlot:Ljava/lang/String;

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->style:Ljava/lang/String;

    iget-object p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->iconSlot:Ljava/lang/String;

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokIconPaths;->data(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x7c

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-gez p2, :cond_35

    const-string p1, ""

    goto :goto_3a

    :cond_35
    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_3a
    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconDrawable;->parsePath(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object p1

    iget-object p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->style:Ljava/lang/String;

    const-string v0, "solar"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :store_path

    sget-object p2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    :store_path
    iput-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->path:Landroid/graphics/Path;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconRoles;->visibleBounds(Landroid/graphics/Path;)Landroid/graphics/RectF;
    move-result-object p2

    iput-object p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->pathBounds:Landroid/graphics/RectF;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->iconSlot:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconRoles;->widthDp(Ljava/lang/String;)I
    move-result p2
    int-to-float p2, p2
    mul-float/2addr p2, p1
    invoke-static {p2}, Ljava/lang/Math;->round(F)I
    move-result p2
    iput p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->intrinsicWidth:I

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconRoles;->heightDp(Ljava/lang/String;)I
    move-result p2
    int-to-float p2, p2
    mul-float/2addr p2, p1
    invoke-static {p2}, Ljava/lang/Math;->round(F)I
    move-result p2
    iput p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->intrinsicHeight:I

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private static addArc(Landroid/graphics/Path;FFFFFFFZZ)V
    .registers 42

    move/from16 v1, p1

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-static/range {p5 .. p5}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v6, v0

    invoke-static/range {p6 .. p6}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v8, v0

    const-wide/16 v10, 0x0

    cmpl-double v0, v6, v10

    if-eqz v0, :cond_f3

    cmpl-double v0, v8, v10

    if-nez v0, :cond_1c

    goto/16 :goto_f3

    :cond_1c
    const/high16 v0, 0x43b40000    # 360.0f

    rem-float v0, p7, v0

    float-to-double v12, v0

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 p5, v10

    float-to-double v10, v1

    mul-double/2addr v10, v14

    move/from16 v2, p2

    move-wide/from16 v18, v6

    float-to-double v5, v2

    mul-double v20, v5, v16

    add-double v10, v10, v20

    div-double v10, v10, v18

    neg-float v0, v1

    float-to-double v0, v0

    mul-double v0, v0, v16

    mul-double/2addr v5, v14

    add-double/2addr v0, v5

    div-double/2addr v0, v8

    float-to-double v5, v3

    mul-double/2addr v5, v14

    move-wide/from16 v20, v0

    float-to-double v0, v4

    mul-double v22, v0, v16

    add-double v5, v5, v22

    div-double v5, v5, v18

    neg-float v7, v3

    move-wide/from16 v22, v0

    float-to-double v0, v7

    mul-double v0, v0, v16

    mul-double v22, v22, v14

    add-double v0, v0, v22

    div-double/2addr v0, v8

    sub-double v22, v10, v5

    sub-double v24, v20, v0

    mul-double v26, v22, v22

    mul-double v28, v24, v24

    add-double v26, v26, v28

    cmpl-double v7, v26, p5

    if-nez v7, :cond_68

    return-void

    :cond_68
    const-wide/high16 v28, 0x3ff0000000000000L    # 1.0

    div-double v28, v28, v26

    const-wide/high16 v30, 0x3fd0000000000000L    # 0.25

    sub-double v28, v28, v30

    cmpg-double v7, v28, p5

    if-gez v7, :cond_91

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v5, 0x3ffffff583a53b8eL    # 1.99999

    div-double/2addr v0, v5

    mul-double v6, v18, v0

    double-to-float v5, v6

    mul-double/2addr v8, v0

    double-to-float v6, v8

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-static/range {v0 .. v9}, Ldev/fotok/bridge/FoTokIconDrawable;->addArc(Landroid/graphics/Path;FFFFFFFZZ)V

    return-void

    :cond_91
    move/from16 v2, p9

    invoke-static/range {v28 .. v29}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    move/from16 v7, p8

    if-ne v7, v2, :cond_9c

    neg-double v3, v3

    :cond_9c
    add-double v26, v10, v5

    const-wide/high16 v28, 0x4000000000000000L    # 2.0

    div-double v26, v26, v28

    mul-double v24, v24, v3

    add-double v26, v26, v24

    add-double v24, v20, v0

    div-double v24, v24, v28

    mul-double v3, v3, v22

    sub-double v24, v24, v3

    sub-double v3, v20, v24

    sub-double v10, v10, v26

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    sub-double v0, v0, v24

    sub-double v5, v5, v26

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    sub-double/2addr v0, v3

    cmpl-double v5, v0, p5

    if-ltz v5, :cond_c5

    const/4 v6, 0x1

    goto :goto_c6

    :cond_c5
    const/4 v6, 0x0

    :goto_c6
    if-eq v2, v6, :cond_d6

    if-lez v5, :cond_d0

    const-wide v5, -0x3fe6de04abbbd2e8L    # -6.283185307179586

    goto :goto_d5

    :cond_d0
    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    :goto_d5
    add-double/2addr v0, v5

    :cond_d6
    mul-double v26, v26, v18

    mul-double v24, v24, v8

    mul-double v5, v26, v14

    mul-double v10, v24, v16

    sub-double/2addr v5, v10

    mul-double v26, v26, v16

    mul-double v24, v24, v14

    add-double v26, v26, v24

    move-wide v14, v0

    move-wide v10, v12

    move-object/from16 v1, p0

    move-wide v12, v3

    move-wide v2, v5

    move-wide/from16 v6, v18

    move-wide/from16 v4, v26

    invoke-static/range {v1 .. v15}, Ldev/fotok/bridge/FoTokIconDrawable;->arcToBezier(Landroid/graphics/Path;DDDDDDD)V

    return-void

    :cond_f3
    :goto_f3
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private static arcToBezier(Landroid/graphics/Path;DDDDDDD)V
    .registers 63

    move-wide/from16 v0, p5

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double v4, p13, v2

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-static/range {p9 .. p10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    invoke-static/range {p9 .. p10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    nop

    invoke-static/range {p11 .. p12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    invoke-static/range {p11 .. p12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    mul-double v13, v0, v5

    mul-double v15, v13, v9

    add-double v15, p1, v15

    mul-double v17, p7, v7

    mul-double v19, v17, v11

    sub-double v15, v15, v19

    mul-double v19, v0, v7

    mul-double v21, v19, v9

    add-double v21, p3, v21

    mul-double v23, p7, v5

    mul-double v25, v23, v11

    add-double v21, v21, v25

    neg-double v0, v0

    mul-double/2addr v5, v0

    mul-double v25, v5, v11

    mul-double v27, v17, v9

    sub-double v25, v25, v27

    mul-double/2addr v0, v7

    mul-double/2addr v11, v0

    mul-double v9, v9, v23

    add-double/2addr v11, v9

    int-to-double v7, v4

    div-double v7, p13, v7

    const/4 v9, 0x0

    move-wide/from16 v27, v25

    move-wide/from16 v25, v21

    move-wide/from16 v21, v15

    move-wide v15, v11

    move v11, v9

    move-wide/from16 v9, p11

    :goto_59
    if-ge v11, v4, :cond_eb

    add-double v29, v9, v7

    invoke-static/range {v29 .. v30}, Ljava/lang/Math;->cos(D)D

    move-result-wide v31

    invoke-static/range {v29 .. v30}, Ljava/lang/Math;->sin(D)D

    move-result-wide v33

    mul-double v35, v13, v31

    add-double v35, p1, v35

    mul-double v37, v17, v33

    move-wide/from16 v39, v2

    sub-double v2, v35, v37

    mul-double v35, v19, v31

    add-double v35, p3, v35

    mul-double v37, v23, v33

    move-wide/from16 p5, v0

    add-double v0, v35, v37

    mul-double v35, v5, v33

    mul-double v37, v17, v31

    sub-double v35, v35, v37

    mul-double v33, v33, p5

    mul-double v31, v31, v23

    add-double v31, v33, v31

    sub-double v9, v29, v9

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    div-double v33, v9, v33

    invoke-static/range {v33 .. v34}, Ljava/lang/Math;->tan(D)D

    move-result-wide v33

    nop

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    const-wide/high16 v37, 0x4008000000000000L    # 3.0

    mul-double v41, v33, v37

    mul-double v41, v41, v33

    add-double v41, v41, v39

    invoke-static/range {v41 .. v42}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v33

    const-wide/high16 v41, 0x3ff0000000000000L    # 1.0

    sub-double v33, v33, v41

    mul-double v9, v9, v33

    div-double v9, v9, v37

    mul-double v27, v27, v9

    move v12, v4

    move-wide/from16 p7, v5

    add-double v4, v21, v27

    double-to-float v4, v4

    mul-double/2addr v15, v9

    add-double v5, v25, v15

    double-to-float v5, v5

    mul-double v15, v9, v35

    move/from16 v42, v4

    move/from16 v43, v5

    sub-double v4, v2, v15

    double-to-float v4, v4

    mul-double v9, v9, v31

    sub-double v5, v0, v9

    double-to-float v5, v5

    double-to-float v6, v2

    double-to-float v9, v0

    move-object/from16 v41, p0

    move/from16 v44, v4

    move/from16 v45, v5

    move/from16 v46, v6

    move/from16 v47, v9

    invoke-virtual/range {v41 .. v47}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    nop

    nop

    nop

    nop

    nop

    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v5, p7

    move-wide/from16 v25, v0

    move-wide/from16 v21, v2

    move v4, v12

    move-wide/from16 v9, v29

    move-wide/from16 v15, v31

    move-wide/from16 v27, v35

    move-wide/from16 v2, v39

    move-wide/from16 v0, p5

    goto/16 :goto_59

    :cond_eb
    return-void
.end method

.method private static isCommand(Ljava/lang/String;)Z
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_15

    const-string v0, "MmLlHhVvCcSsQqTtAaZz"

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_15

    move v1, v2

    :cond_15
    return v1
.end method

.method private static nextFloat([Ljava/lang/String;[I)F
    .registers 6

    const/4 v0, 0x0

    aget v1, p1, v0

    array-length v2, p0

    const/4 v3, 0x0

    if-ge v1, v2, :cond_21

    aget v1, p1, v0

    aget-object v1, p0, v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokIconDrawable;->isCommand(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_21

    :cond_12
    aget v1, p1, v0

    add-int/lit8 v2, v1, 0x1

    aput v2, p1, v0

    aget-object p0, p0, v1

    :try_start_1a
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_1e
    .catch Ljava/lang/NumberFormatException; {:try_start_1a .. :try_end_1e} :catch_1f

    return p0

    :catch_1f
    move-exception p0

    return v3

    :cond_21
    :goto_21
    return v3
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parsePath(Ljava/lang/String;)Landroid/graphics/Path;
    .registers 26

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    if-eqz p0, :cond_2a8

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_2a8

    :cond_f
    invoke-static/range {p0 .. p0}, Ldev/fotok/bridge/FoTokIconDrawable;->pathTokens(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    new-array v12, v11, [I

    const/4 v13, 0x0

    aput v13, v12, v13

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    const/16 v14, 0x4d

    const/4 v15, 0x0

    move v4, v13

    move v5, v4

    move v1, v14

    move v2, v15

    move v3, v2

    move/from16 v16, v3

    move/from16 v17, v16

    move/from16 v18, v17

    move/from16 v19, v18

    move/from16 v20, v19

    move/from16 v21, v20

    :goto_37
    aget v6, v12, v13

    array-length v7, v10

    if-ge v6, v7, :cond_2a7

    aget v6, v12, v13

    aget-object v6, v10, v6

    invoke-static {v6}, Ldev/fotok/bridge/FoTokIconDrawable;->isCommand(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_52

    aget v1, v12, v13

    add-int/lit8 v6, v1, 0x1

    aput v6, v12, v13

    aget-object v1, v10, v1

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v1

    :cond_52
    const/16 v6, 0x5a

    if-eq v1, v6, :cond_295

    const/16 v6, 0x7a

    if-ne v1, v6, :cond_5c

    goto/16 :goto_295

    :cond_5c
    const/16 v6, 0x4c

    const/16 v7, 0x6c

    const/16 v8, 0x6d

    if-eq v1, v14, :cond_26a

    if-ne v1, v8, :cond_6b

    move v11, v1

    move v4, v3

    move v3, v2

    goto/16 :goto_26d

    :cond_6b
    if-eq v1, v6, :cond_249

    if-ne v1, v7, :cond_74

    move v11, v1

    move v4, v3

    move v3, v2

    goto/16 :goto_24c

    :cond_74
    const/16 v6, 0x48

    const/16 v7, 0x68

    if-eq v1, v6, :cond_230

    if-ne v1, v7, :cond_81

    move v11, v1

    move v4, v3

    move v3, v2

    goto/16 :goto_233

    :cond_81
    const/16 v6, 0x56

    const/16 v7, 0x76

    if-eq v1, v6, :cond_219

    if-ne v1, v7, :cond_8e

    move v11, v1

    move v4, v3

    move v3, v2

    goto/16 :goto_21c

    :cond_8e
    const/16 v6, 0x43

    const/16 v7, 0x63

    if-eq v1, v6, :cond_1d8

    if-ne v1, v7, :cond_9b

    move v11, v1

    move v4, v3

    move v3, v2

    goto/16 :goto_1db

    :cond_9b
    const/16 v6, 0x53

    const/16 v7, 0x73

    const/high16 v8, 0x40000000    # 2.0f

    if-eq v1, v6, :cond_187

    if-ne v1, v7, :cond_aa

    move v11, v1

    move v1, v2

    move v2, v3

    goto/16 :goto_18a

    :cond_aa
    const/16 v4, 0x51

    const/16 v6, 0x71

    if-eq v1, v4, :cond_154

    if-ne v1, v6, :cond_b7

    move v11, v1

    move v1, v2

    move v2, v3

    goto/16 :goto_157

    :cond_b7
    const/16 v4, 0x54

    const/16 v6, 0x74

    if-eq v1, v4, :cond_11e

    if-ne v1, v6, :cond_c4

    move v11, v1

    move v1, v2

    move v2, v3

    goto/16 :goto_121

    :cond_c4
    const/16 v4, 0x41

    const/16 v5, 0x61

    if-eq v1, v4, :cond_d7

    if-ne v1, v5, :cond_cd

    goto :goto_d7

    :cond_cd
    aget v4, v12, v13

    add-int/2addr v4, v11

    aput v4, v12, v13

    nop

    move v4, v13

    move v5, v4

    goto/16 :goto_37

    :cond_d7
    :goto_d7
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v4

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v6

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v7

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v8

    cmpl-float v8, v8, v15

    if-eqz v8, :cond_ed

    move v8, v11

    goto :goto_ee

    :cond_ed
    move v8, v13

    :goto_ee
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v9

    cmpl-float v9, v9, v15

    if-eqz v9, :cond_f8

    move v9, v11

    goto :goto_f9

    :cond_f8
    move v9, v13

    :goto_f9
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v22

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v23

    if-ne v1, v5, :cond_107

    add-float v22, v22, v2

    add-float v23, v23, v3

    :cond_107
    move v11, v1

    move v1, v2

    move v2, v3

    move v5, v4

    move/from16 v3, v22

    move/from16 v4, v23

    invoke-static/range {v0 .. v9}, Ldev/fotok/bridge/FoTokIconDrawable;->addArc(Landroid/graphics/Path;FFFFFFFZZ)V

    nop

    nop

    nop

    nop

    move v2, v3

    move v3, v4

    move v1, v11

    move v4, v13

    move v5, v4

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_11e
    move v11, v1

    move v1, v2

    move v2, v3

    :goto_121
    if-eqz v5, :cond_128

    mul-float v3, v1, v8

    sub-float v3, v3, v20

    goto :goto_129

    :cond_128
    move v3, v1

    :goto_129
    if-eqz v5, :cond_130

    mul-float v4, v2, v8

    sub-float v4, v4, v21

    goto :goto_131

    :cond_130
    move v4, v2

    :goto_131
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v7

    if-ne v11, v6, :cond_13f

    add-float/2addr v5, v1

    add-float/2addr v7, v2

    move v2, v5

    goto :goto_140

    :cond_13f
    move v2, v5

    :goto_140
    invoke-virtual {v0, v3, v4, v2, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    nop

    nop

    nop

    nop

    nop

    nop

    move/from16 v20, v3

    move/from16 v21, v4

    move v3, v7

    move v1, v11

    move v4, v13

    const/4 v5, 0x1

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_154
    move v11, v1

    move v1, v2

    move v2, v3

    :goto_157
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v3

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v4

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v7

    if-ne v11, v6, :cond_171

    add-float/2addr v3, v1

    add-float/2addr v4, v2

    add-float/2addr v5, v1

    add-float/2addr v7, v2

    move v1, v3

    move v2, v5

    move v3, v7

    goto :goto_174

    :cond_171
    move v1, v3

    move v2, v5

    move v3, v7

    :goto_174
    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    nop

    nop

    nop

    nop

    nop

    nop

    move/from16 v20, v1

    move/from16 v21, v4

    move v1, v11

    move v4, v13

    const/4 v5, 0x1

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_187
    move v11, v1

    move v1, v2

    move v2, v3

    :goto_18a
    if-eqz v4, :cond_196

    mul-float v3, v1, v8

    sub-float v3, v3, v18

    move/from16 v24, v3

    move v3, v1

    move/from16 v1, v24

    goto :goto_197

    :cond_196
    move v3, v1

    :goto_197
    if-eqz v4, :cond_1a3

    mul-float v4, v2, v8

    sub-float v4, v4, v19

    move/from16 v24, v4

    move v4, v2

    move/from16 v2, v24

    goto :goto_1a4

    :cond_1a3
    move v4, v2

    :goto_1a4
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v6

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v8

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v9

    if-ne v11, v7, :cond_1bf

    add-float/2addr v5, v3

    add-float/2addr v6, v4

    add-float/2addr v8, v3

    add-float/2addr v9, v4

    move v3, v5

    move v4, v6

    move v5, v8

    move v6, v9

    goto :goto_1c3

    :cond_1bf
    move v3, v5

    move v4, v6

    move v5, v8

    move v6, v9

    :goto_1c3
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    nop

    nop

    nop

    nop

    nop

    nop

    move/from16 v18, v3

    move/from16 v19, v4

    move v2, v5

    move v3, v6

    move v1, v11

    move v5, v13

    const/4 v4, 0x1

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_1d8
    move v11, v1

    move v4, v3

    move v3, v2

    :goto_1db
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v1

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v2

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v6

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v8

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v9

    if-ne v11, v7, :cond_200

    add-float/2addr v1, v3

    add-float/2addr v2, v4

    add-float/2addr v5, v3

    add-float/2addr v6, v4

    add-float/2addr v8, v3

    add-float/2addr v9, v4

    move v3, v5

    move v4, v6

    move v5, v8

    move v6, v9

    goto :goto_204

    :cond_200
    move v3, v5

    move v4, v6

    move v5, v8

    move v6, v9

    :goto_204
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    nop

    nop

    nop

    nop

    nop

    nop

    move/from16 v18, v3

    move/from16 v19, v4

    move v2, v5

    move v3, v6

    move v1, v11

    move v5, v13

    const/4 v4, 0x1

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_219
    move v11, v1

    move v4, v3

    move v3, v2

    :goto_21c
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v1

    if-ne v11, v7, :cond_223

    add-float/2addr v1, v4

    :cond_223
    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    nop

    nop

    move v2, v3

    move v4, v13

    move v5, v4

    move v3, v1

    move v1, v11

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_230
    move v11, v1

    move v4, v3

    move v3, v2

    :goto_233
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v1

    if-ne v11, v7, :cond_23c

    add-float v2, v3, v1

    goto :goto_23d

    :cond_23c
    move v2, v1

    :goto_23d
    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    nop

    nop

    move v3, v4

    move v1, v11

    move v4, v13

    move v5, v4

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_249
    move v11, v1

    move v4, v3

    move v3, v2

    :goto_24c
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v1

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v2

    if-ne v11, v7, :cond_25b

    add-float/2addr v1, v3

    add-float/2addr v2, v4

    move v3, v2

    move v2, v1

    goto :goto_25d

    :cond_25b
    move v3, v2

    move v2, v1

    :goto_25d
    nop

    nop

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    nop

    nop

    move v1, v11

    move v4, v13

    move v5, v4

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_26a
    move v11, v1

    move v4, v3

    move v3, v2

    :goto_26d
    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v1

    invoke-static {v10, v12}, Ldev/fotok/bridge/FoTokIconDrawable;->nextFloat([Ljava/lang/String;[I)F

    move-result v2

    if-ne v11, v8, :cond_27c

    add-float/2addr v1, v3

    add-float/2addr v2, v4

    move v3, v2

    move v2, v1

    goto :goto_27e

    :cond_27c
    move v3, v2

    move v2, v1

    :goto_27e
    nop

    nop

    nop

    nop

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    if-ne v11, v8, :cond_289

    move v1, v7

    goto :goto_28a

    :cond_289
    move v1, v6

    :goto_28a
    nop

    nop

    move/from16 v16, v2

    move/from16 v17, v3

    move v4, v13

    move v5, v4

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_295
    :goto_295
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    nop

    nop

    nop

    nop

    nop

    move v4, v13

    move v5, v4

    move v1, v14

    move/from16 v2, v16

    move/from16 v3, v17

    const/4 v11, 0x1

    goto/16 :goto_37

    :cond_2a7
    return-object v0

    :cond_2a8
    :goto_2a8
    return-object v0
.end method

.method private static pathTokens(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    nop

    const-string v0, "([MmLlHhVvCcSsQqTtAaZz])"

    const-string v1, " $1 "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(\\.[0-9]+)\\."

    const-string v1, "$1 ."

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(?<![eE])-"

    const-string v1, " -"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2c

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I
    move-result-object v0
    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconRoles;->isActive([I)Z
    move-result v0
    if-nez v0, :render
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;
    move-result-object v1
    iget-object v2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->iconSlot:Ljava/lang/String;
    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokIconRoles;->activeTab(Landroid/graphics/drawable/Drawable$Callback;Ljava/lang/String;)Z
    move-result v0
    :render
    invoke-virtual {p0, p1, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->drawForState(Landroid/graphics/Canvas;Z)V
    return-void
.end method

.method public isStateful()Z
    .locals 1
    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->filledSlot:Ljava/lang/String;
    if-eqz v0, :idle
    const/4 v0, 0x1
    return v0
    :idle
    const/4 v0, 0x0
    return v0
.end method

.method protected onStateChange([I)Z
    .locals 1
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokIconDrawable;->isStateful()Z
    move-result v0
    if-eqz v0, :done
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
    :done
    return v0
.end method

.method public drawForState(Landroid/graphics/Canvas;Z)V
    .locals 3
    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;
    if-eqz p2, :idle
    iget-object v1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->filledSlot:Ljava/lang/String;
    if-eqz v1, :idle
    iget-object p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->filledIcon:Ldev/fotok/bridge/FoTokIconDrawable;
    if-nez p2, :filled
    new-instance p2, Ldev/fotok/bridge/FoTokIconDrawable;
    iget-object v2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->style:Ljava/lang/String;
    invoke-direct {p2, v2, v1}, Ldev/fotok/bridge/FoTokIconDrawable;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    iput-object p2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->filledIcon:Ldev/fotok/bridge/FoTokIconDrawable;
    :filled
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
    invoke-direct {p2, p1, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->drawPath(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    return-void
    :idle
    invoke-direct {p0, p1, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->drawPath(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    return-void
.end method

.method private drawPath(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 8

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a1

    iget-object v1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto/16 :goto_a1

    :cond_13
    iget-object v2, p0, Ldev/fotok/bridge/FoTokIconDrawable;->pathBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/4 v3, 0x0

    cmpg-float v4, v5, v3

    if-lez v4, :cond_a1

    cmpg-float v4, v6, v3

    if-lez v4, :cond_a1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, p0, Ldev/fotok/bridge/FoTokIconDrawable;->intrinsicWidth:I
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I
    move-result v3

    int-to-float v3, v3

    const v4, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v4

    iget v7, p0, Ldev/fotok/bridge/FoTokIconDrawable;->intrinsicHeight:I
    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I
    move-result v4

    int-to-float v4, v4

    const v7, 0x3f51eb85    # 0.82f

    mul-float/2addr v4, v7

    div-float/2addr v3, v5

    div-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v5, v3

    sub-float/2addr v7, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v7, v5

    add-float/2addr v4, v7

    iget v7, v2, Landroid/graphics/RectF;->left:F

    mul-float/2addr v7, v3

    sub-float/2addr v4, v7

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v6, v3

    sub-float/2addr v0, v6

    div-float/2addr v0, v5

    add-float/2addr v7, v0

    iget v0, v2, Landroid/graphics/RectF;->top:F

    mul-float/2addr v0, v3

    sub-float/2addr v7, v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    invoke-virtual {p1, v4, v7}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {p1, v1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void

    :cond_a1
    :goto_a1
    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    iget v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->intrinsicHeight:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    iget v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->intrinsicWidth:I

    return v0
.end method

.method public getIconSlot()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->iconSlot:Ljava/lang/String;

    return-object v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public matches(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->style:Ljava/lang/String;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconDrawable;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconDrawable;->iconSlot:Ljava/lang/String;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokIconDrawable;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x2d

    const/16 v1, 0x5f

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :goto_23
    return p1
.end method

.method public setAlpha(I)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokIconDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColor(I)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokIconDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokIconDrawable;->invalidateSelf()V

    return-void
.end method
