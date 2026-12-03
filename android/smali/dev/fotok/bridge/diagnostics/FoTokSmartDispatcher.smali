.class public final Ldev/fotok/bridge/FoTokSmartDispatcher;
.super Ljava/lang/Object;
.source "FoTokSmartDispatcher.java"

.field private static final TAG:Ljava/lang/String; = "FoTokHook"

.field private static final stepResults:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokSmartDispatcher;->stepResults:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getStepResults()Landroid/util/SparseArray;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    sget-object v0, Ldev/fotok/bridge/FoTokSmartDispatcher;->stepResults:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    return-object v0
.end method

.method private static storeStepResult(ILjava/lang/Object;)V
    .locals 2

    sget-object v0, Ldev/fotok/bridge/FoTokSmartDispatcher;->stepResults:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    if-nez v0, :cond_has_map

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sget-object v1, Ldev/fotok/bridge/FoTokSmartDispatcher;->stepResults:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_has_map
    invoke-virtual {v0, p0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 21
    invoke-static {p0, p1, p2, p3}, Ldev/fotok/bridge/FoTokSmartDispatcher;->invokeAndReport(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 21
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->showResultNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static asBoolean(Ljava/lang/Object;)Z
    .registers 2

    .line 360
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    .line 361
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 363
    :cond_b
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static asNumber(Ljava/lang/Object;)Ljava/lang/Number;
    .registers 2

    .line 353
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_7

    .line 354
    check-cast p0, Ljava/lang/Number;

    return-object p0

    .line 356
    :cond_7
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method private static classForName(Ljava/lang/String;)Ljava/lang/Class;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 384
    const-string v0, "boolean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 385
    sget-object p0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 387
    :cond_b
    const-string v0, "byte"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 388
    sget-object p0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 390
    :cond_16
    const-string v0, "char"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 391
    sget-object p0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 393
    :cond_21
    const-string v0, "short"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 394
    sget-object p0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 396
    :cond_2c
    const-string v0, "int"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 397
    sget-object p0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 399
    :cond_37
    const-string v0, "long"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 400
    sget-object p0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 402
    :cond_42
    const-string v0, "float"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 403
    sget-object p0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 405
    :cond_4d
    const-string v0, "double"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 406
    sget-object p0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 408
    :cond_58
    const-string v0, "void"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 409
    sget-object p0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    return-object p0

    .line 411
    :cond_63
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->remapObfuscatedClassName(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1

    if-eqz v1, :cond_throw_original

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    if-eqz v2, :cond_try_remap

    :cond_throw_original
    throw v0

    :cond_try_remap
    :try_start_1
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :cond_throw_original
.end method

.method private static remapObfuscatedClassName(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 413
    if-eqz p0, :cond_return

    const-string v0, "X.C"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :check_dex_name

    const/4 v0, 0x3
    move v1, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v2

    :loop_0
    if-ge v1, v2, :cond_return

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z
    move-result v3
    if-eqz v3, :digits_done

    add-int/lit8 v1, v1, 0x1
    goto :loop_0

    :digits_done
    if-ne v1, v0, :remap
    goto :cond_return

    :remap
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "X.0"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0

    return-object p0

    :check_dex_name
    const/16 v0, 0x2f
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I
    move-result v1
    if-gez v1, :convert_dex_name
    goto :cond_return

    :convert_dex_name
    const-string v1, "L"
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :replace_slashes

    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v2

    const-string v3, ";"
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :substring_body

    add-int/lit8 v2, v2, -0x1

    :substring_body
    const/4 v3, 0x1
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0

    :replace_slashes
    const/16 v1, 0x2e
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object p0

    return-object p0

    :cond_return
    return-object p0
.end method

.method private static coerceArg(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;",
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

    .line 261
    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 262
    const-class v0, Landroid/content/Context;

    if-eq p1, v0, :cond_17d

    const-class v0, Landroid/content/Context;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_17d

    .line 265
    :cond_12
    if-eqz p2, :cond_17b

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p2, v0, :cond_1a

    goto/16 :goto_17b

    .line 268
    :cond_1a
    const-class v0, Ljava/lang/String;

    if-eq p1, v0, :cond_176

    const-class v0, Ljava/lang/CharSequence;

    if-ne p1, v0, :cond_24

    goto/16 :goto_176

    .line 271
    :cond_24
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_169

    const-class v0, Ljava/lang/Integer;

    if-ne p1, v0, :cond_2e

    goto/16 :goto_169

    .line 274
    :cond_2e
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_15c

    const-class v0, Ljava/lang/Long;

    if-ne p1, v0, :cond_38

    goto/16 :goto_15c

    .line 277
    :cond_38
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_153

    const-class v0, Ljava/lang/Boolean;

    if-ne p1, v0, :cond_42

    goto/16 :goto_153

    .line 280
    :cond_42
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_146

    const-class v0, Ljava/lang/Float;

    if-ne p1, v0, :cond_4c

    goto/16 :goto_146

    .line 283
    :cond_4c
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_139

    const-class v0, Ljava/lang/Double;

    if-ne p1, v0, :cond_56

    goto/16 :goto_139

    .line 286
    :cond_56
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_12c

    const-class v0, Ljava/lang/Short;

    if-ne p1, v0, :cond_60

    goto/16 :goto_12c

    .line 289
    :cond_60
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_11f

    const-class v0, Ljava/lang/Byte;

    if-ne p1, v0, :cond_6a

    goto/16 :goto_11f

    .line 292
    :cond_6a
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-eq p1, v0, :cond_10a

    const-class v0, Ljava/lang/Character;

    if-ne p1, v0, :cond_74

    goto/16 :goto_10a

    .line 296
    :cond_74
    const-class v0, Lorg/json/JSONObject;

    if-ne p1, v0, :cond_88

    .line 297
    instance-of p0, p2, Lorg/json/JSONObject;

    if-eqz p0, :cond_7d

    goto :goto_87

    :cond_7d
    new-instance p0, Lorg/json/JSONObject;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object p2, p0

    :goto_87
    return-object p2

    .line 299
    :cond_88
    const-class v0, Lorg/json/JSONArray;

    if-ne p1, v0, :cond_9c

    .line 300
    instance-of p0, p2, Lorg/json/JSONArray;

    if-eqz p0, :cond_91

    goto :goto_9b

    :cond_91
    new-instance p0, Lorg/json/JSONArray;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move-object p2, p0

    :goto_9b
    return-object p2

    .line 302
    :cond_9c
    const-class v0, Ljava/lang/Class;

    if-ne p1, v0, :cond_ae

    .line 303
    instance-of p0, p2, Ljava/lang/Class;

    if-eqz p0, :cond_a5

    goto :goto_ad

    :cond_a5
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    :goto_ad
    return-object p2

    .line 305
    :cond_ae
    invoke-virtual {p1}, Ljava/lang/Class;->isEnum()Z

    move-result v0

    if-eqz v0, :cond_c7

    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_c7

    .line 306
    const-class p0, Ljava/lang/Enum;

    invoke-virtual {p1, p0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    return-object p0

    .line 308
    :cond_c7
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_dc

    instance-of v0, p2, Lorg/json/JSONArray;

    if-eqz v0, :cond_dc

    .line 309
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    check-cast p2, Lorg/json/JSONArray;

    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArray(Landroid/content/Context;Ljava/lang/Class;Lorg/json/JSONArray;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 311
    :cond_dc
    const-class v0, Ljava/util/List;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_ef

    instance-of v0, p2, Lorg/json/JSONArray;

    if-eqz v0, :cond_ef

    .line 312
    check-cast p2, Lorg/json/JSONArray;

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->toArrayList(Landroid/content/Context;Lorg/json/JSONArray;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 314
    :cond_ef
    const-class v0, Ljava/util/Map;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_102

    instance-of v0, p2, Lorg/json/JSONObject;

    if-eqz v0, :cond_102

    .line 315
    check-cast p2, Lorg/json/JSONObject;

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->toHashMap(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/HashMap;

    move-result-object p0

    return-object p0

    .line 317
    :cond_102
    invoke-virtual {p1, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_109

    .line 318
    return-object p2

    .line 320
    :cond_109
    return-object p2

    .line 293
    :cond_10a
    :goto_10a
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 294
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_116

    goto :goto_11a

    :cond_116
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    :goto_11a
    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    return-object p0

    .line 290
    :cond_11f
    :goto_11f
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->byteValue()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 287
    :cond_12c
    :goto_12c
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->shortValue()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    .line 284
    :cond_139
    :goto_139
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 281
    :cond_146
    :goto_146
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 278
    :cond_153
    :goto_153
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asBoolean(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 275
    :cond_15c
    :goto_15c
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 272
    :cond_169
    :goto_169
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->asNumber(Ljava/lang/Object;)Ljava/lang/Number;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 269
    :cond_176
    :goto_176
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 266
    :cond_17b
    :goto_17b
    const/4 p0, 0x0

    return-object p0

    .line 263
    :cond_17d
    :goto_17d
    return-object p0
.end method

.method private static coerceArgs(Landroid/content/Context;[Ljava/lang/Class;Lorg/json/JSONArray;)[Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/json/JSONArray;",
            ")[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 253
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/Object;

    .line 254
    const/4 v1, 0x0

    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_16

    .line 255
    aget-object v2, p1, v1

    invoke-static {p2, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->rawArg(Lorg/json/JSONArray;I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v2, v3}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArg(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    .line 254
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 257
    :cond_16
    return-object v0
.end method

.method private static coerceArray(Landroid/content/Context;Ljava/lang/Class;Lorg/json/JSONArray;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 325
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    .line 326
    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    .line 327
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_19

    .line 328
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, p1, v3}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArg(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 327
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 330
    :cond_19
    return-object v1
.end method

.method private static copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 485
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 486
    instance-of v0, p0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_13

    .line 487
    check-cast p0, Landroid/content/ClipboardManager;

    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 489
    :cond_13
    return-void
.end method

.method private static countArgs(Lorg/json/JSONArray;Lorg/json/JSONArray;)I
    .registers 2

    .line 374
    if-eqz p0, :cond_7

    .line 375
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p0

    return p0

    .line 377
    :cond_7
    if-eqz p1, :cond_e

    .line 378
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    return p0

    .line 380
    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private static createObject(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    const-string v0, "new"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 127
    const-string v1, "args"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 128
    const-string v2, "types"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 129
    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->countArgs(Lorg/json/JSONArray;Lorg/json/JSONArray;)I

    move-result v2

    .line 130
    invoke-static {v0, p1, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->findConstructor(Ljava/lang/Class;Lorg/json/JSONArray;I)Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 131
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 132
    invoke-virtual {p1}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArgs(Landroid/content/Context;[Ljava/lang/Class;Lorg/json/JSONArray;)[Ljava/lang/Object;

    move-result-object p0

    .line 133
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static createTarget(Landroid/content/Context;Ljava/lang/Class;Lorg/json/JSONObject;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    const-string v0, "ctorArgs"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 117
    const-string v1, "ctorTypes"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 118
    invoke-static {p2, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->countArgs(Lorg/json/JSONArray;Lorg/json/JSONArray;)I

    move-result v1

    .line 119
    invoke-static {p1, p2, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->findConstructor(Ljava/lang/Class;Lorg/json/JSONArray;I)Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 120
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 121
    invoke-virtual {p1}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p2

    invoke-static {p0, p2, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArgs(Landroid/content/Context;[Ljava/lang/Class;Lorg/json/JSONArray;)[Ljava/lang/Object;

    move-result-object p0

    .line 122
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static executeRequest(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    const-string v0, "steps"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2c

    # Save original JSONObject before overwriting p1
    move-object v3, p1

    .line 75
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 76
    nop

    # Initialize step results storage
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sget-object v2, Ldev/fotok/bridge/FoTokSmartDispatcher;->stepResults:Ljava/lang/ThreadLocal;

    invoke-virtual {v2, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    # Store top-level "args" at offset 1000 so $1000 = args[0], $1001 = args[1], ...
    const-string v0, "args"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_no_args

    const/4 v1, 0x0

    :goto_args_loop
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_no_args

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    add-int/lit16 v1, v1, 0x3e8

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->storeStepResult(ILjava/lang/Object;)V

    add-int/lit16 v1, v1, -0x3e8

    add-int/lit8 v1, v1, 0x1

    goto :goto_args_loop

    :cond_no_args
    # Free v3
    const/4 v3, 0x0

    .line 77
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2b

    :try_start_0
    invoke-static {p0, p1, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->executeStep(Landroid/content/Context;Lorg/json/JSONArray;I)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_f

    move-result-object v0

    .line 77
    :goto_store_step
    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->storeStepResult(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :catch_f
    move-exception v0

    const-string v2, "FoTokHook"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "reflect step "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    goto :goto_store_step

    .line 85
    :cond_2b
    # Clean up step results
    sget-object v1, Ldev/fotok/bridge/FoTokSmartDispatcher;->stepResults:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    return-object v0

    .line 87
    :cond_2c
    const-string v0, "class"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_41

    const-string v0, "method"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 88
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->invokeRequest(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 90
    :cond_41
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static executeStep(Landroid/content/Context;Lorg/json/JSONArray;I)Ljava/lang/Object;
    .locals 3

    .line 78
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v0

    .line 79
    instance-of v1, v0, Lorg/json/JSONObject;

    if-eqz v1, :cond_24

    .line 80
    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "toast"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_check_log

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-object v1

    :cond_check_log
    const-string v1, "log"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_exec_step

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "FoTokHook"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_exec_step
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->executeRequest(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 82
    :cond_24
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static fillClassAndMethodFromName(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 416
    const-string v0, "class"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "method"

    if-eqz v1, :cond_11

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 417
    return-void

    .line 419
    :cond_11
    const-string v1, "reflect.invoke"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 420
    return-void

    .line 422
    :cond_1a
    const/16 v1, 0x23

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 423
    if-gez v1, :cond_28

    .line 424
    const/16 v1, 0x2e

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 426
    :cond_28
    if-lez v1, :cond_51

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-lt v1, v3, :cond_33

    goto :goto_51

    .line 429
    :cond_33
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_41

    .line 430
    const/4 v3, 0x0

    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 432
    :cond_41
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_50

    .line 433
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 435
    :cond_50
    return-void

    .line 427
    :cond_51
    :goto_51
    return-void
.end method

.method private static findConstructor(Ljava/lang/Class;Lorg/json/JSONArray;I)Ljava/lang/reflect/Constructor;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/json/JSONArray;",
            "I)",
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    if-eqz p1, :cond_b

    .line 219
    invoke-static {p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->parseTypes(Lorg/json/JSONArray;)[Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    return-object p0

    .line 221
    :cond_b
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 222
    array-length v0, p1

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_20

    aget-object v2, p1, v1

    .line 223
    invoke-virtual {v2}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v3, v3

    if-ne v3, p2, :cond_1d

    .line 224
    return-object v2

    .line 222
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 227
    :cond_20
    new-instance p1, Ljava/lang/NoSuchMethodException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "#<init>/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 231
    move-object v0, p0

    .line 232
    :goto_1
    if-eqz v0, :cond_e

    .line 234
    :try_start_3
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_7
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_7} :catch_8

    return-object p0

    .line 235
    :catch_8
    move-exception v1

    .line 236
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 237
    goto :goto_1

    .line 239
    :cond_e
    new-instance v0, Ljava/lang/NoSuchFieldException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static findMethod(Ljava/lang/Class;Ljava/lang/String;Lorg/json/JSONArray;I)Ljava/lang/reflect/Method;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 200
    if-eqz p2, :cond_b

    .line 201
    invoke-static {p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->parseTypes(Lorg/json/JSONArray;)[Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0

    .line 203
    :cond_b
    move-object p2, p0

    .line 204
    :goto_c
    if-eqz p2, :cond_32

    .line 205
    invoke-virtual {p2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 206
    array-length v1, v0

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_2d

    aget-object v3, v0, v2

    .line 207
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, p3, :cond_2a

    .line 208
    return-object v3

    .line 206
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 211
    :cond_2d
    invoke-virtual {p2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p2

    .line 212
    goto :goto_c

    .line 213
    :cond_32
    new-instance p2, Ljava/lang/NoSuchMethodException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static getField(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 178
    const-string v0, "class"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 179
    const-string v1, "field"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 180
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 182
    const-string v2, "static"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 p0, 0x0

    goto :goto_2c

    :cond_22
    const-string v1, "target"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 183
    :goto_2c
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 27
    if-nez p0, :cond_3

    .line 28
    return-void

    .line 30
    :cond_3
    invoke-static {p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->normalizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 31
    if-eqz p2, :cond_f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    :cond_f
    const-string p2, "{}"

    .line 32
    :cond_11
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->rememberCall(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :try_start_14
    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->parseRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 35
    const-string v1, "thread"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 36
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ldev/fotok/bridge/FoTokSmartDispatcher$1;

    invoke-direct {v2, p0, v0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher$1;-><init>(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "FoTokReflect"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 44
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 45
    const-string v0, "Reflect \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432 \u043f\u043e\u0442\u043e\u043a\u0435"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 46
    return-void

    .line 48
    :cond_36
    invoke-static {p0, v0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->invokeAndReport(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_14 .. :try_end_39} :catchall_3a

    .line 51
    goto :goto_3e

    .line 49
    :catchall_3a
    move-exception v0

    .line 50
    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->reportError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 52
    :goto_3e
    return-void
.end method

.method private static invokeAndReport(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 57
    :try_start_0
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->executeRequest(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p1

    .line 58
    if-nez p1, :cond_9

    const-string p1, "null"

    goto :goto_d

    :cond_9
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 59
    :goto_d
    const-string v0, "FoTokHook"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reflect result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    const-string v0, "FoTok reflect result"

    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v0, "Reflect OK"

    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->showResult(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_30

    .line 64
    goto :goto_34

    .line 62
    :catchall_30
    move-exception p1

    .line 63
    invoke-static {p0, p2, p3, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->reportError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 65
    :goto_34
    return-void
.end method

.method private static invokeRequest(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    const-string v0, "class"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    const-string v1, "method"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-static {v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 97
    const-string v2, "args"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 98
    const-string v3, "types"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 99
    invoke-static {v3, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->countArgs(Lorg/json/JSONArray;Lorg/json/JSONArray;)I

    move-result v4

    .line 100
    invoke-static {v0, v1, v3, v4}, Ldev/fotok/bridge/FoTokSmartDispatcher;->findMethod(Ljava/lang/Class;Ljava/lang/String;Lorg/json/JSONArray;I)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 101
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 102
    nop

    .line 103
    const-string v4, "static"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_47

    .line 104
    const-string v3, "target"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_42

    .line 105
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_48

    .line 107
    :cond_42
    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->createTarget(Landroid/content/Context;Ljava/lang/Class;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_48

    .line 103
    :cond_47
    const/4 p1, 0x0

    .line 110
    :goto_48
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, v0, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArgs(Landroid/content/Context;[Ljava/lang/Class;Lorg/json/JSONArray;)[Ljava/lang/Object;

    move-result-object p0

    .line 111
    invoke-virtual {v1, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static normalizeName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 438
    const-string v0, "reflect.invoke"

    if-nez p0, :cond_5

    .line 439
    return-object v0

    .line 441
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 442
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_10

    goto :goto_11

    :cond_10
    move-object v0, p0

    :goto_11
    return-object v0
.end method

.method private static parseRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    invoke-static {p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->stripJsonComments(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->fillClassAndMethodFromName(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 70
    return-object v0
.end method

.method private static stripJsonComments(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    if-nez p0, :cond_not_null

    return-object p0

    :cond_not_null
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_loop
    if-ge v2, v1, :cond_done

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-nez v4, :cond_in_string

    const/16 v6, 0x23

    if-ne v3, v6, :cond_out_not_comment

    :goto_skip_comment
    add-int/lit8 v2, v2, 0x1

    if-ge v2, v1, :cond_done

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v6, 0xa

    if-eq v3, v6, :cond_append

    const/16 v6, 0xd

    if-ne v3, v6, :goto_skip_comment

    goto :cond_append

    :cond_out_not_comment
    const/16 v6, 0x22

    if-ne v3, v6, :cond_append

    const/4 v4, 0x1

    goto :cond_append

    :cond_in_string
    if-eqz v5, :cond_check_string_char

    const/4 v5, 0x0

    goto :cond_append

    :cond_check_string_char
    const/16 v6, 0x5c

    if-ne v3, v6, :cond_check_quote

    const/4 v5, 0x1

    goto :cond_append

    :cond_check_quote
    const/16 v6, 0x22

    if-ne v3, v6, :cond_append

    const/4 v4, 0x0

    :cond_append
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_loop

    :cond_done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseTypes(Lorg/json/JSONArray;)[Ljava/lang/Class;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    .line 244
    new-array v1, v0, [Ljava/lang/Class;

    .line 245
    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_16

    .line 246
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v1, v2

    .line 245
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 248
    :cond_16
    return-object v1
.end method

.method private static rawArg(Lorg/json/JSONArray;I)Ljava/lang/Object;
    .registers 3

    .line 367
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lt p1, v0, :cond_9

    goto :goto_e

    .line 370
    :cond_9
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 368
    :cond_e
    :goto_e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static rememberCall(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FoTok hook payload"

    invoke-static {p0, v1, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "reflect invoke "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " payload="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FoTokHook"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    return-void
.end method

.method private static reportError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 7

    .line 451
    invoke-virtual {p3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 452
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reflect invoke failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " payload="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FoTokHook"

    invoke-static {p2, p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 453
    const-string p1, "FoTok reflect error"

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    const-string p1, "Reflect Error"

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->showResult(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    return-void
.end method

.method private static resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 137
    if-eqz p1, :cond_c6

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p1, v0, :cond_8

    goto/16 :goto_c6

    .line 140
    :cond_8
    const-string v0, "$context"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_step_ref

    .line 141
    return-object p0

    # Check for step result reference: "$0", "$1", "$2", ...
    :cond_step_ref
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_11

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    const-string v2, "$"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {}, Ldev/fotok/bridge/FoTokSmartDispatcher;->getStepResults()Landroid/util/SparseArray;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 143
    :cond_11
    instance-of v0, p1, Lorg/json/JSONObject;

    if-eqz v0, :cond_c5

    .line 144
    move-object v0, p1

    check-cast v0, Lorg/json/JSONObject;

    .line 145
    const/4 v1, 0x0

    const-string v2, "context"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_c4

    const-string v1, "kind"

    const-string v3, ""

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    goto/16 :goto_c4

    .line 148
    :cond_31
    const-string v1, "new"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 149
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->createObject(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 151
    :cond_3e
    const-string v1, "invoke"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 152
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->executeRequest(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 154
    :cond_4f
    const-string v1, "field"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "value"

    if-eqz v1, :cond_72

    .line 155
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6d

    const-string p1, "set"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_68

    goto :goto_6d

    .line 158
    :cond_68
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->getField(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 156
    :cond_6d
    :goto_6d
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->setField(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 160
    :cond_72
    const-string v1, "enum"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_93

    .line 161
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    .line 162
    const-class p1, Ljava/lang/Enum;

    invoke-virtual {p0, p1}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "name"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    return-object p0

    .line 164
    :cond_93
    const-string v1, "classValue"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a4

    .line 165
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    return-object p0

    .line 167
    :cond_a4
    const-string v1, "classLiteral"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b5

    .line 168
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    return-object p0

    .line 170
    :cond_b5
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c5

    .line 171
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 146
    :cond_c4
    :goto_c4
    return-object p0

    .line 174
    :cond_c5
    return-object p1

    .line 138
    :cond_c6
    :goto_c6
    const/4 p0, 0x0

    return-object p0
.end method

.method private static setField(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 187
    const-string v0, "class"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->classForName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 188
    const-string v1, "field"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 189
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 191
    const-string v2, "static"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x0

    goto :goto_2c

    :cond_22
    const-string v1, "target"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 192
    :goto_2c
    const-string v2, "value"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_35

    goto :goto_37

    :cond_35
    const-string v2, "set"

    :goto_37
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 193
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    invoke-static {p0, v2, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->coerceArg(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 194
    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 195
    return-object p0
.end method

.method private static shorten(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 492
    if-nez p0, :cond_5

    .line 493
    const-string p0, "null"

    return-object p0

    .line 495
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_c

    .line 496
    return-object p0

    .line 498
    :cond_c
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static showResult(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 458
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    .line 459
    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->showResultNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    return-void

    .line 462
    :cond_e
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Ldev/fotok/bridge/FoTokSmartDispatcher$2;

    invoke-direct {v1, p0, p1, p2}, Ldev/fotok/bridge/FoTokSmartDispatcher$2;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 470
    return-void
.end method

.method private static showResultNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 474
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 475
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 476
    const/16 v1, 0xdac

    invoke-static {p2, v1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->shorten(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    .line 477
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 478
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    .line 481
    goto :goto_3f

    .line 479
    :catchall_1e
    move-exception v0

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x78

    invoke-static {p2, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->shorten(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokSmartDispatcher;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 482
    :goto_3f
    return-void
.end method

.method private static toArrayList(Landroid/content/Context;Lorg/json/JSONArray;)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 334
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 335
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1a

    .line 336
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 335
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 338
    :cond_1a
    return-object v0
.end method

.method private static toHashMap(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/HashMap;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 343
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 344
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 345
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 346
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 347
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokSmartDispatcher;->resolveValue(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    goto :goto_9

    .line 349
    :cond_21
    return-object v0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 502
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 503
    return-void
.end method
