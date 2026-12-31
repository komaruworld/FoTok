.class public final Ldev/fotok/bridge/FoTokNativeCamera;
.super Ljava/lang/Object;
.source "FoTokNativeCamera.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FoTokCamera"

.field private static volatile planned:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

.field private static final rates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraDevice;",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Map;
    .registers 1

    sget-object v0, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    return-object v0
.end method

.method private static build(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest;
    .registers 5

    sget-object v0, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->getDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_2e

    if-eqz v1, :cond_29

    instance-of p0, p0, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-nez p0, :cond_24

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 v0, 0x3c

    if-gt p0, v0, :cond_29

    :cond_24
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_29
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    return-object p0

    :catchall_2e
    move-exception p0

    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw p0
.end method

.method public static capture(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokNativeCamera;->build(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p1

    instance-of v0, p0, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-nez v0, :cond_d

    invoke-virtual {p0, p1, p2, p3}, Landroid/hardware/camera2/CameraCaptureSession;->capture(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p0

    return p0

    :cond_d
    check-cast p0, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->captureBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p0

    return p0
.end method

.method static current()Ldev/fotok/bridge/FoTokCameraActivity$Mode;
    .registers 1

    sget-object v0, Ldev/fotok/bridge/FoTokNativeCamera;->planned:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    return-object v0
.end method

.method public static deferred(Z)Z
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokNativeCamera;->planned:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    if-eqz p0, :cond_c

    if-eqz v0, :cond_a

    iget-boolean p0, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-nez p0, :cond_c

    :cond_a
    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method static plan(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)V
    .registers 1

    sput-object p0, Ldev/fotok/bridge/FoTokNativeCamera;->planned:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    return-void
.end method

.method public static repeat(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokNativeCamera;->build(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    instance-of v1, p0, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-nez v1, :cond_d

    invoke-virtual {p0, v0, p2, p3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p0

    return p0

    :cond_d
    check-cast p0, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    invoke-static {p0, p1, p2, p3}, Ldev/fotok/bridge/FoTokDirectVideo;->repeat(Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    move-result p0

    return p0
.end method

.method public static tryHighSpeed(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CameraDevice;",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Ljava/util/List<",
            "Landroid/view/Surface;",
            ">;",
            "Landroid/hardware/camera2/CameraCaptureSession$StateCallback;",
            "Landroid/os/Handler;",
            ")Z"
        }
    .end annotation

    sget-object v3, Ldev/fotok/bridge/FoTokNativeCamera;->planned:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    const/4 v7, 0x0

    if-eqz p0, :cond_ae

    if-nez p1, :cond_9

    goto/16 :goto_ae

    :cond_9
    sget-object v1, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    monitor-enter v1

    :try_start_c
    sget-object v0, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_aa

    if-eqz v3, :cond_a9

    iget-object v0, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->id:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a9

    invoke-static {}, Ldev/fotok/bridge/FoTokAbOverrides;->camera2Enabled()Z

    move-result v0

    if-nez v0, :cond_28

    goto/16 :goto_a9

    :cond_28
    const-string v0, "FoTokCamera"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Native session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " outputs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_a8

    invoke-interface {p2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_62

    goto :goto_a8

    :cond_62
    iget-boolean v0, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-nez v0, :cond_7d

    sget-object v1, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    monitor-enter v1

    :try_start_69
    sget-object p2, Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;

    iget-object p3, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-interface {p2, p0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_71
    .catchall {:try_start_69 .. :try_end_71} :catchall_79

    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object p2, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-virtual {p1, p0, p2}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return v7

    :catchall_79
    move-exception v0

    move-object p0, v0

    :try_start_7b
    monitor-exit v1
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_79

    throw p0

    :cond_7d
    invoke-static {v3}, Ldev/fotok/bridge/FoTokDirectVideo;->prepare(Ldev/fotok/bridge/FoTokCameraActivity$Mode;)Ldev/fotok/bridge/FoTokDirectVideo;

    move-result-object v1

    nop

    if-nez v1, :cond_86

    move-object p1, p2

    goto :goto_8a

    :cond_86
    :try_start_86
    invoke-virtual {v1, p2}, Ldev/fotok/bridge/FoTokDirectVideo;->outputs(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :goto_8a
    new-instance v0, Ldev/fotok/bridge/FoTokNativeCamera$1;

    move-object v2, p0

    move-object v5, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Ldev/fotok/bridge/FoTokNativeCamera$1;-><init>(Ldev/fotok/bridge/FoTokDirectVideo;Landroid/hardware/camera2/CameraDevice;Ldev/fotok/bridge/FoTokCameraActivity$Mode;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Ljava/util/List;Landroid/os/Handler;)V

    invoke-virtual {v2, p1, v0, v6}, Landroid/hardware/camera2/CameraDevice;->createConstrainedHighSpeedCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_96
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_86 .. :try_end_96} :catch_99
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_96} :catch_97

    return v8

    :catch_97
    move-exception v0

    goto :goto_9a

    :catch_99
    move-exception v0

    :goto_9a
    move-object p0, v0

    if-eqz v1, :cond_a0

    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokDirectVideo;->close()V

    :cond_a0
    const-string p1, "FoTokCamera"

    const-string p2, "Using regular session"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v7

    :cond_a8
    :goto_a8
    return v7

    :cond_a9
    :goto_a9
    return v7

    :catchall_aa
    move-exception v0

    move-object p0, v0

    :try_start_ac
    monitor-exit v1
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_aa

    throw p0

    :cond_ae
    :goto_ae
    return v7
.end method
