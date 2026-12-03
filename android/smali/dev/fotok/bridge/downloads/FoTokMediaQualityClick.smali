.class final Ldev/fotok/bridge/FoTokMediaQualityClick;
.super Ljava/lang/Object;
.source "FoTokMediaQualityClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final variant:Ldev/fotok/bridge/FoTokMediaVariant;

.method constructor <init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokMediaQualityClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokMediaQualityClick;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Ldev/fotok/bridge/FoTokMediaQualityClick;->context:Landroid/content/Context;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokMediaQualityClick;->variant:Ldev/fotok/bridge/FoTokMediaVariant;

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokMediaDownloader;->startVideo(Landroid/content/Context;Ldev/fotok/bridge/FoTokMediaVariant;)V

    return-void
.end method
