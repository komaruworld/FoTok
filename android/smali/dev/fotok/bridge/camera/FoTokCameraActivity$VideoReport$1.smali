.class Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;
.super Ljava/lang/Object;
.source "FoTokCameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->val$message:Ljava/lang/String;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->this$1:Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->this$1:Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

    # getter for: Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->request:I
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->access$1200(Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;)I

    move-result v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->this$1:Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    # getter for: Ldev/fotok/bridge/FoTokCameraActivity;->resultGeneration:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokCameraActivity;->access$1300(Ldev/fotok/bridge/FoTokCameraActivity;)I

    move-result v1

    if-ne v0, v1, :cond_27

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->this$1:Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

    iget-object v0, v0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokCameraActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->this$1:Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;

    iget-object v0, v0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    # getter for: Ldev/fotok/bridge/FoTokCameraActivity;->status:Landroid/widget/TextView;
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCameraActivity;->access$1000(Ldev/fotok/bridge/FoTokCameraActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;->val$message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_27
    return-void
.end method
