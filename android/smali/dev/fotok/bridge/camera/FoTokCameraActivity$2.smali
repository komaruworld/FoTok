.class Ldev/fotok/bridge/FoTokCameraActivity$2;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "FoTokCameraActivity.java"
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokCameraActivity;->configure(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


.field final synthetic this$0:Ldev/fotok/bridge/FoTokCameraActivity;

.field final synthetic val$attempt:I

.field final synthetic val$capture:Z

.field final synthetic val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

.field final synthetic val$request:Landroid/hardware/camera2/CaptureRequest$Builder;


.method constructor <init>(Ldev/fotok/bridge/FoTokCameraActivity;IZLdev/fotok/bridge/FoTokCameraActivity$Mode;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    iput p2, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$attempt:I

    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$capture:Z

    iput-object p4, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iput-object p5, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$request:Landroid/hardware/camera2/CaptureRequest$Builder;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 3

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    iget p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$attempt:I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCameraActivity;->access$400(Ldev/fotok/bridge/FoTokCameraActivity;)I

    move-result v0

    if-ne p1, v0, :cond_14

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    const-string v0, "\u041a\u0430\u043c\u0435\u0440\u0430 \u043e\u0442\u043a\u043b\u043e\u043d\u0438\u043b\u0430 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->access$300(Ldev/fotok/bridge/FoTokCameraActivity;Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .registers 4

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$attempt:I

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$400(Ldev/fotok/bridge/FoTokCameraActivity;)I

    move-result v1

    if-eq v0, v1, :cond_e

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    return-void

    :cond_e
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$502(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    :try_start_13
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$capture:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iget-boolean v0, v0, Ldev/fotok/bridge/FoTokCameraActivity$Mode;->highSpeed:Z

    if-eqz v0, :cond_2e

    check-cast p1, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$request:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0, v1, v1}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->setRepeatingBurst(Ljava/util/List;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    goto :goto_37

    :cond_2e
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$request:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    invoke-virtual {p1, v0, v1, v1}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    :goto_37
    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->val$capture:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_60

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$600(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/media/MediaRecorder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaRecorder;->start()V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokCameraActivity;->access$702(Ldev/fotok/bridge/FoTokCameraActivity;Z)Z

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$800(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/Button;

    move-result-object p1

    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$900(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v1, "\u0418\u0434\u0451\u0442 \u0437\u0430\u043f\u0438\u0441\u044c"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_60
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$800(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V
    :try_end_69
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_13 .. :try_end_69} :catch_6c
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_69} :catch_6a

    goto :goto_76

    :catch_6a
    move-exception p1

    goto :goto_6d

    :catch_6c
    move-exception p1

    :goto_6d
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$2;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$300(Ldev/fotok/bridge/FoTokCameraActivity;Ljava/lang/String;)V

    :goto_76
    return-void
.end method
