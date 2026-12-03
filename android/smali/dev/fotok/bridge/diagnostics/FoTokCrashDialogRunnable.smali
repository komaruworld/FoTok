.class public final Ldev/fotok/bridge/FoTokCrashDialogRunnable;
.super Ljava/lang/Object;
.source "FoTokCrashDialogRunnable.java"

.implements Ljava/lang/Runnable;

.field private final activity:Landroid/app/Activity;

.field private final message:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->activity:Landroid/app/Activity;

    .line 13
    iput-object p2, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->path:Ljava/lang/String;

    .line 14
    iput-object p3, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->message:Ljava/lang/String;

    .line 15
    return-void
.end method

.method public run()V
    .registers 7

    .line 20
    :try_start_0
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 21
    return-void

    .line 23
    :cond_9
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "FoTok crash"

    .line 24
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->message:Ljava/lang/String;

    .line 25
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Open logs"

    new-instance v2, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->activity:Landroid/app/Activity;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->path:Ljava/lang/String;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->message:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5}, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Close"

    .line 27
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_38

    .line 30
    goto :goto_39

    .line 29
    :catchall_38
    move-exception v0

    .line 31
    :goto_39
    return-void
.end method
