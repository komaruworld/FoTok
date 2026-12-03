.class public final Ldev/fotok/bridge/FoTokRssCheckClick;
.super Ljava/lang/Object;
.source "FoTokRssCheckClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokRssCheckClick;->context:Landroid/content/Context;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssCheckClick;->context:Landroid/content/Context;

    if-nez v0, :ctx_ready

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :ctx_ready
    if-eqz v0, :done

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokRssScheduler;->checkNow(Landroid/content/Context;Z)V

    :done

    return-void
.end method
