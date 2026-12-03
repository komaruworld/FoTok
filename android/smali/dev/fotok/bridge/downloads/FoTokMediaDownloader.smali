.class public final Ldev/fotok/bridge/FoTokMediaDownloader;
.super Ljava/lang/Object;
.source "FoTokMediaDownloader.java"

.field private static final TAG:Ljava/lang/String; = "FoTokMedia"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addBitRateVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokMediaVariant;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p3, :cond_94

    const-string v0, "isDash"

    invoke-static {p3, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->booleanValue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_94

    const-string v0, "getFormat"

    invoke-static {p3, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->isDashFormat(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto/16 :goto_94

    :cond_1c
    const-string v1, "getPlayAddr"

    invoke-static {p3, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {p1, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->markUnique(Ljava/util/Set;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_2d

    return-void

    :cond_2d
    invoke-static {v1, p2}, Ldev/fotok/bridge/FoTokMediaDownloader;->resolution(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    const-string p1, "getBitRate"

    invoke-static {p3, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result v5

    const-string p1, "getSize"

    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ldev/fotok/bridge/FoTokMediaDownloader;->longValue(Ljava/lang/Object;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long p2, v6, v8

    if-gtz p2, :cond_54

    invoke-static {p3, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result p1

    int-to-long v6, p1

    :cond_54
    const-string p1, "isBytevc1"

    invoke-static {p3, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result p1

    const-string p2, "HEVC"

    if-eqz p1, :cond_64

    move-object p1, p2

    goto :goto_66

    :cond_64
    const-string p1, "H.264"

    :goto_66
    invoke-static {p3, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    const-string v0, ""

    invoke-static {p3, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "hevc"

    const/4 v3, 0x0

    aput-object v1, v0, v3

    const-string v1, "h265"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "bytevc"

    const/4 v3, 0x2

    aput-object v1, v0, v3

    invoke-static {p3, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->containsCodec(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_8a

    move-object v8, p2

    goto :goto_8b

    :cond_8a
    move-object v8, p1

    :goto_8b
    move-object v3, p4

    invoke-static/range {v2 .. v8}, Ldev/fotok/bridge/FoTokMediaDownloader;->createVariant(Ljava/util/List;Ljava/lang/String;IIJLjava/lang/String;)Ldev/fotok/bridge/FoTokMediaVariant;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_94
    :goto_94
    return-void
.end method

.method private static addFallbackVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokMediaVariant;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    if-nez p3, :cond_3

    return-void

    :cond_3
    if-nez p6, :cond_1e

    const-string p6, "hasDashBitrate"

    invoke-static {p3, p6}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p6

    invoke-static {p6}, Ldev/fotok/bridge/FoTokMediaDownloader;->booleanValue(Ljava/lang/Object;)Z

    move-result p6

    if-nez p6, :cond_1d

    const-string p6, "getFormat"

    invoke-static {p3, p6}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p6

    invoke-static {p6}, Ldev/fotok/bridge/FoTokMediaDownloader;->isDashFormat(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_1e

    :cond_1d
    return-void

    :cond_1e
    invoke-static {p3}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->markUnique(Ljava/util/Set;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_29

    return-void

    :cond_29
    invoke-static {p3, p2}, Ldev/fotok/bridge/FoTokMediaDownloader;->resolution(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    const-string p1, "getSize"

    invoke-static {p3, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->longValue(Ljava/lang/Object;)J

    move-result-wide v4

    const/4 v3, 0x0

    invoke-static {p3, p5}, Ldev/fotok/bridge/FoTokMediaDownloader;->codecFor(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v1, p4

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokMediaDownloader;->createVariant(Ljava/util/List;Ljava/lang/String;IIJLjava/lang/String;)Ldev/fotok/bridge/FoTokMediaVariant;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static booleanValue(Ljava/lang/Object;)Z
    .registers 2

    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_e

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static codecFor(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "isBytevc1"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->booleanValue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    const-string v0, "getCodecType"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3e

    const-string v0, "getFormat"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, ""

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "hevc"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "h265"

    aput-object v2, v0, v1

    const-string v1, "bytevc"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->containsCodec(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3d

    goto :goto_3e

    :cond_3d
    return-object p1

    :cond_3e
    :goto_3e
    const-string p0, "HEVC"

    return-object p0
.end method

.method private static collectVideoVariants(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokMediaVariant;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    if-nez p0, :cond_d

    return-object v0

    :cond_d
    const-string v2, "getBitRate"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/lang/Iterable;

    if-eqz v3, :cond_2b

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v1, p0, v3, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->addBitRateVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1d

    :cond_2b
    nop

    const-string v2, "getDownloadNoWatermarkAddr"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "H.264"

    const/4 v6, 0x0

    move-object v2, p0

    move-object v4, p1

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokMediaDownloader;->addFallbackVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Z)V

    nop

    const-string p0, "getPlayAddrH264"

    invoke-static {v2, p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "H.264"

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokMediaDownloader;->addFallbackVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Z)V

    nop

    const-string p0, "getPlayAddrBytevc1"

    invoke-static {v2, p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "HEVC"

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokMediaDownloader;->addFallbackVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Z)V

    nop

    const-string p0, "getPlayAddr"

    invoke-static {v2, p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "H.264"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->codecFor(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokMediaDownloader;->addFallbackVariant(Ljava/util/List;Ljava/util/Set;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance p0, Ldev/fotok/bridge/FoTokMediaDownloader$1;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokMediaDownloader$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static varargs containsCodec(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_18

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_18
    return v1
.end method

.method private static createVariant(Ljava/util/List;Ljava/lang/String;IIJLjava/lang/String;)Ldev/fotok/bridge/FoTokMediaVariant;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "IIJ",
            "Ljava/lang/String;",
            ")",
            "Ldev/fotok/bridge/FoTokMediaVariant;"
        }
    .end annotation

    if-lez p2, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "p"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    :cond_16
    const-string v0, "\u0418\u0441\u0445\u043e\u0434\u043d\u043e\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e"

    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-lez p3, :cond_4e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v3, p3, 0x3e8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u041a\u0431\u0438\u0442/\u0441"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4e
    const-wide/16 v3, 0x0

    cmp-long v1, p4, v3

    if-lez v1, :cond_5b

    invoke-static {p4, p5}, Ldev/fotok/bridge/FoTokMediaDownloader;->formatSize(J)Ljava/lang/String;

    move-result-object p4

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_66

    const-string p4, "\u0413\u043e\u0442\u043e\u0432\u044b\u0439 MP4 \u0441\u043e \u0437\u0432\u0443\u043a\u043e\u043c"

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_66
    if-lez p2, :cond_6d

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    goto :goto_6f

    :cond_6d
    const-string p4, "source"

    :goto_6f
    const-string p5, "HEVC"

    invoke-virtual {p5, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_7a

    const-string p5, "hevc"

    goto :goto_7c

    :cond_7a
    const-string p5, "h264"

    :goto_7c
    new-instance v1, Ldev/fotok/bridge/FoTokMediaVariant;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FoTok_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-lez p2, :cond_source_suffix

    const-string p4, "p_"

    goto :goto_file_suffix

    :cond_source_suffix
    const-string p4, "_"

    :goto_file_suffix

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v4, p0

    move v6, p2

    move v7, p3

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Ldev/fotok/bridge/FoTokMediaVariant;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;IILjava/lang/String;)V

    return-object v1
.end method

.method public static downloadAvatar(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 10

    if-eqz p0, :done

    if-eqz p1, :done

    :try_start
    const-string v0, "getAvatarLarger"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :avatar_ready

    const-string v0, "getAvatar300"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :avatar_ready

    const-string v0, "getAvatarMedium"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :avatar_ready

    const-string v0, "getAvatarThumb"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :avatar_ready

    const-string v0, "Не удалось найти аватарку"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :avatar_ready
    const-string v0, "getUid"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "avatar"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FoTok_avatar_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v0, Ldev/fotok/bridge/FoTokMediaVariant;

    const-string v1, "Аватарка"

    const-string v2, ""

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "image"

    invoke-direct/range {v0 .. v7}, Ldev/fotok/bridge/FoTokMediaVariant;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;IILjava/lang/String;)V

    const-string v1, "FoTokMedia"

    const-string v2, "Avatar: downloading largest URL model"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->startAvatarImage(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v0

    const-string v1, "FoTokMedia"

    const-string v2, "Unable to resolve avatar"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "Не удалось скачать аватарку"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method public static downloadAudio(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 10

    if-eqz p0, :cond_7f

    if-nez p1, :cond_6

    goto/16 :goto_7f

    :cond_6
    :try_start_6
    const-string v0, "getMusic"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getPlayUrl"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_28

    const-string v1, "getReuseAudioPlayUrl"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move-object v3, v1

    goto :goto_29

    :cond_28
    move-object v3, v1

    :goto_29
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_35

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0439\u0442\u0438 \u0437\u0432\u0443\u043a\u043e\u0432\u0443\u044e \u0434\u043e\u0440\u043e\u0436\u043a\u0443"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_35
    const-string v0, "getAid"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "audio"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ldev/fotok/bridge/FoTokMediaVariant;

    const-string v1, "\u0417\u0432\u0443\u043a\u043e\u0432\u0430\u044f \u0434\u043e\u0440\u043e\u0436\u043a\u0430"

    const-string v2, ""

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FoTok_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "_audio"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "audio"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v7}, Ldev/fotok/bridge/FoTokMediaVariant;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;IILjava/lang/String;)V

    const/4 p1, 0x1

    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->start(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;Z)V
    :try_end_6f
    .catchall {:try_start_6 .. :try_end_6f} :catchall_70

    goto :goto_7e

    :catchall_70
    move-exception v0

    move-object p1, v0

    const-string v0, "FoTokMedia"

    const-string v1, "Unable to resolve audio"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0437\u0432\u0443\u043a"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_7e
    return-void

    :cond_7f
    :goto_7f
    return-void
.end method

.method private static downloadBestStoryVideo(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 5

    const-string v0, "getVideo"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getAid"

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "story"

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->collectVideoVariants(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :download_best

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0439\u0442\u0438 \u0432\u0438\u0434\u0435\u043e \u0438\u0441\u0442\u043e\u0440\u0438\u0438"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :download_best
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/fotok/bridge/FoTokMediaVariant;

    const-string v1, "FoTokMedia"

    const-string v2, "Story video: downloading best quality"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->startVideo(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V

    return-void
.end method

.method public static downloadStory(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 12

    if-eqz p0, :done

    if-eqz p1, :done

    :try_start
    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->resolveStoryImage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :download_image

    const-string v0, "getVideo"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :missing_media

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->downloadBestStoryVideo(Landroid/content/Context;Ljava/lang/Object;)V

    return-void

    :missing_media
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0439\u0442\u0438 \u043c\u0435\u0434\u0438\u0430 \u0438\u0441\u0442\u043e\u0440\u0438\u0438"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :download_image
    const-string v0, "getAid"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "story"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FoTok_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_story"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v0, Ldev/fotok/bridge/FoTokMediaVariant;

    const-string v1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f"

    const-string v2, ""

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "image"

    invoke-direct/range {v0 .. v7}, Ldev/fotok/bridge/FoTokMediaVariant;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;IILjava/lang/String;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->startImage(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v0

    const-string v1, "FoTokMedia"

    const-string v2, "Unable to resolve story media"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0441\u0442\u043e\u0440\u0438\u044e"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method private static formatSize(J)Ljava/lang/String;
    .registers 8

    const-wide/32 v0, 0x100000

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p0, v0

    if-ltz v4, :cond_21

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.1f \u041c\u0411"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    const-wide/16 v0, 0x400

    cmp-long v4, p0, v0

    if-ltz v4, :cond_3f

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%.1f \u041a\u0411"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0411"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static first(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :done

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :done

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static intValue(Ljava/lang/Object;)I
    .registers 2

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_16

    return-object p0

    :catchall_16
    move-exception p0

    return-object v0
.end method

.method private static readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :try_field

    return-object v0

    :try_field
    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception p0

    return-object v0
.end method

.method private static isDashFormat(Ljava/lang/Object;)Z
    .registers 2

    const-string v0, ""

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "dash"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_20

    const-string v2, " \u00b7 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static longValue(Ljava/lang/Object;)J
    .registers 3

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_d

    :cond_b
    const-wide/16 v0, 0x0

    :goto_d
    return-wide v0
.end method

.method private static markUnique(Ljava/util/Set;Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    return v1

    :cond_15
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0
.end method

.method private static resolution(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    const-string v0, "getWidth"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result v1

    const-string v2, "getHeight"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result p0

    if-lez v1, :cond_1d

    if-lez p0, :cond_1d

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_1d
    if-lez p0, :cond_20

    return p0

    :cond_20
    if-lez v1, :cond_23

    return v1

    :cond_23
    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->intValue(Ljava/lang/Object;)I

    move-result p1

    if-lez p0, :cond_3c

    if-lez p1, :cond_3c

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_3c
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static bestPhotoImage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :done

    const-string v0, "displayImageNoWatermark"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :done

    const-string v0, "targetMultiRateImageUrl"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :done

    const-string v0, "dynamicImage"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :done

    const-string v0, "thumbnail"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static photoImages(Ljava/lang/Object;)Ljava/util/List;
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "getPhotoModeImageInfo"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getImageList"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Iterable;

    if-eqz v2, :done

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->bestPhotoImage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :loop

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :loop

    :done
    return-object v0
.end method

.method public static isPhotoPost(Ljava/lang/Object;)Z
    .registers 2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->photoImages(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static downloadPhotos(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)V
    .registers 14

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_context

    move-object p0, v0

    :use_context
    const-string v0, "getAid"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "photo"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v9

    const-string v0, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0444\u043e\u0442\u043e\u2026"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v10, 0x0

    :loop
    if-ge v10, v9, :done

    invoke-interface {p2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->urls(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FoTok_"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_photo"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    if-le v9, v0, :name_ready

    const-string v0, "_"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v10, 0x1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :name_ready
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v0, Ldev/fotok/bridge/FoTokMediaVariant;

    const-string v1, "\u0424\u043e\u0442\u043e"

    const-string v2, ""

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "image"

    invoke-direct/range {v0 .. v7}, Ldev/fotok/bridge/FoTokMediaVariant;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;IILjava/lang/String;)V

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->startImageTask(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V

    add-int/lit8 v10, v10, 0x1

    goto :loop

    :done
    return-void
.end method

.method private static resolveStoryImage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :done

    const-string v1, "getPhotoModeImageInfo"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getImageList"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :photo_mode_image

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->bestPhotoImage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :done

    :photo_mode_image
    const-string v2, "getPhotoModeImageList"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "urlModel"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMediaDownloader;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :done

    const-string v1, "getImageInfos"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "getLabelLarge"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "media"

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_e

    :cond_6
    const-string v1, "[^A-Za-z0-9_-]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_e
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    return-object v0

    :cond_15
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x30

    if-le v0, v1, :cond_22

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_22
    return-object p0
.end method

.method private static shouldAskVideoQuality(Landroid/content/Context;)Z
    .registers 4

    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fotok.download.ask_quality"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static showVideo(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 10

    if-eqz p0, :done

    if-eqz p1, :done

    :try_start
    invoke-static {p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->photoImages(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :video_media

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->downloadPhotos(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)V

    return-void

    :video_media
    const-string v0, "getVideo"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getAid"

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "video"

    invoke-static {p1, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->collectVideoVariants(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :has_variants

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0439\u0442\u0438 \u0432\u0438\u0434\u0435\u043e \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :has_variants
    invoke-static {p0}, Ldev/fotok/bridge/FoTokMediaDownloader;->shouldAskVideoQuality(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :show_quality_picker

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/fotok/bridge/FoTokMediaVariant;

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->startVideo(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V

    return-void

    :show_quality_picker
    const/4 v0, 0x1

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokTikTokApi;->getFragmentManager(Landroid/content/Context;Z)Landroidx/fragment/app/FragmentManager;

    move-result-object v6

    if-eqz v6, :unsupported_context

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [LX/0qcq;

    const/4 v2, 0x0

    :quality_loop
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :show_sheet

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokMediaVariant;

    new-instance v4, LX/0qcq;

    invoke-direct {v4}, LX/0qcq;-><init>()V

    iget-object v5, v3, Ldev/fotok/bridge/FoTokMediaVariant;->title:Ljava/lang/String;

    iput-object v5, v4, LX/0qcr;->LIZ:Ljava/lang/String;

    iget-object v5, v3, Ldev/fotok/bridge/FoTokMediaVariant;->details:Ljava/lang/String;

    iput-object v5, v4, LX/0qcq;->LJFF:Ljava/lang/String;

    new-instance v5, Ldev/fotok/bridge/FoTokMediaQualityClick;

    invoke-direct {v5, p0, v3}, Ldev/fotok/bridge/FoTokMediaQualityClick;-><init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V

    iput-object v5, v4, LX/0qcr;->LJ:Landroid/view/View$OnClickListener;

    aput-object v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :quality_loop

    :show_sheet
    new-instance v2, LX/0qco;

    invoke-direct {v2}, LX/0qco;-><init>()V

    invoke-virtual {v2, v1}, LX/0qco;->LIZIZ([LX/0qcq;)V

    iget-object v3, v2, LX/0qco;->LIZ:Lcom/bytedance/tux/sheet/actionsheet/TuxActionSheet;

    const-string v4, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e"

    iput-object v4, v3, Lcom/bytedance/tux/sheet/actionsheet/TuxActionSheet;->LLJZ:Ljava/lang/CharSequence;

    invoke-virtual {v2}, LX/0qco;->LIZJ()Lcom/bytedance/tux/sheet/actionsheet/TuxActionSheet;

    move-result-object v1

    const-string v3, "fotok_media_quality"

    invoke-virtual {v1, v6, v3}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception p1

    const-string v0, "FoTokMedia"

    const-string v1, "Unable to show video qualities"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u044b\u0431\u043e\u0440 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u0430"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :unsupported_context
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u044b\u0431\u043e\u0440 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u0430"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method private static start(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;Z)V
    .registers 5

    if-eqz p0, :cond_34

    if-eqz p1, :cond_34

    iget-object v0, p1, Ldev/fotok/bridge/FoTokMediaVariant;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_34

    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_14

    goto :goto_15

    :cond_14
    move-object p0, v0

    :goto_15
    if-eqz p2, :cond_1a

    const-string v0, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0437\u0432\u0443\u043a\u0430\u2026"

    goto :goto_1c

    :cond_1a
    const-string v0, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0432\u0438\u0434\u0435\u043e\u2026"

    :goto_1c
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/fotok/bridge/FoTokMediaDownloadTask;

    invoke-direct {v1, p0, p1, p2}, Ldev/fotok/bridge/FoTokMediaDownloadTask;-><init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;Z)V

    if-eqz p2, :cond_2b

    const-string p0, "FoTokAudioDownload"

    goto :goto_2d

    :cond_2b
    const-string p0, "FoTokVideoDownload"

    :goto_2d
    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_34
    :goto_34
    return-void
.end method

.method private static startImage(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    .registers 6

    if-eqz p0, :done

    if-eqz p1, :done

    iget-object v0, p1, Ldev/fotok/bridge/FoTokMediaVariant;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_context

    move-object p0, v0

    :use_context
    const-string v0, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0438\u0441\u0442\u043e\u0440\u0438\u0438\u2026"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokMediaDownloader;->startImageTask(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V

    :done
    return-void
.end method

.method private static startImageTask(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    .registers 6

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/fotok/bridge/FoTokMediaDownloadTask;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, p0, p1, v2, v3}, Ldev/fotok/bridge/FoTokMediaDownloadTask;-><init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;ZZ)V

    const-string v2, "FoTokStoryDownload"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static startAvatarImage(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    .registers 9

    if-eqz p0, :done

    if-eqz p1, :done

    iget-object v0, p1, Ldev/fotok/bridge/FoTokMediaVariant;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_context

    move-object p0, v0

    :use_context
    const-string v0, "Скачивание аватарки…"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/fotok/bridge/FoTokMediaDownloadTask;

    move-object v2, p0

    move-object v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v6}, Ldev/fotok/bridge/FoTokMediaDownloadTask;-><init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;ZZZ)V

    const-string v2, "FoTokAvatarDownload"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :done
    return-void
.end method

.method static startVideo(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->start(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;Z)V

    return-void
.end method

.method private static stringValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_3

    goto :goto_7

    :cond_3
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_7
    return-object p1
.end method

.method private static styledLabel(Ldev/fotok/bridge/FoTokMediaVariant;)Ljava/lang/CharSequence;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokMediaVariant;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokMediaVariant;->details:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v2, Landroid/text/style/StyleSpan;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget-object v4, p0, Ldev/fotok/bridge/FoTokMediaVariant;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x21

    invoke-virtual {v1, v2, v5, v4, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v2, Landroid/text/style/RelativeSizeSpan;

    const v4, 0x3f47ae14    # 0.78f

    invoke-direct {v2, v4}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    iget-object p0, p0, Ldev/fotok/bridge/FoTokMediaVariant;->title:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr p0, v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v2, p0, v0, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v1
.end method

.method private static urls(Ljava/lang/Object;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v1, "getUrlList"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/Iterable;

    if-eqz v1, :cond_3e

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_22

    goto :goto_15

    :cond_22
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3a

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d

    :cond_3a
    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_3d
    goto :goto_15

    :cond_3e
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method
