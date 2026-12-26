.class Ldev/fotok/bridge/FoTokFolderPicker$1$1;
.super Ljava/lang/Object;
.source "FoTokFolderPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokFolderPicker$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/fotok/bridge/FoTokFolderPicker$1;


# direct methods
.method constructor <init>(Ldev/fotok/bridge/FoTokFolderPicker$1;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 99
    iput-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker$1$1;->this$1:Ldev/fotok/bridge/FoTokFolderPicker$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 102
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker$1$1;->this$1:Ldev/fotok/bridge/FoTokFolderPicker$1;

    iget-object v0, v0, Ldev/fotok/bridge/FoTokFolderPicker$1;->this$0:Ldev/fotok/bridge/FoTokFolderPicker;

    # invokes: Ldev/fotok/bridge/FoTokFolderPicker;->refresh()V
    invoke-static {v0}, Ldev/fotok/bridge/FoTokFolderPicker;->access$200(Ldev/fotok/bridge/FoTokFolderPicker;)V

    .line 103
    return-void
.end method
