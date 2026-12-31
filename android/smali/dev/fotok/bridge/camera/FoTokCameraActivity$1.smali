.class Ldev/fotok/bridge/FoTokCameraActivity$1;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "FoTokCameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokCameraActivity;->openPreview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/fotok/bridge/FoTokCameraActivity;

.field final synthetic val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

.field final synthetic val$opening:I


# direct methods
.method constructor <init>(Ldev/fotok/bridge/FoTokCameraActivity;ILdev/fotok/bridge/FoTokCameraActivity$Mode;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    iput p2, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->val$opening:I

    iput-object p3, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ldev/fotok/bridge/FoTokCameraActivity$1;->onError(Landroid/hardware/camera2/CameraDevice;I)V

    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .registers 5

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iget p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->val$opening:I

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    # getter for: Ldev/fotok/bridge/FoTokCameraActivity;->generation:I
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCameraActivity;->access$000(Ldev/fotok/bridge/FoTokCameraActivity;)I

    move-result v0

    if-ne p1, v0, :cond_2b

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u0430\u043c\u0435\u0440\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Ldev/fotok/bridge/FoTokCameraActivity;->fail(Ljava/lang/String;)V
    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokCameraActivity;->access$300(Ldev/fotok/bridge/FoTokCameraActivity;Ljava/lang/String;)V

    :cond_2b
    return-void
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .registers 4

    iget v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->val$opening:I

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    # getter for: Ldev/fotok/bridge/FoTokCameraActivity;->generation:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$000(Ldev/fotok/bridge/FoTokCameraActivity;)I

    move-result v1

    if-eq v0, v1, :cond_e

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void

    :cond_e
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    # setter for: Ldev/fotok/bridge/FoTokCameraActivity;->device:Landroid/hardware/camera2/CameraDevice;
    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$102(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$1;->val$mode:Ldev/fotok/bridge/FoTokCameraActivity$Mode;

    const/4 v1, 0x0

    # invokes: Ldev/fotok/bridge/FoTokCameraActivity;->configure(Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V
    invoke-static {p1, v0, v1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$200(Ldev/fotok/bridge/FoTokCameraActivity;Ldev/fotok/bridge/FoTokCameraActivity$Mode;Z)V

    return-void
.end method
