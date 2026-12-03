.class final Ldev/fotok/bridge/FoTokAvatarAttachRunnable;
.super Ljava/lang/Object;
.source "FoTokAvatarAttachRunnable.java"

.implements Ljava/lang/Runnable;

.field private final activity:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokAvatarAttachRunnable;->activity:Landroid/app/Activity;

    return-void
.end method

.method public run()V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokAvatarAttachRunnable;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAvatarDownload;->attachNow(Landroid/app/Activity;)V

    return-void
.end method
