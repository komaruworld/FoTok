.class final Ldev/fotok/bridge/FoTokIconRoles;
.super Ljava/lang/Object;
.source "FoTokIconRoles.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static activeTab(Landroid/graphics/drawable/Drawable$Callback;Ljava/lang/String;)Z
    .registers 4

    instance-of v0, p0, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_3c

    const-string v0, "bottom_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_3c

    :cond_e
    check-cast p0, Landroid/view/View;

    move p1, v1

    :goto_11
    const/4 v0, 0x4

    if-ge p1, v0, :cond_3b

    invoke-virtual {p0}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-nez v0, :cond_39

    invoke-virtual {p0}, Landroid/view/View;->isActivated()Z

    move-result v0

    if-nez v0, :cond_39

    invoke-virtual {p0}, Landroid/view/View;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_39

    :cond_27
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-nez v0, :cond_30

    goto :goto_3b

    :cond_30
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    add-int/lit8 p1, p1, 0x1

    goto :goto_11

    :cond_39
    :goto_39
    const/4 p0, 0x1

    return p0

    :cond_3b
    :goto_3b
    return v1

    :cond_3c
    :goto_3c
    return v1
.end method

.method static filledSlot(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "ui_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-eqz v1, :cond_2a

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    rem-int/lit8 v1, p0, 0x6

    if-nez v1, :cond_29

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/2addr p0, v2

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_29
    return-object v3

    :cond_2a
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_c4

    :cond_31
    goto/16 :goto_a4

    :sswitch_33
    const-string v0, "profile_favorites_bookmark"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/16 v2, 0xa

    goto/16 :goto_a5

    :sswitch_3f
    const-string v0, "bottom_profile"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v2, 0x4

    goto :goto_a5

    :sswitch_49
    const-string v0, "video_share"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/16 v2, 0x8

    goto :goto_a5

    :sswitch_54
    const-string v0, "bottom_friends"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v2, 0x2

    goto :goto_a5

    :sswitch_5e
    const-string v0, "video_bookmark"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v2, 0x6

    goto :goto_a5

    :sswitch_68
    const-string v0, "bottom_home"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v2, 0x0

    goto :goto_a5

    :sswitch_72
    const-string v0, "profile_liked_heart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/16 v2, 0x9

    goto :goto_a5

    :sswitch_7d
    const-string v0, "video_comment"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v2, 0x7

    goto :goto_a5

    :sswitch_87
    const-string v0, "video_like"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v2, 0x5

    goto :goto_a5

    :sswitch_91
    const-string v0, "bottom_inbox"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    move v2, v4

    goto :goto_a5

    :sswitch_9b
    const-string v0, "bottom_discover"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    goto :goto_a5

    :goto_a4
    const/4 v2, -0x1

    :goto_a5
    packed-switch v2, :pswitch_data_f2

    return-object v3

    :pswitch_a9
    const-string p0, "video_bookmark_filled"

    return-object p0

    :pswitch_ac
    const-string p0, "video_like_filled"

    return-object p0

    :pswitch_af
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_filled"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_c4
    .sparse-switch
        -0x72dcb083 -> :sswitch_9b
        -0x65ca6c8e -> :sswitch_91
        -0x60721725 -> :sswitch_87
        -0x4e8d0165 -> :sswitch_7d
        -0x408aec62 -> :sswitch_72
        -0x2451498d -> :sswitch_68
        0x185c9c7a -> :sswitch_5e
        0x4b9d2f81 -> :sswitch_54
        0x52913f1b -> :sswitch_49
        0x5cf06f95 -> :sswitch_3f
        0x627dc074 -> :sswitch_33
    .end sparse-switch

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_af
        :pswitch_ac
        :pswitch_a9
    .end packed-switch
.end method

.method static fits(Landroid/view/View;Ljava/lang/String;)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    :goto_13
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    goto :goto_22

    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    :goto_22
    if-eqz v0, :cond_2c

    if-gtz v1, :cond_28

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_28
    if-gtz v2, :cond_2c

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_2c
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const-string v3, "bottom_create"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_48

    const/16 p1, 0x60

    goto :goto_4a

    :cond_48
    const/16 p1, 0x48

    :goto_4a
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    if-lt v1, v0, :cond_5a

    if-lt v2, v0, :cond_5a

    if-gt v1, p0, :cond_5a

    if-gt v2, p0, :cond_5a

    const/4 p0, 0x1

    goto :goto_5b

    :cond_5a
    const/4 p0, 0x0

    :goto_5b
    return p0
.end method

.method static forResource(Ljava/lang/String;)Ljava/lang/String;
    .registers 25

    move-object/from16 v0, p0

    const-string v1, "icon_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    return-object v2

    :cond_c
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "color_"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_437

    const-string v3, "bitmap_"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_437

    const-string v3, "_color_"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_437

    const-string v3, "tiktok_"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    goto/16 :goto_437

    :cond_33
    const/16 v3, 0x5f

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, 0x0

    if-gez v4, :cond_3e

    move-object v4, v0

    goto :goto_42

    :cond_3e
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :goto_42
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/16 v7, 0xc

    const/16 v8, 0xa

    const/16 v9, 0xe

    const/4 v10, 0x6

    const/16 v11, 0x15

    const/16 v12, 0x13

    const/16 v13, 0x11

    const/16 v14, 0x10

    const/16 v15, 0x14

    const/16 v16, 0x8

    const/16 v17, 0xf

    const/16 v18, 0x2

    const/16 v19, 0x9

    const/16 v20, 0x3

    const/16 v21, 0xd

    const/16 v22, -0x1

    const/16 v23, 0x1

    const/4 v1, 0x4

    sparse-switch v6, :sswitch_data_438

    :cond_6b
    goto/16 :goto_15f

    :sswitch_6d
    const-string v6, "shopify"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    const/16 v4, 0xb

    goto/16 :goto_161

    :sswitch_79
    const-string v6, "whatsapp"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    const/16 v4, 0x12

    goto/16 :goto_161

    :sswitch_85
    const-string v6, "discord"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v1

    goto/16 :goto_161

    :sswitch_90
    const-string v6, "facebook"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    const/4 v4, 0x5

    goto/16 :goto_161

    :sswitch_9b
    const-string v6, "kakaotalk"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    const/4 v4, 0x7

    goto/16 :goto_161

    :sswitch_a6
    const-string v6, "snapchat"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v7

    goto/16 :goto_161

    :sswitch_b1
    const-string v6, "playstation"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v8

    goto/16 :goto_161

    :sswitch_bc
    const-string v6, "steam"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v9

    goto/16 :goto_161

    :sswitch_c7
    const-string v6, "apple"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v23

    goto/16 :goto_161

    :sswitch_d3
    const-string v6, "instagram"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v10

    goto/16 :goto_161

    :sswitch_de
    const-string v6, "zalo"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v11

    goto/16 :goto_161

    :sswitch_e9
    const-string v6, "xbox"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v12

    goto/16 :goto_161

    :sswitch_f4
    const-string v6, "vk"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v13

    goto/16 :goto_161

    :sswitch_ff
    const-string v6, "android"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v5

    goto :goto_161

    :sswitch_109
    const-string v6, "twitter"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v14

    goto :goto_161

    :sswitch_113
    const-string v6, "youtube"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move v4, v15

    goto :goto_161

    :sswitch_11d
    const-string v6, "lemon8"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v16

    goto :goto_161

    :sswitch_128
    const-string v6, "telegram"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v17

    goto :goto_161

    :sswitch_133
    const-string v6, "capcut"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v18

    goto :goto_161

    :sswitch_13e
    const-string v6, "messenger"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v19

    goto :goto_161

    :sswitch_149
    const-string v6, "chromecast"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v20

    goto :goto_161

    :sswitch_154
    const-string v6, "spotify"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6b

    move/from16 v4, v21

    goto :goto_161

    :goto_15f
    move/from16 v4, v22

    :goto_161
    packed-switch v4, :pswitch_data_492

    const-string v4, "2pt_"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_176

    const-string v4, "3pt_"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17a

    goto :goto_176

    :pswitch_175
    return-object v2

    :cond_176
    :goto_176
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_17a
    const-string v4, "_ltr"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_18b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_18b
    const-string v4, "_fill"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_19e

    const-string v4, "_filled"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19c

    goto :goto_19e

    :cond_19c
    move v4, v5

    goto :goto_1a0

    :cond_19e
    :goto_19e
    move/from16 v4, v23

    :goto_1a0
    if-eqz v4, :cond_1aa

    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    invoke-virtual {v0, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_1aa
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_4c2

    :cond_1b1
    goto/16 :goto_3c4

    :sswitch_1b3
    const-string v1, "n_comment"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x17

    goto/16 :goto_3c6

    :sswitch_1bf
    const-string v1, "bookmark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v15

    goto/16 :goto_3c6

    :sswitch_1ca
    const-string v1, "tab_inbox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v19

    goto/16 :goto_3c6

    :sswitch_1d6
    const-string v1, "tab_heart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v12

    goto/16 :goto_3c6

    :sswitch_1e1
    const-string v1, "database"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x29

    goto/16 :goto_3c6

    :sswitch_1ed
    const-string v1, "tab_live_tv"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v17

    goto/16 :goto_3c6

    :sswitch_1f9
    const-string v1, "tab_bottom_home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v5

    goto/16 :goto_3c6

    :sswitch_204
    const-string v1, "translate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x24

    goto/16 :goto_3c6

    :sswitch_210
    const-string v1, "download_arrow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x2c

    goto/16 :goto_3c6

    :sswitch_21c
    const-string v3, "compass"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b1

    goto/16 :goto_3c6

    :sswitch_226
    const-string v1, "comment"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v11

    goto/16 :goto_3c6

    :sswitch_231
    const-string v1, "history"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x27

    goto/16 :goto_3c6

    :sswitch_23d
    const-string v1, "map_pin"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x1e

    goto/16 :goto_3c6

    :sswitch_249
    const-string v1, "three_line_horizontal"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x22

    goto/16 :goto_3c6

    :sswitch_255
    const-string v1, "tab_account"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0xb

    goto/16 :goto_3c6

    :sswitch_261
    const-string v1, "tab_explore"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v10

    goto/16 :goto_3c6

    :sswitch_26c
    const-string v1, "inbox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/4 v1, 0x7

    goto/16 :goto_3c6

    :sswitch_277
    const-string v1, "house"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v18

    goto/16 :goto_3c6

    :sswitch_283
    const-string v1, "heart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v13

    goto/16 :goto_3c6

    :sswitch_28e
    const-string v1, "plus"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v21

    goto/16 :goto_3c6

    :sswitch_29a
    const-string v1, "menu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x21

    goto/16 :goto_3c6

    :sswitch_2a6
    const-string v1, "lock"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x1b

    goto/16 :goto_3c6

    :sswitch_2b2
    const-string v1, "like"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x12

    goto/16 :goto_3c6

    :sswitch_2be
    const-string v1, "eye"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x1c

    goto/16 :goto_3c6

    :sswitch_2ca
    const-string v1, "ads"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x2b

    goto/16 :goto_3c6

    :sswitch_2d6
    const-string v1, "arrow_turn_up_right"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x19

    goto/16 :goto_3c6

    :sswitch_2e2
    const-string v1, "person_plus"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x1f

    goto/16 :goto_3c6

    :sswitch_2ee
    const-string v1, "tab_bottom_create"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v7

    goto/16 :goto_3c6

    :sswitch_2f9
    const-string v1, "globe_language"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x23

    goto/16 :goto_3c6

    :sswitch_305
    const-string v1, "tab_bottom_inbox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v16

    goto/16 :goto_3c6

    :sswitch_311
    const-string v1, "x_mark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x1d

    goto/16 :goto_3c6

    :sswitch_31d
    const-string v1, "wallet"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x20

    goto/16 :goto_3c6

    :sswitch_329
    const-string v1, "tab_live"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v9

    goto/16 :goto_3c6

    :sswitch_334
    const-string v1, "tab_home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v23

    goto/16 :goto_3c6

    :sswitch_340
    const-string v1, "magnifying_glass"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v14

    goto/16 :goto_3c6

    :sswitch_34b
    const-string v1, "repost"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x1a

    goto/16 :goto_3c6

    :sswitch_357
    const-string v1, "comment_large"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x16

    goto/16 :goto_3c6

    :sswitch_363
    const-string v1, "accessibility_settings"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x2d

    goto :goto_3c6

    :sswitch_36e
    const-string v1, "tab_bottom_profile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move v1, v8

    goto :goto_3c6

    :sswitch_378
    const-string v1, "tab_bottom_friends"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    move/from16 v1, v20

    goto :goto_3c6

    :sswitch_383
    const-string v1, "bubble_ellipsis_right"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x18

    goto :goto_3c6

    :sswitch_38e
    const-string v1, "dark_mode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x25

    goto :goto_3c6

    :sswitch_399
    const-string v1, "storage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x28

    goto :goto_3c6

    :sswitch_3a4
    const-string v1, "activity_history"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x26

    goto :goto_3c6

    :sswitch_3af
    const-string v1, "advertising"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/16 v1, 0x2a

    goto :goto_3c6

    :sswitch_3ba
    const-string v1, "tab_discover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b1

    const/4 v1, 0x5

    goto :goto_3c6

    :goto_3c4
    move/from16 v1, v22

    :goto_3c6
    packed-switch v1, :pswitch_data_57c

    invoke-static {v0, v4}, Ldev/fotok/bridge/FoTokInterfaceGlyphs;->slot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_434

    goto :goto_436

    :pswitch_3d0
    const-string v0, "settings_accessibility"

    return-object v0

    :pswitch_3d3
    const-string v0, "settings_download"

    return-object v0

    :pswitch_3d6
    const-string v0, "settings_ads"

    return-object v0

    :pswitch_3d9
    const-string v0, "settings_storage"

    return-object v0

    :pswitch_3dc
    const-string v0, "settings_activity"

    return-object v0

    :pswitch_3df
    const-string v0, "settings_display"

    return-object v0

    :pswitch_3e2
    const-string v0, "settings_language"

    return-object v0

    :pswitch_3e5
    const-string v0, "profile_menu"

    return-object v0

    :pswitch_3e8
    const-string v0, "balance_wallet"

    return-object v0

    :pswitch_3eb
    const-string v0, "composer_person_add"

    return-object v0

    :pswitch_3ee
    const-string v0, "composer_location"

    return-object v0

    :pswitch_3f1
    const-string v0, "common_close"

    return-object v0

    :pswitch_3f4
    const-string v0, "profile_views"

    return-object v0

    :pswitch_3f7
    const-string v0, "profile_private_lock"

    return-object v0

    :pswitch_3fa
    const-string v0, "profile_reposts"

    return-object v0

    :pswitch_3fd
    const-string v0, "video_share"

    goto :goto_41e

    :pswitch_400
    const-string v0, "video_comment"

    goto :goto_41e

    :pswitch_403
    const-string v0, "video_bookmark"

    goto :goto_41e

    :pswitch_406
    const-string v0, "video_like"

    goto :goto_41e

    :pswitch_409
    const-string v0, "top_search"

    return-object v0

    :pswitch_40c
    const-string v0, "top_live"

    return-object v0

    :pswitch_40f
    return-object v2

    :pswitch_410
    const-string v0, "bottom_profile"

    goto :goto_41e

    :pswitch_413
    const-string v0, "bottom_inbox"

    goto :goto_41e

    :pswitch_416
    const-string v0, "bottom_discover"

    goto :goto_41e

    :pswitch_419
    const-string v0, "bottom_friends"

    goto :goto_41e

    :pswitch_41c
    const-string v0, "bottom_home"

    :goto_41e
    if-eqz v4, :cond_433

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_filled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_433
    return-object v0

    :cond_434
    const-string v0, "original_glyph"

    :goto_436
    return-object v0

    :cond_437
    :goto_437
    return-object v2

    :sswitch_data_438
    .sparse-switch
        -0x77221946 -> :sswitch_154
        -0x59f47f47 -> :sswitch_149
        -0x559944ed -> :sswitch_13e
        -0x5184e6d0 -> :sswitch_133
        -0x511716ff -> :sswitch_128
        -0x41f21c5b -> :sswitch_11d
        -0x3b1cd4dd -> :sswitch_113
        -0x369e558d -> :sswitch_109
        -0x3357c991 -> :sswitch_ff
        0xeb5 -> :sswitch_f4
        0x380a53 -> :sswitch_e9
        0x38eeea -> :sswitch_de
        0x1b907b2 -> :sswitch_d3
        0x58b835a -> :sswitch_c7
        0x68ad150 -> :sswitch_bc
        0x9523380 -> :sswitch_b1
        0x10f38e22 -> :sswitch_a6
        0x1cffa3ef -> :sswitch_9b
        0x1da19ac6 -> :sswitch_90
        0x639f3d2c -> :sswitch_85
        0x73526992 -> :sswitch_79
        0x7b355046 -> :sswitch_6d
    .end sparse-switch

    :pswitch_data_492
    .packed-switch 0x0
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
        :pswitch_175
    .end packed-switch

    :sswitch_data_4c2
    .sparse-switch
        -0x7f0e5ead -> :sswitch_3ba
        -0x7ad028dc -> :sswitch_3af
        -0x7485009c -> :sswitch_3a4
        -0x704fbd85 -> :sswitch_399
        -0x6e67c334 -> :sswitch_38e
        -0x68048abf -> :sswitch_383
        -0x5fa7de95 -> :sswitch_378
        -0x4e549e81 -> :sswitch_36e
        -0x475a3c0c -> :sswitch_363
        -0x425876a5 -> :sswitch_357
        -0x37b3aaad -> :sswitch_34b
        -0x3716c5a2 -> :sswitch_340
        -0x36149cb7 -> :sswitch_334
        -0x3612e0aa -> :sswitch_329
        -0x2f65ac07 -> :sswitch_31d
        -0x2dccb5cc -> :sswitch_311
        -0x2a080824 -> :sswitch_305
        -0x24b89a96 -> :sswitch_2f9
        -0x20fc899a -> :sswitch_2ee
        -0x195f87bc -> :sswitch_2e2
        -0xfb77cbc -> :sswitch_2d6
        0x178b0 -> :sswitch_2ca
        0x18a31 -> :sswitch_2be
        0x32af97 -> :sswitch_2b2
        0x32c52b -> :sswitch_2a6
        0x33155f -> :sswitch_29a
        0x348d9a -> :sswitch_28e
        0x5e8f046 -> :sswitch_283
        0x5edc720 -> :sswitch_277
        0x5fb2286 -> :sswitch_26c
        0x82efbe9 -> :sswitch_261
        0x100a8b83 -> :sswitch_255
        0x202170ae -> :sswitch_249
        0x31e47832 -> :sswitch_23d
        0x373fe494 -> :sswitch_231
        0x38a5ee5f -> :sswitch_226
        0x38a73d12 -> :sswitch_21c
        0x39dd1992 -> :sswitch_210
        0x3ec0f14e -> :sswitch_204
        0x51391cc9 -> :sswitch_1f9
        0x61330c0b -> :sswitch_1ed
        0x6aa9117b -> :sswitch_1e1
        0x737c4f1c -> :sswitch_1d6
        0x738e815c -> :sswitch_1ca
        0x7787a536 -> :sswitch_1bf
        0x7a9d478e -> :sswitch_1b3
    .end sparse-switch

    :pswitch_data_57c
    .packed-switch 0x0
        :pswitch_41c
        :pswitch_41c
        :pswitch_41c
        :pswitch_419
        :pswitch_416
        :pswitch_416
        :pswitch_416
        :pswitch_413
        :pswitch_413
        :pswitch_413
        :pswitch_410
        :pswitch_410
        :pswitch_40f
        :pswitch_40f
        :pswitch_40c
        :pswitch_40c
        :pswitch_409
        :pswitch_406
        :pswitch_406
        :pswitch_406
        :pswitch_403
        :pswitch_400
        :pswitch_400
        :pswitch_400
        :pswitch_400
        :pswitch_3fd
        :pswitch_3fa
        :pswitch_3f7
        :pswitch_3f4
        :pswitch_3f1
        :pswitch_3ee
        :pswitch_3eb
        :pswitch_3e8
        :pswitch_3e5
        :pswitch_3e5
        :pswitch_3e2
        :pswitch_3e2
        :pswitch_3df
        :pswitch_3dc
        :pswitch_3dc
        :pswitch_3d9
        :pswitch_3d9
        :pswitch_3d6
        :pswitch_3d6
        :pswitch_3d3
        :pswitch_3d0
    .end packed-switch
.end method

.method static heightDp(Ljava/lang/String;)I
    .registers 2

    const-string v0, "bottom_create"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 p0, 0x18

    goto :goto_f

    :cond_b
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconRoles;->widthDp(Ljava/lang/String;)I

    move-result p0

    :goto_f
    return p0
.end method

.method static isActive([I)Z
    .registers 6

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_21

    aget v3, p0, v2

    const v4, 0x10100a7

    if-eq v3, v4, :cond_1f

    const v4, 0x10100a1

    if-eq v3, v4, :cond_1f

    const v4, 0x10102fe

    if-eq v3, v4, :cond_1f

    const v4, 0x10100a0

    if-ne v3, v4, :cond_1c

    goto :goto_1f

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0

    :cond_21
    return v1
.end method

.method static visibleBounds(Landroid/graphics/Path;)Landroid/graphics/RectF;
    .registers 6

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x1

    if-lt v1, v2, :cond_39

    invoke-virtual {p0}, Landroid/graphics/Path;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_39

    :cond_13
    const v1, 0x3d4ccccd    # 0.05f

    invoke-virtual {p0, v1}, Landroid/graphics/Path;->approximate(F)[F

    move-result-object p0

    aget v1, p0, v3

    const/4 v2, 0x2

    aget v4, p0, v2

    aget v3, p0, v3

    aget v2, p0, v2

    invoke-virtual {v0, v1, v4, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v1, 0x3

    :goto_27
    array-length v2, p0

    if-ge v1, v2, :cond_38

    add-int/lit8 v2, v1, 0x1

    aget v2, p0, v2

    add-int/lit8 v3, v1, 0x2

    aget v3, p0, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/RectF;->union(FF)V

    add-int/lit8 v1, v1, 0x3

    goto :goto_27

    :cond_38
    return-object v0

    :cond_39
    :goto_39
    invoke-virtual {p0, v0, v3}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    return-object v0
.end method

.method static widthDp(Ljava/lang/String;)I
    .registers 2

    const-string v0, "bottom_create"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 p0, 0x24

    return p0

    :cond_b
    const-string v0, "video_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 p0, 0x20

    return p0

    :cond_16
    const-string v0, "settings_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "composer_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_2a

    :cond_27
    const/16 p0, 0x18

    return p0

    :cond_2a
    :goto_2a
    const/16 p0, 0x14

    return p0
.end method
