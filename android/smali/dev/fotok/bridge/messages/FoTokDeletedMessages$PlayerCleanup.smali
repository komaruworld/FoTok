.class final Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PlayerCleanup"
.end annotation

.method private constructor <init>()V
    .registers 1

    .line 2707
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/fotok/bridge/FoTokDeletedMessages$1;)V
    .registers 2

    .line 2707
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;-><init>()V

    return-void
.end method

.method private cleanup(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 2722
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 2725
    goto :goto_5

    .line 2723
    :catchall_4
    move-exception v0

    .line 2726
    :goto_5
    # getter for: Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-static {}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3500()Landroid/media/MediaPlayer;

    move-result-object v0

    if-ne v0, p1, :cond_f

    .line 2727
    const/4 p1, 0x0

    # setter for: Ldev/fotok/bridge/FoTokDeletedMessages;->mediaPlayer:Landroid/media/MediaPlayer;
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3502(Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 2729
    :cond_f
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 2

    .line 2711
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;->cleanup(Landroid/media/MediaPlayer;)V

    .line 2712
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 2716
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokDeletedMessages$PlayerCleanup;->cleanup(Landroid/media/MediaPlayer;)V

    .line 2717
    const/4 p1, 0x1

    return p1
.end method
