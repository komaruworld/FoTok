.class public final Ldev/fotok/bridge/FoTokDirectVideo;
.super Ljava/lang/Object;
.source "FoTokDirectVideo.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FoTokCamera"

.field private static active:Ldev/fotok/bridge/FoTokDirectVideo;


# instance fields
.field private callback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

.field private directory:Ljava/io/File;

.field private handler:Landroid/os/Handler;

.field private final mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

.field private final previous:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private recorder:Landroid/media/MediaRecorder;

.field private recording:Z

.field private request:Landroid/hardware/camera2/CaptureRequest$Builder;

.field private session:Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

.field private started:J

.field private final surface:Landroid/view/Surface;

.field private video:Ljava/io/File;


# direct methods
.method private constructor <init>(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->previous:Ljava/util/HashSet;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    invoke-static {}, Landroid/media/MediaCodec;->createPersistentInputSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    return-void
.end method

.method private clear()V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    :cond_9
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_12
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->directory:Ljava/io/File;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->previous:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    return-void
.end method

.method public static declared-synchronized complete(Ljava/lang/String;I)V
    .registers 12

    const-class v0, Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v1, :cond_ad

    if-eqz p0, :cond_ad

    iget-object v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->directory:Ljava/io/File;

    if-eqz v2, :cond_ad

    iget-object v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->directory:Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c

    goto/16 :goto_ad

    :cond_1c
    iget-boolean p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    if-eqz p0, :cond_23

    invoke-static {}, Ldev/fotok/bridge/FoTokDirectVideo;->stop()V

    :cond_23
    iget-object p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_af

    if-nez p0, :cond_29

    monitor-exit v0

    return-void

    :cond_29
    :try_start_29
    iget-object p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->directory:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2f} :catch_9b
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_2f} :catch_99
    .catchall {:try_start_29 .. :try_end_2f} :catchall_97

    if-nez p0, :cond_36

    :try_start_31
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_af

    monitor-exit v0

    return-void

    :cond_36
    nop

    :try_start_37
    array-length v2, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_3a
    if-ge v4, v2, :cond_67

    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "[0-9]+_frag_v"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_64

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    iget-wide v8, v1, Ldev/fotok/bridge/FoTokDirectVideo;->started:J

    cmp-long v6, v6, v8

    if-ltz v6, :cond_64

    iget-object v6, v1, Ldev/fotok/bridge/FoTokDirectVideo;->previous:Ljava/util/HashSet;

    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_5a} :catch_9b
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_5a} :catch_99
    .catchall {:try_start_37 .. :try_end_5a} :catchall_97

    if-nez v6, :cond_64

    if-eqz v3, :cond_63

    :try_start_5e
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_af

    monitor-exit v0

    return-void

    :cond_63
    move-object v3, v5

    :cond_64
    add-int/lit8 v4, v4, 0x1

    goto :goto_3a

    :cond_67
    if-nez v3, :cond_8d

    :try_start_69
    const-string p1, "FoTokCamera"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No matching segment in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length p0, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " entries"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_88} :catch_9b
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_88} :catch_99
    .catchall {:try_start_69 .. :try_end_88} :catchall_97

    :try_start_88
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_af

    monitor-exit v0

    return-void

    :cond_8d
    if-ltz p1, :cond_a3

    int-to-long p0, p1

    const-wide/16 v4, 0x3e8

    :try_start_92
    div-long/2addr p0, v4

    invoke-direct {v1, v3, p0, p1}, Ldev/fotok/bridge/FoTokDirectVideo;->useVideo(Ljava/io/File;J)V
    :try_end_96
    .catch Ljava/io/IOException; {:try_start_92 .. :try_end_96} :catch_9b
    .catch Ljava/lang/RuntimeException; {:try_start_92 .. :try_end_96} :catch_99
    .catchall {:try_start_92 .. :try_end_96} :catchall_97

    goto :goto_a3

    :catchall_97
    move-exception p0

    goto :goto_a9

    :catch_99
    move-exception p0

    goto :goto_9c

    :catch_9b
    move-exception p0

    :goto_9c
    :try_start_9c
    const-string p1, "FoTokCamera"

    const-string v2, "Keeping stock segment"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a3
    .catchall {:try_start_9c .. :try_end_a3} :catchall_97

    :cond_a3
    :goto_a3
    :try_start_a3
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V
    :try_end_a6
    .catchall {:try_start_a3 .. :try_end_a6} :catchall_af

    nop

    monitor-exit v0

    return-void

    :goto_a9
    :try_start_a9
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V

    throw p0
    :try_end_ad
    .catchall {:try_start_a9 .. :try_end_ad} :catchall_af

    :cond_ad
    :goto_ad
    monitor-exit v0

    return-void

    :catchall_af
    move-exception p0

    :try_start_b0
    monitor-exit v0
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_af

    throw p0
.end method

.method static prepare(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)Ldev/fotok/bridge/FoTokDirectVideo;
    .registers 5

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->front:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2b

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v0, v2, :cond_c

    goto :goto_2b

    :cond_c
    nop

    :try_start_d
    new-instance v0, Ldev/fotok/bridge/FoTokDirectVideo;

    invoke-direct {v0, p0}, Ldev/fotok/bridge/FoTokDirectVideo;-><init>(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_12} :catch_1c
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_12} :catch_1a

    :try_start_12
    invoke-direct {v0}, Ldev/fotok/bridge/FoTokDirectVideo;->prepareRecorder()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_15} :catch_18
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_15} :catch_16

    return-object v0

    :catch_16
    move-exception p0

    goto :goto_1e

    :catch_18
    move-exception p0

    goto :goto_1e

    :catch_1a
    move-exception p0

    goto :goto_1d

    :catch_1c
    move-exception p0

    :goto_1d
    move-object v0, v1

    :goto_1e
    const-string v2, "FoTokCamera"

    const-string v3, "Cannot prepare direct recording"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokDirectVideo;->close()V

    :cond_2a
    return-object v1

    :cond_2b
    :goto_2b
    return-object v1
.end method

.method private prepareRecorder()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "fotok-record-"

    const-string v2, ".mp4"

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setInputSurface(Landroid/view/Surface;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->codec:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v2, v2, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->size:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->bitrate:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->orientation:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOrientationHint(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V

    return-void
.end method

.method static declared-synchronized repeat(Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    const-class v0, Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v1, :cond_22

    sget-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokDirectVideo;->session:Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-eq v1, p0, :cond_e

    goto :goto_22

    :cond_e
    sget-object p0, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object p0, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->callback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    sget-object p0, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokDirectVideo;->handler:Landroid/os/Handler;

    sget-object p0, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokDirectVideo;->submit()I

    move-result p0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_31

    monitor-exit v0

    return p0

    :cond_22
    :goto_22
    nop

    :try_start_23
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p0
    :try_end_2f
    .catchall {:try_start_23 .. :try_end_2f} :catchall_31

    monitor-exit v0

    return p0

    :catchall_31
    move-exception p0

    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw p0
.end method

.method public static declared-synchronized start(Ljava/lang/String;FI)V
    .registers 10

    const-class v0, Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v1, :cond_78

    iget-object v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    if-eqz v2, :cond_78

    iget-boolean v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    if-nez v2, :cond_78

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v2

    if-nez p1, :cond_78

    if-nez p2, :cond_78

    if-eqz p0, :cond_78

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_7a

    if-eqz p1, :cond_20

    goto :goto_78

    :cond_20
    :try_start_20
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p1, v1, Ldev/fotok/bridge/FoTokDirectVideo;->directory:Ljava/io/File;

    iget-object p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->directory:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_47

    array-length p1, p0

    const/4 p2, 0x0

    :goto_31
    if-ge p2, p1, :cond_47

    aget-object v2, p0, p2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_44

    iget-object v3, v1, Ldev/fotok/bridge/FoTokDirectVideo;->previous:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_44
    add-int/lit8 p2, p2, 0x1

    goto :goto_31

    :cond_47
    iget-object p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    if-nez p0, :cond_4e

    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->prepareRecorder()V

    :cond_4e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    iput-wide p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->started:J

    iget-object p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {p0}, Landroid/media/MediaRecorder;->start()V

    const/4 p0, 0x1

    iput-boolean p0, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->submit()I

    const-string p0, "FoTokCamera"

    const-string p1, "Direct segment started"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_20 .. :try_end_66} :catch_6b
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_66} :catch_69
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_66} :catch_67
    .catchall {:try_start_20 .. :try_end_66} :catchall_7a

    goto :goto_76

    :catch_67
    move-exception p0

    goto :goto_6c

    :catch_69
    move-exception p0

    goto :goto_6c

    :catch_6b
    move-exception p0

    :goto_6c
    :try_start_6c
    const-string p1, "FoTokCamera"

    const-string p2, "Direct start failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V
    :try_end_76
    .catchall {:try_start_6c .. :try_end_76} :catchall_7a

    :goto_76
    monitor-exit v0

    return-void

    :cond_78
    :goto_78
    monitor-exit v0

    return-void

    :catchall_7a
    move-exception p0

    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 6

    const-class v0, Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v1, :cond_4d

    iget-boolean v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    if-nez v2, :cond_c

    goto :goto_4d

    :cond_c
    const/4 v2, 0x0

    iput-boolean v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_4f

    :try_start_f
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->submit()I

    iget-object v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->stop()V

    iget-object v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->release()V

    const/4 v2, 0x0

    iput-object v2, v1, Ldev/fotok/bridge/FoTokDirectVideo;->recorder:Landroid/media/MediaRecorder;

    const-string v2, "FoTokCamera"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Direct segment completed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_f .. :try_end_3d} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_3d} :catch_3e
    .catchall {:try_start_f .. :try_end_3d} :catchall_4f

    goto :goto_4b

    :catch_3e
    move-exception v2

    goto :goto_41

    :catch_40
    move-exception v2

    :goto_41
    :try_start_41
    const-string v3, "FoTokCamera"

    const-string v4, "Direct stop failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V
    :try_end_4b
    .catchall {:try_start_41 .. :try_end_4b} :catchall_4f

    :goto_4b
    monitor-exit v0

    return-void

    :cond_4d
    :goto_4d
    monitor-exit v0

    return-void

    :catchall_4f
    move-exception v1

    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw v1
.end method

.method private submit()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    :cond_b
    :try_start_b
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDirectVideo;->session:Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->session:Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->callback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDirectVideo;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result v0
    :try_end_21
    .catchall {:try_start_b .. :try_end_21} :catchall_2d

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    if-eqz v1, :cond_2c

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V

    :cond_2c
    return v0

    :catchall_2d
    move-exception v0

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->recording:Z

    if-eqz v1, :cond_39

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureRequest$Builder;->removeTarget(Landroid/view/Surface;)V

    :cond_39
    throw v0
.end method

.method private useVideo(Ljava/io/File;J)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    :try_start_5
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v1
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_d6

    const-string v2, "FoTokCamera"

    if-eqz v1, :cond_1f

    :try_start_16
    const-string p1, "Segment contains embedded audio"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_d6

    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V

    return-void

    :cond_1f
    nop

    const/16 v1, 0x9

    :try_start_22
    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    iget-object v5, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    nop

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    nop

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Segment "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " frames, "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " ms, editor "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " ms"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v7, 0x1f4

    cmp-long v7, v5, v7

    if-ltz v7, :cond_d2

    const-wide/16 v7, 0x0

    cmp-long v7, p2, v7

    const-wide/16 v8, 0x96

    if-lez v7, :cond_8f

    sub-long p2, v5, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->abs(J)J

    move-result-wide p2

    cmp-long p2, p2, v8

    if-gtz p2, :cond_d2

    :cond_8f
    sub-long p2, v5, v3

    invoke-static {p2, p3}, Ljava/lang/Math;->abs(J)J

    move-result-wide p2

    cmp-long p2, p2, v8

    if-gtz p2, :cond_d2

    int-to-long p2, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr p2, v3

    long-to-double p2, p2

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    mul-long/2addr v5, v3

    long-to-double v3, v5

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v3, v5

    cmpg-double p2, p2, v3

    if-gez p2, :cond_ba

    goto :goto_d2

    :cond_ba
    iget-object p2, p0, Ldev/fotok/bridge/FoTokDirectVideo;->video:Ljava/io/File;

    invoke-virtual {p2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_c8

    const-string p1, "Editor segment ready"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cd

    :cond_c8
    const-string p1, "Direct segment rename failed"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cd
    .catchall {:try_start_22 .. :try_end_cd} :catchall_d6

    :goto_cd
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V

    nop

    return-void

    :cond_d2
    :goto_d2
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V

    return-void

    :catchall_d6
    move-exception p1

    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V

    throw p1
.end method


# virtual methods
.method attach(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 3

    const-class v0, Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-enter v0

    :try_start_3
    check-cast p1, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->session:Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    sput-object p0, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-exit v0

    return-void

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method close()V
    .registers 3

    const-class v0, Ldev/fotok/bridge/FoTokDirectVideo;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    if-ne v1, p0, :cond_a

    const/4 v1, 0x0

    sput-object v1, Ldev/fotok/bridge/FoTokDirectVideo;->active:Ldev/fotok/bridge/FoTokDirectVideo;

    :cond_a
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokDirectVideo;->clear()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    monitor-exit v0

    return-void

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method outputs(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/Surface;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokDirectVideo;->surface:Landroid/view/Surface;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
