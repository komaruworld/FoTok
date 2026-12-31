.class Ldev/fotok/bridge/FoTokNativeCamera$1;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "FoTokNativeCamera.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokNativeCamera;->tryHighSpeed(Landroid/hardware/camera2/CameraDevice;Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

.field final synthetic val$device:Landroid/hardware/camera2/CameraDevice;

.field final synthetic val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

.field final synthetic val$outputs:Ljava/util/List;


# direct methods
.method constructor <init>(Ldev/fotok/bridge/FoTokDirectVideo;Landroid/hardware/camera2/CameraDevice;Ldev/fotok/bridge/FoTokCameraActivity$Mode;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Ljava/util/List;Landroid/os/Handler;)V
    .registers 7

    iput-object p1, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$device:Landroid/hardware/camera2/CameraDevice;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iput-object p4, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    iput-object p5, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$outputs:Ljava/util/List;

    iput-object p6, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onActive(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onActive(Landroid/hardware/camera2/CameraCaptureSession;)V

    return-void
.end method

.method public onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokDirectVideo;->close()V

    :cond_9
    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V

    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokDirectVideo;->close()V

    :cond_9
    :try_start_9
    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$device:Landroid/hardware/camera2/CameraDevice;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$outputs:Ljava/util/List;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/os/Handler;)V
    :try_end_14
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_9 .. :try_end_14} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_14} :catch_15

    goto :goto_1d

    :catch_15
    move-exception v0

    goto :goto_18

    :catch_17
    move-exception v0

    :goto_18
    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V

    :goto_1d
    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$direct:Ldev/fotok/bridge/FoTokDirectVideo;

    invoke-virtual {v0, p1}, Ldev/fotok/bridge/FoTokDirectVideo;->attach(Landroid/hardware/camera2/CameraCaptureSession;)V

    :cond_9
    # getter for: Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;
    invoke-static {}, Ldev/fotok/bridge/FoTokNativeCamera;->access$000()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    :try_start_e
    # getter for: Ldev/fotok/bridge/FoTokNativeCamera;->rates:Ljava/util/Map;
    invoke-static {}, Ldev/fotok/bridge/FoTokNativeCamera;->access$000()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$device:Landroid/hardware/camera2/CameraDevice;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-object v3, v3, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->range:Landroid/util/Range;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_3c

    const-string v0, "FoTokCamera"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "High-speed session configured "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V

    return-void

    :catchall_3c
    move-exception p1

    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public onReady(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v0, p1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onReady(Landroid/hardware/camera2/CameraCaptureSession;)V

    return-void
.end method

.method public onSurfacePrepared(Landroid/hardware/camera2/CameraCaptureSession;Landroid/view/Surface;)V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokNativeCamera$1;->val$callback:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    invoke-virtual {v0, p1, p2}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onSurfacePrepared(Landroid/hardware/camera2/CameraCaptureSession;Landroid/view/Surface;)V

    return-void
.end method
