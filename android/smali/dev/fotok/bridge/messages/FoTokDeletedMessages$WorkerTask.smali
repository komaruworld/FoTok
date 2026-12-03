.class final Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WorkerTask"
.end annotation

.field private static final CLEAR:I = 0x4

.field private static final EXPORT:I = 0x5

.field private static final MEDIA_METADATA:I = 0x7

.field private static final MEDIA_UPDATE:I = 0x6

.field private static final PRUNE:I = 0x3

.field private static final RECALL:I = 0x2

.field private static final SAVE:I = 0x1

.field final accountUid:Ljava/lang/String;

.field final byteCount:J

.field final destination:Landroid/net/Uri;

.field final identity:Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

.field final mimeType:Ljava/lang/String;

.field final operation:I

.field final relativePath:Ljava/lang/String;

.field final snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

.method constructor <init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 10

    .line 2393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2394
    iput p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    .line 2395
    iput-object p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 2396
    iput-object p3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->identity:Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    .line 2397
    iput-object p4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->accountUid:Ljava/lang/String;

    .line 2398
    iput-object p5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->destination:Landroid/net/Uri;

    .line 2399
    iput-object p6, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->relativePath:Ljava/lang/String;

    .line 2400
    iput-object p7, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->mimeType:Ljava/lang/String;

    .line 2401
    iput-wide p8, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->byteCount:J

    .line 2402
    return-void
.end method

.method static clear(Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 11

    .line 2417
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p0

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method static export(Ljava/lang/String;Landroid/net/Uri;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 12

    .line 2421
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method static mediaMetadata(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 11

    .line 2431
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method static mediaUpdate(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 15

    .line 2426
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x6

    const/4 v3, 0x0

    move-object v2, p0

    move-object v6, p1

    move-object v7, p2

    move-wide v8, p3

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method static prune()Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 10

    .line 2413
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method static recall(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 11

    .line 2409
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method static save(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;
    .registers 11

    .line 2405
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-direct/range {v0 .. v9}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;-><init>(ILdev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;J)V

    return-object v0
.end method

.method public run()V
    .registers 6

    .line 2437
    :try_start_0
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    .line 2438
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->persist(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2000(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    goto :goto_52

    .line 2439
    :cond_b
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    .line 2440
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->identity:Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->persistRecall(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)V
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2100(Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)V

    goto :goto_52

    .line 2441
    :cond_16
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1f

    .line 2442
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->prune()Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;

    goto :goto_52

    .line 2443
    :cond_1f
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2a

    .line 2444
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->accountUid:Ljava/lang/String;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->clearAccount(Ljava/lang/String;)V
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2200(Ljava/lang/String;)V

    goto :goto_52

    .line 2445
    :cond_2a
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_37

    .line 2446
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->accountUid:Ljava/lang/String;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->destination:Landroid/net/Uri;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->exportAccount(Ljava/lang/String;Landroid/net/Uri;)V
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2300(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_52

    .line 2447
    :cond_37
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_48

    .line 2448
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->relativePath:Ljava/lang/String;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->mimeType:Ljava/lang/String;

    iget-wide v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->byteCount:J

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->updateCachedMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)V
    invoke-static {v0, v1, v2, v3, v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2400(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_52

    .line 2449
    :cond_48
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_52

    .line 2450
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->persistMediaMetadata(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$2500(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    :try_end_52
    .catchall {:try_start_0 .. :try_end_52} :catchall_53

    .line 2454
    :cond_52
    :goto_52
    goto :goto_6e

    .line 2452
    :catchall_53
    move-exception v0

    .line 2453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deleted-message task failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$WorkerTask;->operation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FoTokDeletedMessages"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2455
    :goto_6e
    return-void
.end method
