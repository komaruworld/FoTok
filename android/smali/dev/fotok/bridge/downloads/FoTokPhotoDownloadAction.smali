.class public final Ldev/fotok/bridge/FoTokPhotoDownloadAction;
.super Ljava/lang/Object;
.source "FoTokPhotoDownloadAction.java"

.implements Lkotlin/jvm/functions/Function0;
.implements Lkotlin/jvm/functions/Function1;
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;

.field private static final TAG:Ljava/lang/String; = "FoTokPhotoDownload"

.field private final context:Landroid/content/Context;

.field private final fromMessage:Z

.field private final postPhotos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;"
        }
    .end annotation
.end field

.field private final target:Ljava/lang/Object;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;Z)V
    .registers 5

    .line 21
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;-><init>(Landroid/content/Context;Ljava/lang/Object;ZLjava/util/List;)V

    .line 22
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/Object;ZLjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Object;",
            "Z",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    if-nez p1, :cond_7

    const/4 v0, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 30
    :goto_b
    if-nez v0, :cond_e

    goto :goto_f

    :cond_e
    move-object p1, v0

    :goto_f
    iput-object p1, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->context:Landroid/content/Context;

    .line 31
    iput-object p2, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->target:Ljava/lang/Object;

    .line 32
    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->fromMessage:Z

    .line 33
    iput-object p4, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->postPhotos:Ljava/util/List;

    .line 34
    return-void
.end method

.method private start()V
    .registers 3

    .line 72
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->context:Landroid/content/Context;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->target:Ljava/lang/Object;

    if-nez v0, :cond_9

    goto :goto_1b

    .line 75
    :cond_9
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->context:Landroid/content/Context;

    const-string v1, "\u0421\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0444\u043e\u0442\u043e\u2026"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 76
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "FoTokPhotoDownload"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 77
    return-void

    .line 73
    :cond_1b
    :goto_1b
    return-void
.end method

.method static startPost(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;",
            ">;)V"
        }
    .end annotation

    .line 37
    new-instance v0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, p2}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;-><init>(Landroid/content/Context;Ljava/lang/Object;ZLjava/util/List;)V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->start()V

    .line 38
    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .registers 2

    .line 42
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->start()V

    .line 43
    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 48
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->start()V

    .line 49
    sget-object p1, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 54
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->start()V

    .line 55
    return-void
.end method

.method public run()V
    .registers 4

    .line 60
    :try_start_0
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->postPhotos:Ljava/util/List;

    if-eqz v0, :cond_e

    .line 61
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->target:Ljava/lang/Object;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->postPhotos:Ljava/util/List;

    invoke-static {v0, v1, v2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->downloadPost(Landroid/content/Context;Ljava/lang/Object;Ljava/util/List;)V

    goto :goto_17

    .line 63
    :cond_e
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->target:Ljava/lang/Object;

    iget-boolean v2, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->fromMessage:Z

    invoke-static {v0, v1, v2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->download(Landroid/content/Context;Ljava/lang/Object;Z)V
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    .line 68
    :goto_17
    goto :goto_27

    .line 65
    :catchall_18
    move-exception v0

    .line 66
    const-string v1, "FoTokPhotoDownload"

    const-string v2, "Photo download crashed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 67
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloadAction;->context:Landroid/content/Context;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0444\u043e\u0442\u043e"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 69
    :goto_27
    return-void
.end method
