.class public final Ldev/fotok/bridge/FoTokRssFetcher;
.super Ljava/lang/Object;
.source "FoTokRssFetcher.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addByPublishedAt(Ljava/util/List;Ldev/fotok/bridge/FoTokRssFeed;)V
    .locals 7

    iget-wide v0, p1, Ldev/fotok/bridge/FoTokRssFeed;->publishedAt:J

    const/4 v2, 0x0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    :loop
    if-ge v2, v3, :append

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/fotok/bridge/FoTokRssFeed;

    iget-wide v5, v4, Ldev/fotok/bridge/FoTokRssFeed;->publishedAt:J

    cmp-long v4, v0, v5

    if-ltz v4, :insert

    add-int/lit8 v2, v2, 0x1

    goto :loop

    :insert
    invoke-interface {p0, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void

    :append
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static addItem(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 14

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    invoke-static {v7, v10, v9, v8}, Ldev/fotok/bridge/FoTokRssFetcher;->makeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :has_key

    const/4 v0, 0x0

    return v0

    :has_key
    invoke-static {v8}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v9}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v12}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :content_ready

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :content_ready

    const/4 v0, 0x0

    return v0

    :content_ready
    invoke-static {v11}, Ldev/fotok/bridge/FoTokRssFetcher;->parseDate(Ljava/lang/String;)J

    move-result-wide v4

    new-instance v6, Ldev/fotok/bridge/FoTokRssFeed;

    move-object v7, v0

    move-object v8, v1

    move-object v9, v2

    move-object v10, v3

    move-wide v11, v4

    move-object/from16 v13, p1

    invoke-direct/range {v6 .. v13}, Ldev/fotok/bridge/FoTokRssFeed;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    move-object/from16 v7, p0

    invoke-static {v7, v6}, Ldev/fotok/bridge/FoTokRssFetcher;->addByPublishedAt(Ljava/util/List;Ldev/fotok/bridge/FoTokRssFeed;)V

    const/4 v0, 0x1

    return v0
.end method

.method public static fetchAll(Landroid/content/Context;)Ljava/util/List;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->getFeedUrls(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :done

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :feed_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssFetcher;->fetchOne(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :feed_loop

    const/4 v5, 0x1

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :item_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :feed_loop

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/fotok/bridge/FoTokRssFeed;

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokRssFetcher;->addByPublishedAt(Ljava/util/List;Ldev/fotok/bridge/FoTokRssFeed;)V

    goto :item_loop
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v1

    const-string v2, "FoTokRss"

    const-string v3, "RSS fetchAll failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    if-nez v5, :return_items

    const/4 v0, 0x0

    :return_items
    return-object v0
.end method

.method private static openConnection(Landroid/content/Context;Ljava/net/URL;)Ljava/net/URLConnection;
    .locals 1

    sget-object v0, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {p1, v0}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method

.method private static fetchOne(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :done

    :try_start
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokRssFetcher;->openConnection(Landroid/content/Context;Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v4

    const/16 v5, 0x3a98

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v4, v5}, Ljava/net/URLConnection;->setReadTimeout(I)V

    instance-of v6, v4, Ljava/net/HttpURLConnection;

    if-eqz v6, :stream

    move-object v6, v4

    check-cast v6, Ljava/net/HttpURLConnection;

    const-string v7, "User-Agent"

    const-string v8, "FoTok RSS"

    invoke-virtual {v6, v7, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :stream
    invoke-virtual {v4}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {p0, v1, p1}, Ldev/fotok/bridge/FoTokRssFetcher;->parseXml(Landroid/content/Context;Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v1, :disconnect

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :disconnect
    instance-of v5, v4, Ljava/net/HttpURLConnection;

    if-eqz v5, :done

    check-cast v4, Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v2

    const-string v3, "FoTokRss"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RSS feed fetch failed for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v1, :done

    :try_close
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_close_end
    .catchall {:try_close .. :try_close_end} :ignored_close

    goto :done

    :ignored_close
    move-exception v1

    :done
    return-object v0
.end method

.method private static makeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :build

    invoke-static {p2}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :build

    invoke-static {p3}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :build
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :has_key

    const-string p0, ""

    return-object p0

    :has_key
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseDate(Ljava/lang/String;)J
    .locals 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :fallback_now

    :epoch_start
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :rss_numeric_zone

    return-wide v0
    :epoch_end
    .catch Ljava/lang/NumberFormatException; {:epoch_start .. :epoch_end} :epoch_failed

    :epoch_failed
    move-exception v2

    :rss_numeric_zone
    const-string v2, "EEE, d MMM yyyy HH:mm:ss Z"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssFetcher;->parseDateWithPattern(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :done

    const-string v2, "EEE, d MMM yyyy HH:mm:ss z"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssFetcher;->parseDateWithPattern(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :done

    const-string v2, "yyyy-MM-dd'T'HH:mm:ss.SSSXXX"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssFetcher;->parseDateWithPattern(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :done

    const-string v2, "yyyy-MM-dd'T'HH:mm:ssXXX"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssFetcher;->parseDateWithPattern(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :done

    :fallback_now
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :done
    return-wide v0
.end method

.method private static parseDateWithPattern(Ljava/lang/String;Ljava/lang/String;)J
    .locals 4

    const-wide/16 v0, -0x1

    :try_start
    new-instance v2, Ljava/text/SimpleDateFormat;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, p1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    invoke-virtual {v2, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    if-eqz v2, :done

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end
    .catchall {:try_start .. :try_end} :parse_failed

    :done
    return-wide v0

    :parse_failed
    move-exception v2

    return-wide v0
.end method

.method private static parseXml(Landroid/content/Context;Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;
    .locals 20

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    const/4 v2, 0x0

    move-object/from16 v13, p1

    invoke-interface {v1, v13, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x0

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    const-string v16, ""

    const-string v17, ""

    const-string v18, ""

    const/16 v19, -0x1

    :loop
    const/4 v10, 0x1

    if-eq v2, v10, :done

    const/4 v10, 0x2

    if-ne v2, v10, :check_end

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "channel"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :start_channel

    const-string v11, "feed"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :check_item

    :start_channel
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v19

    goto :next

    :check_item
    const-string v11, "item"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :start_item

    const-string v11, "entry"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :inside_item

    :start_item
    const/4 v3, 0x1

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    goto :next

    :inside_item
    if-eqz v3, :outside_item

    const-string v11, "title"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :tag_link

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    goto :next

    :tag_link
    const-string v11, "link"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :tag_guid

    const/4 v11, 0x0

    const-string v12, "href"

    invoke-interface {v1, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :link_ready

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v11

    :link_ready
    move-object v5, v11

    goto :next

    :tag_guid
    const-string v11, "guid"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :read_key

    const-string v11, "id"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :tag_date

    :read_key
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v6

    goto :next

    :tag_date
    const-string v11, "pubDate"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :read_date

    const-string v11, "updated"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :tag_description

    :read_date
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v7

    goto :next

    :tag_description
    const-string v11, "description"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :read_description

    const-string v11, "summary"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :next

    :read_description
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v8

    goto :next

    :outside_item
    if-ltz v19, :next

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v12

    add-int/lit8 v11, v19, 0x1

    if-ne v12, v11, :next

    const-string v11, "title"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :channel_link

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v16

    goto :next

    :channel_link
    const-string v11, "link"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :channel_description

    const/4 v11, 0x0

    const-string v12, "href"

    invoke-interface {v1, v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ldev/fotok/bridge/FoTokRssFetcher;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :channel_link_ready

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v11

    :channel_link_ready
    move-object/from16 v17, v11

    goto :next

    :channel_description
    const-string v11, "description"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :read_channel_description

    const-string v11, "subtitle"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :read_channel_description

    const-string v11, "summary"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :next

    :read_channel_description
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v18

    goto :next

    :check_end
    const/4 v10, 0x3

    if-ne v2, v10, :next

    if-eqz v3, :check_channel_end

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "item"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :finish_item

    const-string v11, "entry"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :next

    :finish_item
    move-object v9, v0

    move-object/from16 v10, p2

    move-object v11, v4

    move-object v12, v5

    move-object v13, v6

    move-object v14, v7

    move-object v15, v8

    invoke-static/range {v9 .. v15}, Ldev/fotok/bridge/FoTokRssFetcher;->addItem(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    const/4 v3, 0x0

    const/16 v10, 0x14

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    if-lt v11, v10, :next

    goto :done

    :check_channel_end
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "channel"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :finish_channel

    const-string v11, "feed"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :next

    :finish_channel
    const/16 v19, -0x1

    :next
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :loop

    :done
    move-object/from16 v10, p0

    move-object/from16 v11, v16

    move-object/from16 v12, v18

    move-object/from16 v13, v17

    move-object/from16 v14, p2

    invoke-static/range {v10 .. v14}, Ldev/fotok/bridge/FoTokRssPrefs;->storeChannelMetadata(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static textOrEmpty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :empty

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :empty
    const-string v0, ""

    return-object v0
.end method
