.class final Ldev/fotok/bridge/FoTokAvatarDownloadClick;
.super Ljava/lang/Object;
.source "FoTokAvatarDownloadClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final user:Ljava/lang/Object;

.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokAvatarDownloadClick;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokAvatarDownloadClick;->user:Ljava/lang/Object;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Ldev/fotok/bridge/FoTokAvatarDownloadClick;->activity:Landroid/app/Activity;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokAvatarDownloadClick;->user:Ljava/lang/Object;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->downloadAvatar(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method
