.class public final Ldev/fotok/bridge/FoTokFontResetClick;
.super Ljava/lang/Object;
.source "FoTokFontResetClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFontResetClick;->context:Landroid/content/Context;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFontResetClick;->context:Landroid/content/Context;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->clear(Landroid/content/Context;)V

    return-void
.end method
