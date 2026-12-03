.class public final Ldev/fotok/bridge/FoTokCrashOpenLogsClick;
.super Ljava/lang/Object;
.source "FoTokCrashOpenLogsClick.java"

.implements Landroid/content/DialogInterface$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final message:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->context:Landroid/content/Context;

    .line 17
    iput-object p2, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->path:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->message:Ljava/lang/String;

    .line 19
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 24
    :try_start_0
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->context:Landroid/content/Context;

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 25
    if-eqz p1, :cond_17

    .line 26
    const-string p2, "FoTok crash log"

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->path:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 29
    :cond_17
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.SEND"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 30
    const-string p2, "text/plain"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 31
    const-string p2, "android.intent.extra.SUBJECT"

    const-string v0, "FoTok crash"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 32
    const-string p2, "android.intent.extra.TEXT"

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->message:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 33
    const-string p2, "FoTok crash logs"

    invoke-static {p1, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 34
    iget-object p2, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->context:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3c
    .catchall {:try_start_0 .. :try_end_3c} :catchall_3d

    .line 37
    goto :goto_5d

    .line 35
    :catchall_3d
    move-exception p1

    .line 36
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->context:Landroid/content/Context;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FoTok log path copied:\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCrashOpenLogsClick;->path:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 38
    :goto_5d
    return-void
.end method
