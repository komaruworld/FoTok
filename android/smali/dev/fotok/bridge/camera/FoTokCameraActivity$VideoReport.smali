.class final Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;
.super Ljava/lang/Object;
.source "FoTokCameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokCameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "VideoReport"
.end annotation


# instance fields
.field private final request:I

.field final synthetic this$0:Ldev/fotok/bridge/FoTokCameraActivity;

.field private final uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/net/Uri;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->uri:Landroid/net/Uri;

    iput p3, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->request:I

    return-void
.end method

.method static synthetic access$1200(Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;)I
    .registers 1

    iget p0, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->request:I

    return p0
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->uri:Landroid/net/Uri;

    # invokes: Ldev/fotok/bridge/FoTokCameraActivity;->measureVideo(Landroid/net/Uri;)Ljava/lang/String;
    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokCameraActivity;->access$1100(Ldev/fotok/bridge/FoTokCameraActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1b} :catch_1e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1b} :catch_1c

    goto :goto_28

    :catch_1c
    move-exception v0

    goto :goto_1f

    :catch_1e
    move-exception v0

    :goto_1f
    const-string v1, "FoTokCamera"

    const-string v2, "Cannot inspect video"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "\u0424\u0430\u0439\u043b \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d, \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0432\u0438\u0434\u0435\u043e \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c"

    :goto_28
    nop

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;->this$0:Ldev/fotok/bridge/FoTokCameraActivity;

    new-instance v2, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;

    invoke-direct {v2, p0, v0}, Ldev/fotok/bridge/FoTokCameraActivity$VideoReport$1;-><init>(Ldev/fotok/bridge/FoTokCameraActivity$VideoReport;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ldev/fotok/bridge/FoTokCameraActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
