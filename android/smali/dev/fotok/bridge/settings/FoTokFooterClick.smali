.class public final Ldev/fotok/bridge/FoTokFooterClick;
.super Ljava/lang/Object;
.source "FoTokFooterClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFooterClick;->context:Landroid/content/Context;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFooterClick;->context:Landroid/content/Context;

    if-nez v0, :open

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :open
    invoke-static {v0}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V

    :done
    return-void
.end method
