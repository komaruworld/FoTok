.class final Ldev/fotok/bridge/FoTokArchiveTask;
.super Ljava/lang/Object;
.source "FoTokArchiveTask.java"
.implements Ljava/lang/Runnable;

# static fields

.field private static final MAX_PENDING:I = 0x80

.field private static final MAX_RECENT:I = 0x100

.field private static final RECALL_RESERVE:I = 0x10

.field private static final RECENT:Ljava/util/LinkedHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ldev/fotok/bridge/FoTokArchiveTask;",
            ">;"
        }
    .end annotation
.end field

.field private static final RECHECK_NS:J = 0x12a05f200L

.field private static pending:I

# instance fields

.field private final account:Ljava/lang/String;

.field private copy:Ljava/lang/Object;

.field private final key:Ljava/lang/String;

.field private final queuedAt:J

.field private final state:I

.field private final text:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final version:J

# direct methods

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;JILjava/lang/String;JLjava/lang/Object;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokArchiveTask;->key:Ljava/lang/String;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokArchiveTask;->account:Ljava/lang/String;

    iput-wide p3, p0, Ldev/fotok/bridge/FoTokArchiveTask;->version:J

    iput p5, p0, Ldev/fotok/bridge/FoTokArchiveTask;->state:I

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokArchiveTask;->text:Ljava/lang/ref/WeakReference;

    iput-wide p7, p0, Ldev/fotok/bridge/FoTokArchiveTask;->queuedAt:J

    iput-object p9, p0, Ldev/fotok/bridge/FoTokArchiveTask;->copy:Ljava/lang/Object;

    return-void
.end method

.method static clear()V
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    monitor-exit v0

    return-void

    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method static submit(Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;JJIZZLjava/lang/String;Ljava/lang/Object;Ljava/util/List;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JJIZZ",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move-wide/from16 v2, p5

    move/from16 v4, p9

    if-eqz v0, :cond_149

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_149

    const-wide/16 v5, 0x0

    cmp-long v5, v2, v5

    if-gtz v5, :cond_20

    if-eqz v1, :cond_149

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_20

    goto/16 :goto_149

    :cond_20
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, p1

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    if-lez v5, :cond_4a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "s"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    goto :goto_59

    :cond_4a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    :goto_59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    mul-int/lit8 v0, v4, 0x1f

    const/4 v1, 0x0

    if-eqz p10, :cond_6c

    const/4 v2, 0x2

    goto :goto_6d

    :cond_6c
    move v2, v1

    :goto_6d
    add-int/2addr v0, v2

    add-int v0, v0, p11

    mul-int/lit8 v0, v0, 0x1f

    invoke-static/range {p13 .. p13}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokMessageJson;->archiveMedia(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    if-eqz p14, :cond_9c

    invoke-interface/range {p14 .. p14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_88
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v0, v0, 0x1f

    invoke-static {v3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v0, v3

    goto :goto_88

    :cond_9a
    move v12, v0

    goto :goto_9d

    :cond_9c
    move v12, v0

    :goto_9d
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    sget-object v2, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    monitor-enter v2

    :try_start_a4
    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/fotok/bridge/FoTokArchiveTask;

    if-eqz v0, :cond_d9

    iget-wide v5, v0, Ldev/fotok/bridge/FoTokArchiveTask;->version:J

    cmp-long v3, v5, p7

    if-nez v3, :cond_d9

    iget v3, v0, Ldev/fotok/bridge/FoTokArchiveTask;->state:I

    if-ne v3, v12, :cond_d9

    iget-object v3, v0, Ldev/fotok/bridge/FoTokArchiveTask;->text:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v13, p12

    invoke-static {v3, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_db

    iget-object v3, v0, Ldev/fotok/bridge/FoTokArchiveTask;->copy:Ljava/lang/Object;

    if-nez v3, :cond_d7

    iget-wide v5, v0, Ldev/fotok/bridge/FoTokArchiveTask;->queuedAt:J

    sub-long v5, v14, v5

    const-wide v10, 0x12a05f200L

    cmp-long v3, v5, v10

    if-gez v3, :cond_db

    :cond_d7
    monitor-exit v2

    return-void

    :cond_d9
    move-object/from16 v13, p12

    :cond_db
    if-nez p10, :cond_e7

    if-nez p11, :cond_e7

    const v3, 0xc365

    if-ne v4, v3, :cond_e5

    goto :goto_e7

    :cond_e5
    move v3, v1

    goto :goto_e8

    :cond_e7
    :goto_e7
    move v3, v7

    :goto_e8
    sget v4, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    if-eqz v3, :cond_ee

    const/16 v1, 0x10

    :cond_ee
    add-int/lit16 v1, v1, 0x80

    if-lt v4, v1, :cond_f9

    if-eqz v3, :cond_f7

    invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokDeletedMessages;->markRecalled(Ljava/lang/Object;)V

    :cond_f7
    monitor-exit v2

    return-void

    :cond_f9
    invoke-static/range {p2 .. p2}, Ldev/fotok/bridge/FoTokMessageJson;->copyForArchive(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    if-nez v16, :cond_101

    monitor-exit v2

    return-void

    :cond_101
    move v1, v7

    new-instance v7, Ldev/fotok/bridge/FoTokArchiveTask;

    move-wide/from16 v10, p7

    invoke-direct/range {v7 .. v16}, Ldev/fotok/bridge/FoTokArchiveTask;-><init>(Ljava/lang/String;Ljava/lang/String;JILjava/lang/String;JLjava/lang/Object;)V

    if-nez v0, :cond_128

    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    const/16 v3, 0x100

    if-lt v0, v3, :cond_128

    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    sget-object v3, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_128
    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v8, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    add-int/2addr v0, v1

    sput v0, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I
    :try_end_132
    .catchall {:try_start_a4 .. :try_end_132} :catchall_146

    move-object/from16 v0, p0

    :try_start_134
    invoke-interface {v0, v7}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_137
    .catch Ljava/lang/RuntimeException; {:try_start_134 .. :try_end_137} :catch_13a
    .catchall {:try_start_134 .. :try_end_137} :catchall_146

    nop

    :try_start_138
    monitor-exit v2

    return-void

    :catch_13a
    move-exception v0

    sget v3, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    sub-int/2addr v3, v1

    sput v3, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    sget-object v1, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v8}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    throw v0

    :catchall_146
    move-exception v0

    monitor-exit v2
    :try_end_148
    .catchall {:try_start_138 .. :try_end_148} :catchall_146

    throw v0

    :cond_149
    :goto_149
    return-void
.end method

# virtual methods

.method public run()V
    .registers 4

    nop

    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Ldev/fotok/bridge/FoTokArchiveTask;->copy:Ljava/lang/Object;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokArchiveTask;->account:Ljava/lang/String;

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->processOnWorker(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_1b

    nop

    sget-object v1, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    monitor-enter v1

    :try_start_d
    sget v2, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    iput-object v0, p0, Ldev/fotok/bridge/FoTokArchiveTask;->copy:Ljava/lang/Object;

    nop

    monitor-exit v1

    goto :goto_39

    :catchall_18
    move-exception v0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_d .. :try_end_1a} :catchall_18

    throw v0

    :catchall_1b
    move-exception v1

    sget-object v1, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    monitor-enter v1

    :try_start_1f
    sget v2, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Ldev/fotok/bridge/FoTokArchiveTask;->pending:I

    iput-object v0, p0, Ldev/fotok/bridge/FoTokArchiveTask;->copy:Ljava/lang/Object;

    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokArchiveTask;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_38

    sget-object v0, Ldev/fotok/bridge/FoTokArchiveTask;->RECENT:Ljava/util/LinkedHashMap;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokArchiveTask;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_38
    monitor-exit v1

    :goto_39
    nop

    return-void

    :catchall_3b
    move-exception v0

    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_1f .. :try_end_3d} :catchall_3b

    throw v0
.end method
