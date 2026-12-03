.class public final Ldev/fotok/bridge/FoTokFakeStreakClick;
.super Ljava/lang/Object;
.source "FoTokFakeStreakClick.java"

.implements Landroid/view/View$OnClickListener;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;,
        Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;
    }
.end annotation

.field private static final DEFAULT_DAYS:I = 0x168

.field private static final DEFAULT_DELAY_MS:I = 0x2710

.field private static final DEFAULT_LEVEL:I = 0x168

.field private static final KEY_DAYS:Ljava/lang/String; = "fotok.fake_streak.days"

.field private static final KEY_DELAY:Ljava/lang/String; = "fotok.fake_streak.delay"

.field private static final KEY_DIRECT:Ljava/lang/String; = "fotok.fake_streak.direct"

.field private static final KEY_EFFECT_FONT:Ljava/lang/String; = "fotok.fake_streak.effect_font"

.field private static final KEY_FAKE_LEVEL:Ljava/lang/String; = "fotok.fake_streak.fake_level"

.field private static final KEY_LEVEL:Ljava/lang/String; = "fotok.fake_streak.level"

.field private static final KEY_OPEN:Ljava/lang/String; = "fotok.fake_streak.open"

.field private static final KEY_PRELOAD:Ljava/lang/String; = "fotok.fake_streak.preload"

.field private static final KEY_UID:Ljava/lang/String; = "fotok.fake_streak.uid"

.field private static final PREFS_NAME:Ljava/lang/String; = "fotok"

.field private static final TAG:Ljava/lang/String; = "FoTokFakeStreak"

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick;->context:Landroid/content/Context;

    .line 49
    return-void
.end method

.method static synthetic access$000(Ldev/fotok/bridge/FoTokFakeStreakClick;Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;
    .registers 11

    .line 28
    invoke-direct/range {p0 .. p10}, Ldev/fotok/bridge/FoTokFakeStreakClick;->readState(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ldev/fotok/bridge/FoTokFakeStreakClick;Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V
    .registers 3

    .line 28
    invoke-direct {p0, p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->runFakeStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->invokeStoryStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 28
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 28
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .registers 6

    .line 477
    invoke-static {}, Ldev/fotok/bridge/FoTokFakeStreakClick;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 478
    const/4 v1, 0x0

    invoke-static {p0, p3}, Ldev/fotok/bridge/FoTokFakeStreakClick;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, v1, p0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 479
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    return-void
.end method

.method private static buildStoryStreakParam(Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)Ljava/lang/Object;
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 240
    move-object/from16 v0, p0

    const-string v1, "com.ss.android.ugc.aweme.profile.model.User"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 241
    invoke-static {v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->newInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/ugc/aweme/profile/model/User;

    iget-object v3, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/ss/android/ugc/aweme/profile/model/User;->setUid(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/ss/android/ugc/aweme/profile/model/User;->setSecUid(Ljava/lang/String;)V

    const-string v4, ""

    invoke-virtual {v2, v4}, Lcom/ss/android/ugc/aweme/profile/model/User;->setUniqueId(Ljava/lang/String;)V

    const-string v4, "Friend"

    invoke-virtual {v2, v4}, Lcom/ss/android/ugc/aweme/profile/model/User;->setNickname(Ljava/lang/String;)V

    invoke-static {v3}, Ldev/fotok/bridge/FoTokFakeStreakClick;->resolveImUser(Ljava/lang/String;)Lcom/ss/android/ugc/aweme/profile/model/User;

    move-result-object v4

    if-eqz v4, :cond_resolved_user

    move-object v2, v4

    :cond_resolved_user

    .line 242
    const-string v3, "com.ss.android.ugc.aweme.story.model.streaks.StoryStreakEnterEditParam"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 244
    const/16 v4, 0xd

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-class v6, Ljava/lang/String;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v6, v5, v9

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v10, 0x3

    aput-object v6, v5, v10

    const-class v6, Ljava/lang/String;

    const/4 v11, 0x4

    aput-object v6, v5, v11

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v12, 0x5

    aput-object v6, v5, v12

    const/4 v6, 0x6

    aput-object v1, v5, v6

    const-class v1, Ljava/lang/String;

    const/4 v13, 0x7

    aput-object v1, v5, v13

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v14, 0x8

    aput-object v1, v5, v14

    const-class v1, Ljava/lang/String;

    const/16 v15, 0x9

    aput-object v1, v5, v15

    const-class v1, Ljava/lang/String;

    const/16 v16, 0xa

    aput-object v1, v5, v16

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v17, 0xb

    aput-object v1, v5, v17

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v18, 0xc

    aput-object v1, v5, v18

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 258
    invoke-virtual {v1, v8}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 259
    iget v3, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    .line 262
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 263
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move/from16 v19, v6

    iget-object v6, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    move/from16 v20, v7

    iget v7, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->days:I

    .line 265
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move/from16 v21, v8

    iget-object v8, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    .line 268
    invoke-static/range {p1 .. p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v22

    move/from16 v23, v9

    iget-boolean v9, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->numUseEffectFont:Z

    .line 271
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget-boolean v0, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->fakeLevel:Z

    .line 272
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Object;

    const-string v24, "chat"

    aput-object v24, v4, v20

    const-string v20, "fotok_fake_story"

    aput-object v20, v4, v21

    aput-object v3, v4, v23

    aput-object v5, v4, v10

    aput-object v6, v4, v11

    aput-object v7, v4, v12

    aput-object v2, v4, v19

    aput-object v8, v4, v13

    aput-object v22, v4, v14

    const-string v2, ""

    aput-object v2, v4, v15

    const-string v2, ""

    aput-object v2, v4, v16

    aput-object v9, v4, v17

    aput-object v0, v4, v18

    .line 259
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static checkBox(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    .registers 4

    .line 465
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 466
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 467
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 468
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setGravity(I)V

    .line 469
    return-object v0
.end method

.method private static createFallbackPoster(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 410
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "fotok_streak"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 411
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_35

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_35

    .line 412
    :cond_18
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot create "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 414
    :cond_35
    :goto_35
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fake_streak_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 415
    const/16 v0, 0x780

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x438

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 416
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 417
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 418
    const/16 v4, 0x16

    const/16 v5, 0x12

    invoke-static {v5, v5, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 419
    const/16 v4, 0x5f

    const/16 v5, 0x3a

    const/16 v6, 0xff

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 420
    new-instance v4, Landroid/graphics/RectF;

    const v5, 0x44778000    # 990.0f

    const/high16 v6, 0x44a50000    # 1320.0f

    const/high16 v7, 0x42b40000    # 90.0f

    const/high16 v8, 0x43f00000    # 480.0f

    invoke-direct {v4, v7, v8, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v5, 0x42580000    # 54.0f

    invoke-virtual {v1, v4, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 421
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 422
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 423
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 424
    const/high16 v3, 0x43380000    # 184.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 425
    iget v3, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->days:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x44534000    # 845.0f

    const/high16 v5, 0x44070000    # 540.0f

    invoke-virtual {v1, v3, v5, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 426
    const/high16 v3, 0x42800000    # 64.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 427
    const-string v3, "day streak"

    const v4, 0x446d8000    # 950.0f

    invoke-virtual {v1, v3, v5, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 428
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 429
    const/high16 v3, 0x42280000    # 42.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 430
    iget-object p1, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    const v3, 0x4487a000    # 1085.0f

    invoke-virtual {v1, p1, v5, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 431
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 433
    :try_start_e3
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {v0, v1, v2, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_ea
    .catchall {:try_start_e3 .. :try_end_ea} :catchall_f6

    .line 435
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 436
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 437
    nop

    .line 438
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 435
    :catchall_f6
    move-exception p0

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 436
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 437
    throw p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 483
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private static findByName(Ljava/io/File;Ljava/lang/String;II)Ljava/io/File;
    .registers 9

    .line 384
    const/4 v0, 0x0

    if-eqz p0, :cond_47

    if-gt p2, p3, :cond_47

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_47

    .line 387
    :cond_c
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 388
    if-nez p0, :cond_13

    .line 389
    return-object v0

    .line 391
    :cond_13
    const/4 v1, 0x0

    move v2, v1

    :goto_15
    array-length v3, p0

    if-ge v2, v3, :cond_2e

    .line 392
    aget-object v3, p0, v2

    .line 393
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 394
    return-object v3

    .line 391
    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 397
    :cond_2e
    nop

    :goto_2f
    array-length v2, p0

    if-ge v1, v2, :cond_46

    .line 398
    aget-object v2, p0, v1

    .line 399
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_43

    .line 400
    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3, p3}, Ldev/fotok/bridge/FoTokFakeStreakClick;->findByName(Ljava/io/File;Ljava/lang/String;II)Ljava/io/File;

    move-result-object v2

    .line 401
    if-eqz v2, :cond_43

    .line 402
    return-object v2

    .line 397
    :cond_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 406
    :cond_46
    return-object v0

    .line 385
    :cond_47
    :goto_47
    return-object v0
.end method

.method private static findStoryAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 375
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "offlineX"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 376
    const/4 p0, 0x0

    const/16 v1, 0x9

    invoke-static {v0, p1, p0, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->findByName(Ljava/io/File;Ljava/lang/String;II)Ljava/io/File;

    move-result-object p0

    .line 377
    if-nez p0, :cond_16

    .line 378
    const/4 p0, 0x0

    return-object p0

    .line 380
    :cond_16
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findWithParam(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 296
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 297
    const/4 v1, 0x0

    move v2, v1

    :goto_6
    array-length v3, v0

    const/4 v4, 0x2

    const-string v5, "withParam"

    const/4 v6, 0x1

    if-ge v2, v3, :cond_35

    .line 298
    aget-object v3, v0, v2

    .line 299
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1a

    .line 300
    goto :goto_32

    .line 302
    :cond_1a
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 303
    array-length v7, v5

    if-ne v7, v4, :cond_32

    aget-object v4, v5, v1

    const-class v7, Ljava/lang/String;

    if-ne v4, v7, :cond_32

    aget-object v4, v5, v6

    const-class v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 304
    return-object v3

    .line 297
    :cond_32
    :goto_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 307
    :cond_35
    new-array v0, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v1

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v6

    invoke-virtual {p0, v5, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method private static input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;
    .registers 5

    .line 456
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 457
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 458
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 459
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 460
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 461
    return-object v0
.end method

.method private static invokeStoryStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 277
    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->buildStoryStreakParam(Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)Ljava/lang/Object;

    move-result-object v0

    .line 278
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 279
    const-string v2, "com.ss.android.ugc.aweme.story.streaks.StoryStreaksServiceImpl"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 281
    invoke-static {v2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->newInstance(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    .line 282
    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v6, 0x1

    aput-object v1, v5, v6

    const-string v1, "LIZIZ"

    invoke-virtual {v2, v1, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 283
    invoke-virtual {v1, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 284
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "legacy invoke uid="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " level="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " days="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->days:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " open="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " fake="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean p1, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->fakeLevel:Z

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FoTokFakeStreak"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    new-array p1, v4, [Ljava/lang/Object;

    aput-object p0, p1, v7

    aput-object v0, p1, v6

    invoke-virtual {v1, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    return-void
.end method

.method private static jsonEscape(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 355
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static assetsJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[{\"urls\":[\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\"],\"ai_generated_source\":\"\"}]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static manualStoryJson(Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)Ljava/lang/String;
    .registers 4

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"enter_from\":\"chat\",\"enter_method\":\"fotok_fake_story\",\"streak_level\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"message_count\":0,\"conversation_id\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    .line 342
    invoke-static {v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"muf_days_count\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->days:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"streak_user\":{\"uid\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    .line 345
    invoke-static {v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"sec_uid\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"unique_id\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"nickname\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Friend"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"},\"peer_uid\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->jsonEscape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"enter_by_click_post_btn\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"info_desc_font_path\":\"\",\"info_number_font_path\":\"\",\"is_num_use_effect_font\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->numUseEffectFont:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ",\"is_fake_level\":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean p0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->fakeLevel:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 337
    return-object p0
.end method

.method private static matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 473
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static newInstance(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 442
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 443
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 444
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static openVideoEdit(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 207
    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->buildStoryStreakParam(Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)Ljava/lang/Object;

    move-result-object v1

    .line 208
    invoke-static {v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->toGsonJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 209
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_15

    .line 210
    :cond_11
    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->manualStoryJson(Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)Ljava/lang/String;

    move-result-object v1

    .line 212
    :cond_15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "post_pattern_level"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    invoke-static {v3}, Ldev/fotok/bridge/FoTokFakeStreakClick;->visualLevel(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->findStoryAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 213
    if-nez v2, :cond_3e

    .line 214
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->createFallbackPoster(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)Ljava/lang/String;

    move-result-object v2

    .line 216
    :cond_3e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "storystreak_fire"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    invoke-static {v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->visualLevel(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokFakeStreakClick;->findStoryAsset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 220
    if-nez v4, :cond_6b

    .line 221
    const-string v4, ""

    .line 223
    :cond_6b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fotok_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 227
    # Open the concrete handler route with params normally added by OpenVideoEditAction.
    const-string p1, "//open_eit_page_handle"

    invoke-static {p0, p1}, Lcom/bytedance/router/SmartRouter;->buildRoute(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    move-result-object p0

    .line 230
    const-string p1, "shoot_way"

    const-string v5, "streaks_to_story"

    invoke-virtual {p0, p1, v5}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    .line 231
    const-string p1, "media_path"

    invoke-virtual {p0, p1, v2}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    .line 232
    const-string p1, "creation_id"

    invoke-virtual {p0, p1, v3}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    .line 233
    const-string p1, "story_streak_data"

    invoke-virtual {p0, p1, v1}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    .line 234
    const-string p1, "story_streak_gif_path"

    invoke-virtual {p0, p1, v4}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    const-string p1, "type"

    const-string v5, "normal"

    invoke-virtual {p0, p1, v5}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/router/SmartRoute;

    const-string p1, "from_deeplink"

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/router/SmartRoute;->withParam(Ljava/lang/String;Z)Lcom/bytedance/router/SmartRoute;

    const-string p1, "FoTokFakeStreak"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "open edit handler route media="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v0, " gif="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v0, " jsonLen="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v0, " creation="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    invoke-virtual {p0}, Lcom/bytedance/router/SmartRoute;->open()V

    const-string p0, "FoTokFakeStreak"

    const-string p1, "open edit handler route open() returned"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    return-void
.end method

.method public static openPreloadedOrInvoke(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->invokeStoryStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V

    return-void
.end method

.method private static parseInt(Landroid/widget/EditText;I)I
    .registers 2

    .line 449
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    return p0

    .line 450
    :catchall_11
    move-exception p0

    .line 451
    return p1
.end method

.method private readState(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;
    .registers 22

    .line 144
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 145
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_19

    .line 146
    const-string p2, "UID \u043f\u0443\u0441\u0442\u043e\u0439"

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 147
    const/4 p1, 0x0

    return-object p1

    .line 149
    :cond_19
    const/16 p2, 0x168

    invoke-static {p3, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->parseInt(Landroid/widget/EditText;I)I

    move-result v2

    .line 150
    invoke-static {p4, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->parseInt(Landroid/widget/EditText;I)I

    move-result v3

    .line 151
    const/16 p2, 0x2710

    move-object/from16 v0, p5

    invoke-static {v0, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->parseInt(Landroid/widget/EditText;I)I

    move-result p2

    const/4 v10, 0x0

    invoke-static {v10, p2}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 152
    new-instance v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;

    .line 157
    invoke-virtual/range {p6 .. p6}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    .line 158
    invoke-virtual/range {p7 .. p7}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    .line 159
    invoke-virtual/range {p8 .. p8}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v7

    .line 160
    invoke-virtual/range {p9 .. p9}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v8

    .line 161
    invoke-virtual/range {p10 .. p10}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v9

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;-><init>(Ljava/lang/String;IIIZZZZZ)V

    .line 163
    const-string p2, "fotok"

    invoke-virtual {p1, p2, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 164
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    .line 165
    const-string v1, "fotok.fake_streak.uid"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    .line 166
    const-string v1, "fotok.fake_streak.level"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->days:I

    .line 167
    const-string v1, "fotok.fake_streak.days"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->delayMs:I

    .line 168
    const-string v1, "fotok.fake_streak.delay"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->directOpen:Z

    .line 169
    const-string v1, "fotok.fake_streak.direct"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->preload:Z

    .line 170
    const-string v1, "fotok.fake_streak.preload"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->openPreview:Z

    .line 171
    const-string v1, "fotok.fake_streak.open"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->fakeLevel:Z

    .line 172
    const-string v1, "fotok.fake_streak.fake_level"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean p2, v0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->numUseEffectFont:Z

    .line 173
    const-string v1, "fotok.fake_streak.effect_font"

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 174
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 175
    return-object v0
.end method

.method private static resolveImUser(Ljava/lang/String;)Lcom/ss/android/ugc/aweme/profile/model/User;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method private resolveContext(Landroid/view/View;)Landroid/content/Context;
    .registers 3

    .line 61
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick;->context:Landroid/content/Context;

    if-eqz v0, :cond_7

    .line 62
    iget-object p1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick;->context:Landroid/content/Context;

    return-object p1

    .line 64
    :cond_7
    if-eqz p1, :cond_e

    .line 65
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    return-object p1

    .line 67
    :cond_e
    const/4 p1, 0x0

    return-object p1
.end method

.method private static stringMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 543
    const/4 v0, 0x0

    if-eqz p0, :cond_18

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    return v0

    :cond_11
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_18
    return v0
.end method

.method private runFakeStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V
    .registers 7

    .line 180
    :try_start_0
    iget-boolean v0, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->directOpen:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_preload_decision

    .line 185
    :cond_d
    iget-boolean v0, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->preload:Z

    :goto_preload_decision
    const/4 v1, 0x0

    if-eqz v0, :cond_4c

    .line 186
    invoke-static {p1, p2, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->invokeStoryStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Preload \u0437\u0430\u043f\u0443\u0449\u0435\u043d, open \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->delayMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 188
    iget-boolean v0, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->openPreview:Z

    if-nez v0, :goto_schedule_open

    iget-boolean v0, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->directOpen:Z

    :goto_schedule_open
    if-eqz v0, :cond_4b

    .line 189
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;

    invoke-direct {v1, p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;-><init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V

    iget p2, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->delayMs:I

    int-to-long v2, p2

    .line 190
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 192
    :cond_4b
    return-void

    .line 194
    :cond_4c
    iget-boolean v0, p2, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->openPreview:Z

    if-eqz v0, :cond_5a

    .line 195
    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->invokeStoryStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V

    .line 196
    const-string p2, "Open \u0432\u044b\u0437\u0432\u0430\u043d"

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_62

    .line 198
    :cond_5a
    invoke-static {p1, p2, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->invokeStoryStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;Z)V

    .line 199
    const-string p2, "Preload \u0432\u044b\u0437\u0432\u0430\u043d"

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_62
    .catchall {:try_start_0 .. :try_end_62} :catchall_63

    .line 203
    :goto_62
    goto :goto_69

    .line 201
    :catchall_63
    move-exception p2

    .line 202
    const-string v0, "Fake Streak Error"

    invoke-static {p1, v0, p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 204
    :goto_69
    return-void
.end method

.method private static showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .line 492
    invoke-static {p2}, Ldev/fotok/bridge/FoTokFakeStreakClick;->unwrap(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p2

    .line 493
    const-string v0, "FoTokFakeStreak"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 495
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 496
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 497
    invoke-virtual {p0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 498
    const-string p1, "OK"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 499
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 500
    return-void
.end method

.method private showForm(Landroid/content/Context;)V
    .registers 16

    .line 71
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 72
    nop

    .line 73
    const-string v3, "fotok.fake_streak.uid"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 72
    const-string v4, "UID / conversation_id"

    const/4 v5, 0x1

    invoke-static {p1, v4, v3, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v3

    .line 74
    nop

    .line 75
    const-string v4, "fotok.fake_streak.level"

    const/16 v6, 0x168

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 74
    const-string v7, "streak_level"

    invoke-static {p1, v7, v4, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v4

    .line 76
    nop

    .line 77
    const-string v7, "fotok.fake_streak.days"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 76
    const-string v7, "muf_days_count"

    invoke-static {p1, v7, v6, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 78
    nop

    .line 79
    const-string v7, "fotok.fake_streak.delay"

    const/16 v8, 0x2710

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    .line 78
    const-string v8, "legacy delay ms"

    invoke-static {p1, v8, v7, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->input(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v7

    .line 80
    nop

    .line 81
    const-string v8, "fotok.fake_streak.direct"

    invoke-interface {v0, v8, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 80
    const-string v9, "\u041f\u0440\u044f\u043c\u043e \u043e\u0442\u043a\u0440\u044b\u0442\u044c openVideoEdit"

    invoke-static {p1, v9, v8}, Ldev/fotok/bridge/FoTokFakeStreakClick;->checkBox(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v8

    .line 82
    nop

    .line 83
    const-string v9, "fotok.fake_streak.preload"

    invoke-interface {v0, v9, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    .line 82
    const-string v10, "Legacy preload \u0447\u0435\u0440\u0435\u0437 LIZIZ"

    invoke-static {p1, v10, v9}, Ldev/fotok/bridge/FoTokFakeStreakClick;->checkBox(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v9

    .line 84
    nop

    .line 85
    const-string v10, "fotok.fake_streak.open"

    invoke-interface {v0, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    .line 84
    const-string v11, "Legacy open preview"

    invoke-static {p1, v11, v10}, Ldev/fotok/bridge/FoTokFakeStreakClick;->checkBox(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v10

    .line 86
    nop

    .line 87
    const-string v11, "fotok.fake_streak.fake_level"

    invoke-interface {v0, v11, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 86
    const-string v12, "is_fake_level"

    invoke-static {p1, v12, v11}, Ldev/fotok/bridge/FoTokFakeStreakClick;->checkBox(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v11

    .line 88
    nop

    .line 89
    const-string v12, "fotok.fake_streak.effect_font"

    invoke-interface {v0, v12, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 88
    const-string v12, "is_num_use_effect_font"

    invoke-static {p1, v12, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->checkBox(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v0

    .line 91
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 92
    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 93
    const/16 v5, 0x12

    invoke-static {p1, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 94
    div-int/lit8 v13, v5, 0x2

    invoke-virtual {v12, v5, v13, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 95
    invoke-static {}, Ldev/fotok/bridge/FoTokFakeStreakClick;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    const/16 v1, 0x8

    invoke-static {p1, v12, v4, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 97
    invoke-static {p1, v12, v6, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 98
    const/16 v5, 0xa

    invoke-static {p1, v12, v8, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 99
    const/4 v5, 0x4

    invoke-static {p1, v12, v9, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 100
    invoke-static {p1, v12, v10, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 101
    invoke-static {p1, v12, v11, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 102
    invoke-static {p1, v12, v0, v5}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 103
    invoke-static {p1, v12, v7, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->addWithTopMargin(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 105
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v1, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 107
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 108
    const-string v12, "Fake \u0438\u0441\u0442\u043e\u0440\u0438\u044f \u043f\u0440\u043e \u0441\u0435\u0440\u0438\u0439\u0447\u0438\u043a"

    invoke-virtual {v5, v12}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 109
    invoke-virtual {v5, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v12

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v0

    new-instance v0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v11}, Ldev/fotok/bridge/FoTokFakeStreakClick$1;-><init>(Ldev/fotok/bridge/FoTokFakeStreakClick;Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    .line 110
    const-string v1, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c"

    invoke-virtual {v12, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 129
    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 130
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 131
    return-void
.end method

.method private static showMessage(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 487
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 488
    const-string p0, "FoTokFakeStreak"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    return-void
.end method

.method private static toGsonJson(Ljava/lang/Object;)Ljava/lang/String;
    .registers 10

    .line 312
    :try_start_0
    const-string v0, "com.google.gson.Gson"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 313
    const-string v2, "toJson"

    const-string v3, "LJIILL"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 314
    move v3, v1

    :goto_1c
    const/4 v4, 0x2

    if-ge v3, v4, :cond_58

    .line 315
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    .line 316
    move v5, v1

    :goto_28
    array-length v6, v4

    if-ge v5, v6, :cond_55

    .line 317
    aget-object v6, v4, v5

    .line 318
    aget-object v7, v2, v3

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3a

    .line 319
    goto :goto_52

    .line 321
    :cond_3a
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x1

    if-eq v7, v8, :cond_43

    .line 322
    goto :goto_52

    .line 324
    :cond_43
    new-array v7, v8, [Ljava/lang/Object;

    aput-object p0, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 325
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_52

    .line 326
    check-cast v6, Ljava/lang/String;
    :try_end_51
    .catchall {:try_start_0 .. :try_end_51} :catchall_59

    return-object v6

    .line 316
    :cond_52
    :goto_52
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 314
    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 332
    :cond_58
    goto :goto_61

    .line 330
    :catchall_59
    move-exception p0

    .line 331
    const-string v0, "FoTokFakeStreak"

    const-string v1, "gson json failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 333
    :goto_61
    const/4 p0, 0x0

    return-object p0
.end method

.method private static unwrap(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .registers 3

    .line 503
    nop

    .line 504
    :goto_1
    instance-of v0, p0, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v0, :cond_13

    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/InvocationTargetException;

    .line 505
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 506
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_1

    .line 508
    :cond_13
    return-object p0
.end method

.method private static visualLevel(I)I
    .registers 2

    .line 359
    const/16 v0, 0x12c

    if-lt p0, v0, :cond_6

    .line 360
    const/4 p0, 0x5

    return p0

    .line 362
    :cond_6
    const/16 v0, 0xc8

    if-lt p0, v0, :cond_c

    .line 363
    const/4 p0, 0x4

    return p0

    .line 365
    :cond_c
    const/16 v0, 0x64

    if-lt p0, v0, :cond_12

    .line 366
    const/4 p0, 0x3

    return p0

    .line 368
    :cond_12
    const/16 v0, 0x1e

    if-lt p0, v0, :cond_18

    .line 369
    const/4 p0, 0x2

    return p0

    .line 371
    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private static withParam(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 290
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->findWithParam(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 291
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 292
    if-nez p1, :cond_18

    goto :goto_19

    :cond_18
    move-object p0, p1

    :goto_19
    return-object p0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 53
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->resolveContext(Landroid/view/View;)Landroid/content/Context;

    move-result-object p1

    .line 54
    if-nez p1, :cond_7

    .line 55
    return-void

    .line 57
    :cond_7
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->showForm(Landroid/content/Context;)V

    .line 58
    return-void
.end method
