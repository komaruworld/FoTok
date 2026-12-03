.class public final Ldev/fotok/bridge/FoTokIconPackClick;
.super Ljava/lang/Object;
.source "FoTokIconPackClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final pack:Ljava/lang/String;

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokIconPackClick;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokIconPackClick;->pack:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconPackClick;->activity:Landroid/app/Activity;

    if-nez p1, :cond_5

    return-void

    :cond_5
    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconPackClick;->activity:Landroid/app/Activity;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconPackClick;->pack:Ljava/lang/String;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyPack(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokIconPackClick;->activity:Landroid/app/Activity;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokIconPackClick;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconPackUi;->iconPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method
