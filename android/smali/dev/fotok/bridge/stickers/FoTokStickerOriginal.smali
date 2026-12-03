.class public final Ldev/fotok/bridge/FoTokStickerOriginal;
.super Ljava/lang/Object;
.source "FoTokStickerOriginal.java"

# static fields

.field private static final BINDINGS:Ljava/util/LinkedHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_AGE_MS:J = 0x493e0L

.field private static final MAX_BINDINGS:I = 0xc0

.field private static final PHOTO_COMMENT:I = 0xf

# direct methods

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bind(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 13

    invoke-static {p0}, Ldev/fotok/bridge/FoTokStickerOriginal;->urlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    :cond_b
    sget-object v0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-wide/32 v1, 0x493e0

    const/4 v3, 0x6

    const/4 v4, 0x0

    if-eqz v0, :cond_4b

    aget-object v5, v0, v4

    aget-object v6, p1, v4

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    aget-object v7, v0, v3

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long v5, v5, v1

    if-gtz v5, :cond_4b

    sget-object v0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    const-string v9, "0"

    aget-object v10, p1, v3

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, "0"

    filled-new-array/range {v4 .. v10}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_4b
    if-eqz v0, :cond_78

    aget-object v5, v0, v4

    aget-object v4, p1, v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_78

    const/4 v4, 0x2

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_78

    aget-object v4, p1, v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_78

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    cmp-long v0, v4, v1

    if-gtz v0, :cond_78

    return-void

    :cond_78
    sget-object v0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_88
    sget-object p0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    const/16 p1, 0xc0

    if-le p0, p1, :cond_a6

    sget-object p0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    sget-object p1, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_88

    :cond_a6
    return-void
.end method

.method private static dimension(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_15

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-lez v0, :cond_15

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    :cond_15
    const-string p0, "0"

    :goto_17
    return-object p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_10
    .catch Ljava/lang/NoSuchFieldException; {:try_start_4 .. :try_end_10} :catch_11

    return-object p0

    :catch_11
    move-exception p0

    return-object v0
.end method

.method private static id(Ljava/lang/Object;)Ljava/lang/String;
    .registers 7

    invoke-static {p0}, Ldev/fotok/bridge/FoTokStickerOriginal;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[1-9][0-9]{0,18}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_f

    return-object v1

    :cond_f
    :try_start_f
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_13
    .catch Ljava/lang/NumberFormatException; {:try_start_f .. :try_end_13} :catch_1c

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object p0, v1

    :goto_1b
    return-object p0

    :catch_1c
    move-exception p0

    return-object v1
.end method

.method private static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static originalUrls(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "status_code"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    :cond_f
    const-string v1, "comments"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_18

    return-object v0

    :cond_18
    const/4 v1, 0x0

    move v2, v1

    :goto_1a
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_96

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_93

    const-string v4, "cid"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_93

    const-string v4, "aweme_id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3f

    goto :goto_93

    :cond_3f
    const-string p0, "image_list"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_92

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_4f

    goto :goto_92

    :cond_4f
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_58

    move-object p0, p1

    goto :goto_5e

    :cond_58
    const-string p2, "origin_url"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_5e
    if-nez p0, :cond_61

    goto :goto_67

    :cond_61
    const-string p1, "url_list"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_67
    if-eqz p1, :cond_91

    nop

    :goto_6a
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-ge v1, p0, :cond_91

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/4 p2, 0x4

    if-ge p0, p2, :cond_91

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokStickerOriginal;->urlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8e

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8e

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8e
    add-int/lit8 v1, v1, 0x1

    goto :goto_6a

    :cond_91
    return-object v0

    :cond_92
    :goto_92
    return-object v0

    :cond_93
    :goto_93
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_96
    return-object v0
.end method

.method static reference(Lorg/json/JSONObject;Ljava/lang/String;)[Ljava/lang/String;
    .registers 8

    const-string v0, "status_code"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_b

    return-object v2

    :cond_b
    const-string v0, "stickers"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_14

    return-object v2

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_72

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_23

    move-object v4, v2

    goto :goto_29

    :cond_23
    const-string v4, "base"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    :goto_29
    if-eqz v4, :cond_6f

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    const-string v5, "sticker_type"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v5, 0xf

    if-eq v4, v5, :cond_42

    goto :goto_6f

    :cond_42
    const-string v4, "photo_comment_sticker"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_6f

    const-string v4, "comment_id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->id(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "video_id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokStickerOriginal;->id(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6f

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6f

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6f
    :goto_6f
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_72
    return-object v2
.end method

.method public static remember(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    const/16 v0, 0xc0

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->remember(Ljava/util/List;I[I)V

    return-void
.end method

.method private static remember(Ljava/util/List;I[I)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;I[I)V"
        }
    .end annotation

    if-eqz p0, :cond_9f

    const/4 v0, 0x1

    if-le p1, v0, :cond_7

    goto/16 :goto_9f

    :cond_7
    :try_start_7
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    aget v3, p2, v2

    add-int/lit8 v4, v3, -0x1

    aput v4, p2, v2

    if-gtz v3, :cond_20

    goto/16 :goto_9c

    :cond_20
    const-string v2, "stickerBase"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_3a

    const-string v2, "stickers"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_b

    check-cast v1, Ljava/util/List;

    add-int/lit8 v2, p1, 0x1

    invoke-static {v1, v2, p2}, Ldev/fotok/bridge/FoTokStickerOriginal;->remember(Ljava/util/List;I[I)V

    goto :goto_b

    :cond_3a
    const-string v3, "photoCommentStickerItem"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "image"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "id"

    invoke-static {v2, v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->id(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v4, "stickerType"

    invoke-static {v2, v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "commentId"

    invoke-static {v1, v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->id(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "videoId"

    invoke-static {v1, v4}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->id(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "width"

    invoke-static {v3, v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->dimension(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const-string v1, "height"

    invoke-static {v3, v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->dimension(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->rememberImage(Ljava/lang/Object;[Ljava/lang/String;)V

    const-string v3, "thumbnail"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->rememberImage(Ljava/lang/Object;[Ljava/lang/String;)V
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_9a} :catch_9d

    goto/16 :goto_b

    :cond_9c
    :goto_9c
    goto :goto_9e

    :catch_9d
    move-exception v0

    :goto_9e
    return-void

    :cond_9f
    :goto_9f
    return-void
.end method

.method private static rememberImage(Ljava/lang/Object;[Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_37

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_37

    :cond_c
    const-string v0, "urlList"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_36

    sget-object v0, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_19
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokStickerOriginal;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokStickerOriginal;->bind(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1f

    :cond_31
    monitor-exit v0

    goto :goto_36

    :catchall_33
    move-exception p0

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_19 .. :try_end_35} :catchall_33

    throw p0

    :cond_36
    :goto_36
    return-void

    :cond_37
    :goto_37
    return-void
.end method

.method public static rememberLegacy(Ljava/lang/Object;Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    const-string v0, "id"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->id(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "stickerType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokStickerOriginal;->string(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    const-string v4, ""

    const-string v5, "0"

    const-string v6, "0"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object v0, p0, v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_32

    return-void

    :cond_32
    sget-object v1, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    monitor-enter v1
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_35} :catch_4f

    :try_start_35
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_39
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokStickerOriginal;->bind(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_39

    :cond_49
    monitor-exit v1

    goto :goto_50

    :catchall_4b
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_35 .. :try_end_4e} :catchall_4b

    :try_start_4e
    throw p0
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_4f} :catch_4f

    :catch_4f
    move-exception v0

    :goto_50
    return-void
.end method

.method private static request(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "com.ss.android.ugc.aweme.net.CommonApi"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "com.bytedance.ies.ugc.aweme.network.RetrofitFactory"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    nop

    const-string v3, "com.ss.android.ugc.aweme.app.api.Api"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "LIZ"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldev/fotok/bridge/FoTokStickerOriginal;->urlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_131

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v2

    new-array v8, v5, [Ljava/lang/Object;

    aput-object v3, v8, v2

    const-string v3, "createBuilder"

    invoke-static {v1, v3, v6, v8}, Ldev/fotok/bridge/FoTokStickerOriginal;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Class;

    new-array v6, v2, [Ljava/lang/Object;

    const-string v8, "build"

    invoke-static {v1, v8, v3, v6}, Ldev/fotok/bridge/FoTokStickerOriginal;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-array v3, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Class;

    aput-object v6, v3, v2

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v0, v6, v2

    const-string v8, "create"

    invoke-static {v1, v8, v3, v6}, Ldev/fotok/bridge/FoTokStickerOriginal;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez p1, :cond_8a

    new-array p1, v5, [Ljava/lang/Class;

    aput-object v7, p1, v2

    const-string v3, "doGet"

    invoke-virtual {v0, v3, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v5, [Ljava/lang/Object;

    aput-object p0, v0, v2

    invoke-virtual {p1, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_e3

    :cond_8a
    const-string v3, "com.bytedance.retrofit2.mime.TypedOutput"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    nop

    const-string v6, "com.bytedance.retrofit2.mime.TypedByteArray"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const/4 v8, 0x3

    new-array v9, v8, [Ljava/lang/Class;

    aput-object v7, v9, v2

    const-class v10, [B

    aput-object v10, v9, v5

    const-class v10, [Ljava/lang/String;

    const/4 v11, 0x2

    aput-object v10, v9, v11

    invoke-virtual {v6, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v9, "UTF-8"

    invoke-virtual {p1, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    new-array v9, v2, [Ljava/lang/String;

    new-array v10, v8, [Ljava/lang/Object;

    const-string v12, "application/json; charset=UTF-8"

    aput-object v12, v10, v2

    aput-object p1, v10, v5

    aput-object v9, v10, v11

    invoke-virtual {v6, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    new-array v6, v8, [Ljava/lang/Class;

    aput-object v7, v6, v2

    aput-object v3, v6, v5

    const-class v3, Ljava/util/List;

    aput-object v3, v6, v11

    const-string v3, "postBody"

    invoke-virtual {v0, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    new-array v6, v8, [Ljava/lang/Object;

    aput-object p0, v6, v2

    aput-object p1, v6, v5

    aput-object v3, v6, v11

    invoke-virtual {v0, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_e3
    new-array p1, v2, [Ljava/lang/Class;

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "execute"

    invoke-static {p0, v1, p1, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    nop

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object p1

    array-length v0, p1

    :goto_f7
    if-ge v2, v0, :cond_115

    aget-object v1, p1, v2

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v3

    if-nez v3, :cond_112

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    const-class v5, Ljava/lang/Object;

    if-ne v3, v5, :cond_112

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_115

    :cond_112
    add-int/lit8 v2, v2, 0x1

    goto :goto_f7

    :cond_115
    :goto_115
    instance-of p0, v4, Ljava/lang/String;

    if-eqz p0, :cond_129

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    const/high16 p1, 0x200000

    if-gt p0, p1, :cond_129

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_129
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Missing TikTok response body"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_131
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Unsupported TikTok API host"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static resolve([Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_97

    const/16 v0, 0xf

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v3, p0, v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto/16 :goto_97

    :cond_13
    const/4 v1, 0x2

    aget-object v1, p0, v1

    const/4 v3, 0x3

    aget-object v3, p0, v3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_25

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6a

    :cond_25
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x0

    aget-object v4, p0, v3

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "sticker_id"

    invoke-virtual {v1, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "sticker_type"

    invoke-virtual {v1, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v4, "params"

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "in_house_tenor"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "/tiktok/v2/im/sticker/stickers"

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->request(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    aget-object p0, p0, v3

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokStickerOriginal;->reference(Lorg/json/JSONObject;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_66

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_66
    aget-object v1, p0, v3

    aget-object v3, p0, v2

    :cond_6a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "/aweme/v2/comment/list/?aweme_id="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "&insert_ids="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "&cursor=0&count=5&scenario=0&enter_from=video_detail"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->request(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0, v1, v3}, Ldev/fotok/bridge/FoTokStickerOriginal;->originalUrls(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_97
    :goto_97
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static snapshot(Ljava/util/List;)[Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    sget-object v1, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    monitor-enter v1

    nop

    :try_start_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v2, v0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Ldev/fotok/bridge/FoTokStickerOriginal;->BINDINGS:Ljava/util/LinkedHashMap;

    invoke-static {v3}, Ldev/fotok/bridge/FoTokStickerOriginal;->urlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    if-eqz v3, :cond_d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const/4 v6, 0x6

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x493e0

    cmp-long v4, v4, v6

    if-lez v4, :cond_3b

    goto :goto_d

    :cond_3b
    const/4 v4, 0x0

    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_46

    monitor-exit v1

    return-object v0

    :cond_46
    if-eqz v2, :cond_54

    aget-object v2, v2, v4

    aget-object v4, v3, v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_54

    monitor-exit v1

    return-object v0

    :cond_54
    nop

    move-object v2, v3

    goto :goto_d

    :cond_57
    if-nez v2, :cond_5a

    :goto_59
    goto :goto_62

    :cond_5a
    invoke-virtual {v2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, [Ljava/lang/String;

    goto :goto_59

    :goto_62
    monitor-exit v1

    return-object v0

    :catchall_64
    move-exception p0

    monitor-exit v1
    :try_end_66
    .catchall {:try_start_8 .. :try_end_66} :catchall_64

    throw p0
.end method

.method private static string(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_9
    return-object p0
.end method

.method static urlKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, ""

    :try_start_2
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_83

    if-eqz p0, :cond_83

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_83

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2f

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v2

    const/16 v3, 0x1bb

    if-eq v2, v3, :cond_2f

    goto :goto_83

    :cond_2f
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "tiktokcdn.com"

    const-string v3, "tiktokcdn-eu.com"

    const-string v4, "tiktokcdn-us.com"

    const-string v5, "tiktokv.eu"

    const-string v6, "tiktokv.com"

    filled-new-array {v2, v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_44
    const/4 v4, 0x5

    if-ge v3, v4, :cond_82

    aget-object v4, v2, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6c

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_69

    goto :goto_6c

    :cond_69
    add-int/lit8 v3, v3, 0x1

    goto :goto_44

    :cond_6c
    :goto_6c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_81} :catch_84

    return-object p0

    :cond_82
    goto :goto_85

    :cond_83
    :goto_83
    return-object v0

    :catch_84
    move-exception p0

    :goto_85
    return-object v0
.end method
