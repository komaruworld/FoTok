.class Ldev/fotok/bridge/FoTokFolderPicker$1;
.super Ljava/lang/Object;
.source "FoTokFolderPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokFolderPicker;->validate(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/fotok/bridge/FoTokFolderPicker;

.field final synthetic val$tree:Landroid/net/Uri;


# direct methods
.method constructor <init>(Ldev/fotok/bridge/FoTokFolderPicker;Landroid/net/Uri;)V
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

    .line 83
    iput-object p2, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->val$tree:Landroid/net/Uri;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->this$0:Ldev/fotok/bridge/FoTokFolderPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 86
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->this$0:Ldev/fotok/bridge/FoTokFolderPicker;

    # getter for: Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;
    invoke-static {v0}, Ldev/fotok/bridge/FoTokFolderPicker;->access$000(Ldev/fotok/bridge/FoTokFolderPicker;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 88
    :try_start_a
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->val$tree:Landroid/net/Uri;

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokDownloadFolder;->writableName(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 89
    if-eqz v1, :cond_38

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_38

    .line 93
    :cond_1d
    iget-object v2, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->this$0:Ldev/fotok/bridge/FoTokFolderPicker;

    # getter for: Ldev/fotok/bridge/FoTokFolderPicker;->key:Ljava/lang/String;
    invoke-static {v2}, Ldev/fotok/bridge/FoTokFolderPicker;->access$100(Ldev/fotok/bridge/FoTokFolderPicker;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->val$tree:Landroid/net/Uri;

    invoke-static {v0, v2, v3, v1}, Ldev/fotok/bridge/FoTokDownloadFolder;->replace(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_28} :catch_3c

    .line 97
    nop

    .line 98
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker$1;->this$0:Ldev/fotok/bridge/FoTokFolderPicker;

    # getter for: Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;
    invoke-static {v0}, Ldev/fotok/bridge/FoTokFolderPicker;->access$000(Ldev/fotok/bridge/FoTokFolderPicker;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Ldev/fotok/bridge/FoTokFolderPicker$1$1;

    invoke-direct {v1, p0}, Ldev/fotok/bridge/FoTokFolderPicker$1$1;-><init>(Ldev/fotok/bridge/FoTokFolderPicker$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 105
    return-void

    .line 90
    :cond_38
    :goto_38
    :try_start_38
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_3b} :catch_3c

    .line 91
    return-void

    .line 94
    :catch_3c
    move-exception v1

    .line 95
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V

    .line 96
    return-void
.end method
