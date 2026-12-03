.class final Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MediaTask"
.end annotation

.field final snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

.field final taskKey:Ljava/lang/String;

.method constructor <init>(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    .registers 3

    .line 2462
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2463
    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 2464
    iput-object p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->taskKey:Ljava/lang/String;

    .line 2465
    return-void
.end method

.method private static download(Ljava/lang/String;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;J)Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;
    .registers 20

    .line 2512
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->mediaRoot()Ljava/io/File;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3000()Ljava/io/File;

    move-result-object v2

    .line 2513
    const/4 v3, 0x0

    if-eqz v2, :cond_247

    if-eqz v0, :cond_247

    const-string v4, "https://"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_17

    goto/16 :goto_247

    .line 2516
    :cond_17
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->cacheKey()Ljava/lang/String;

    move-result-object v5

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->sha256(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2517
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".part"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2518
    nop

    .line 2519
    nop

    .line 2520
    nop

    .line 2522
    :try_start_53
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 2523
    const/4 v0, 0x0

    move v7, v0

    :goto_5a
    const/4 v8, 0x4

    if-ge v7, v8, :cond_fa

    .line 2524
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    check-cast v8, Ljava/net/HttpURLConnection;
    :try_end_63
    .catchall {:try_start_53 .. :try_end_63} :catchall_20c

    .line 2525
    const/16 v9, 0x2710

    :try_start_65
    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 2526
    const/16 v9, 0x4e20

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 2527
    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 2528
    const-string v9, "User-Agent"

    const-string v10, "TikTok 46.2.3 Android"

    invoke-virtual {v8, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2529
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9

    .line 2530
    const/16 v10, 0x12c

    if-lt v9, v10, :cond_c8

    const/16 v11, 0x190

    if-ge v9, v11, :cond_c8

    .line 2531
    const-string v9, "Location"

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2532
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8c
    .catchall {:try_start_65 .. :try_end_8c} :catchall_208

    .line 2533
    nop

    .line 2534
    if-nez v9, :cond_a1

    .line 2535
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    nop

    .line 2593
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2535
    :cond_a0
    return-object v3

    .line 2537
    :cond_a1
    :try_start_a1
    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, v6, v9}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 2538
    const-string v6, "https"

    invoke-virtual {v8}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_b0
    .catchall {:try_start_a1 .. :try_end_b0} :catchall_20c

    if-nez v6, :cond_c4

    .line 2539
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    nop

    .line 2593
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2539
    :cond_c3
    return-object v3

    .line 2523
    :cond_c4
    add-int/lit8 v7, v7, 0x1

    move-object v6, v8

    goto :goto_5a

    .line 2543
    :cond_c8
    const/16 v6, 0xc8

    if-lt v9, v6, :cond_ce

    if-lt v9, v10, :cond_fb

    .line 2544
    :cond_ce
    :try_start_ce
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->logStickerDownloadFailure(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    :try_end_e4
    .catchall {:try_start_ce .. :try_end_e4} :catchall_208

    .line 2545
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_f0

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_f0
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2545
    :cond_f9
    return-object v3

    .line 2523
    :cond_fa
    move-object v8, v3

    .line 2549
    :cond_fb
    if-nez v8, :cond_113

    .line 2550
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_109

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_109
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_112

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2550
    :cond_112
    return-object v3

    .line 2552
    :cond_113
    :try_start_113
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v6

    .line 2553
    cmp-long v6, v6, p2

    if-lez v6, :cond_136

    .line 2554
    const-string v0, "response is too large"

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->logStickerDownloadFailure(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    :try_end_120
    .catchall {:try_start_113 .. :try_end_120} :catchall_208

    .line 2555
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_12c

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_12c
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_135

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2555
    :cond_135
    return-object v3

    .line 2557
    :cond_136
    :try_start_136
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v6

    .line 2558
    iget-object v7, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-static {v7, v6}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->isAllowedMime(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_16e

    .line 2559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsupported MIME type "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->logStickerDownloadFailure(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    :try_end_158
    .catchall {:try_start_136 .. :try_end_158} :catchall_208

    .line 2560
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_164

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_164
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2560
    :cond_16d
    return-object v3

    .line 2562
    :cond_16e
    :try_start_16e
    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v7, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_177
    .catchall {:try_start_16e .. :try_end_177} :catchall_208

    .line 2563
    :try_start_177
    new-instance v9, Ljava/io/BufferedOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_181
    .catchall {:try_start_177 .. :try_end_181} :catchall_205

    .line 2564
    const v10, 0x8000

    :try_start_184
    new-array v10, v10, [B

    .line 2565
    const-wide/16 v11, 0x0

    .line 2567
    :goto_188
    invoke-virtual {v7, v10}, Ljava/io/InputStream;->read([B)I

    move-result v13

    const/4 v14, -0x1

    if-eq v13, v14, :cond_1a1

    .line 2568
    int-to-long v14, v13

    add-long/2addr v11, v14

    .line 2569
    cmp-long v14, v11, p2

    if-gtz v14, :cond_199

    .line 2572
    invoke-virtual {v9, v10, v0, v13}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_188

    .line 2570
    :cond_199
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Media exceeds private-cache limit"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2574
    :cond_1a1
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 2575
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v9}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V
    :try_end_1a7
    .catchall {:try_start_184 .. :try_end_1a7} :catchall_203

    .line 2576
    nop

    .line 2577
    :try_start_1a8
    iget-object v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-static {v6, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->extensionFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2578
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2579
    invoke-virtual {v5, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1e5

    .line 2580
    const-string v0, "cache file rename failed"

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->logStickerDownloadFailure(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    :try_end_1cf
    .catchall {:try_start_1a8 .. :try_end_1cf} :catchall_205

    .line 2581
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_1db

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_1db
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1e4

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2581
    :cond_1e4
    return-object v3

    .line 2583
    :cond_1e5
    :try_start_1e5
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v6, v11, v12}, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;-><init>(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_1ee
    .catchall {:try_start_1e5 .. :try_end_1ee} :catchall_205

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_1f9

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_1f9
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_202

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2583
    :cond_202
    return-object v0

    .line 2584
    :catchall_203
    move-exception v0

    goto :goto_210

    :catchall_205
    move-exception v0

    move-object v9, v3

    goto :goto_210

    :catchall_208
    move-exception v0

    move-object v7, v3

    move-object v9, v7

    goto :goto_210

    :catchall_20c
    move-exception v0

    move-object v7, v3

    move-object v8, v7

    move-object v9, v8

    .line 2585
    :goto_210
    :try_start_210
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->logStickerDownloadFailure(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    :try_end_21b
    .catchall {:try_start_210 .. :try_end_21b} :catchall_231

    .line 2586
    nop

    .line 2588
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v9}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_227

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_227
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_230

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2586
    :cond_230
    return-object v3

    .line 2588
    :catchall_231
    move-exception v0

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2589
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v9}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3200(Ljava/io/Closeable;)V

    .line 2590
    if-eqz v8, :cond_23d

    .line 2591
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2593
    :cond_23d
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_246

    .line 2594
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 2596
    :cond_246
    throw v0

    .line 2514
    :cond_247
    :goto_247
    return-object v3
.end method

.method private static extensionFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 2625
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_b

    :cond_5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 2626
    :goto_b
    const-string v0, "webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2627
    const-string p0, ".webp"

    return-object p0

    .line 2629
    :cond_16
    const-string v0, "gif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 2630
    const-string p0, ".gif"

    return-object p0

    .line 2632
    :cond_21
    const-string v0, "png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 2633
    const-string p0, ".png"

    return-object p0

    .line 2635
    :cond_2c
    const-string v0, "jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_75

    const-string v0, "jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3d

    goto :goto_75

    .line 2638
    :cond_3d
    const-string v0, "ogg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 2639
    const-string p0, ".ogg"

    return-object p0

    .line 2641
    :cond_48
    const-string v0, "mpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 2642
    const-string p0, ".mp3"

    return-object p0

    .line 2644
    :cond_53
    const-string v0, "mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_72

    const-string v0, "aac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_64

    goto :goto_72

    .line 2647
    :cond_64
    const-string p0, "voice"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6f

    const-string p0, ".audio"

    goto :goto_71

    :cond_6f
    const-string p0, ".image"

    :goto_71
    return-object p0

    .line 2645
    :cond_72
    :goto_72
    const-string p0, ".m4a"

    return-object p0

    .line 2636
    :cond_75
    :goto_75
    const-string p0, ".jpg"

    return-object p0
.end method

.method private static isAllowedMime(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 2611
    const/4 v0, 0x1

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_3b

    .line 2614
    :cond_a
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 2615
    const-string v1, "application/octet-stream"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 2616
    return v0

    .line 2618
    :cond_19
    const-string v1, "voice"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_34

    .line 2619
    const-string p0, "audio/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_33

    const-string p0, "video/mp4"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_32

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    :cond_33
    :goto_33
    return v0

    .line 2621
    :cond_34
    const-string p0, "image/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2612
    :cond_3b
    :goto_3b
    return v0
.end method

.method private static logStickerDownloadFailure(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;)V
    .registers 4

    .line 2600
    const-string v0, "sticker"

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 2601
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sticker cache candidate failed for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2604
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->identity()Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object p0

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2600(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2601
    const-string p1, "FoTokDeletedMessages"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2608
    :cond_34
    return-void
.end method

.method public run()V
    .registers 10

    .line 2470
    const-string v0, "sticker"

    :try_start_2
    const-string v1, "voice"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v2, v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 2471
    const-wide/32 v1, 0x4000000

    goto :goto_15

    :cond_12
    const-wide/32 v1, 0x800000

    .line 2472
    :goto_15
    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v3, v3, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1d
    .catchall {:try_start_2 .. :try_end_1d} :catchall_105

    const-string v4, "FoTokDeletedMessages"

    if-eqz v3, :cond_59

    .line 2473
    :try_start_21
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Caching sticker "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 2476
    invoke-virtual {v5}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->identity()Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object v5

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;
    invoke-static {v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2600(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " with "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v5, v5, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    .line 2478
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " candidates"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2473
    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2481
    :cond_59
    const/4 v3, 0x0

    :goto_5a
    iget-object v5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v5, v5, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_d0

    .line 2482
    iget-object v5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v5, v5, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2483
    iget-object v6, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    invoke-static {v5, v6, v1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->download(Ljava/lang/String;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;J)Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;

    move-result-object v5

    .line 2484
    if-nez v5, :cond_7a

    .line 2485
    nop

    .line 2481
    add-int/lit8 v3, v3, 0x1

    goto :goto_5a

    .line 2487
    :cond_7a
    # getter for: Ldev/fotok/bridge/FoTokDeletedMessages;->DATABASE_EXECUTOR:Ljava/util/concurrent/ExecutorService;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2700()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v3, v5, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->relativePath:Ljava/lang/String;

    iget-object v6, v5, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->mimeType:Ljava/lang/String;

    iget-wide v7, v5, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->byteCount:J

    invoke-static {v2, v3, v6, v7, v8}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->mediaUpdate(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2489
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 2490
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cached sticker "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 2493
    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->identity()Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object v1

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2600(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " as "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v5, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->mimeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2490
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2497
    :cond_c3
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->trimMediaCache()V
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2800()V
    :try_end_c6
    .catchall {:try_start_21 .. :try_end_c6} :catchall_105

    .line 2506
    # getter for: Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2900()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->taskKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2498
    return-void

    .line 2500
    :cond_d0
    :try_start_d0
    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fa

    .line 2501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to cache sticker "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 2503
    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->identity()Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    move-result-object v1

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->diagnosticKey(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2600(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2501
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_fa
    .catchall {:try_start_d0 .. :try_end_fa} :catchall_105

    .line 2506
    :cond_fa
    # getter for: Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2900()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->taskKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2507
    nop

    .line 2508
    return-void

    .line 2506
    :catchall_105
    move-exception v0

    # getter for: Ldev/fotok/bridge/FoTokDeletedMessages;->MEDIA_DOWNLOADS:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2900()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MediaTask;->taskKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2507
    throw v0
.end method
