.class public final Ldev/fotok/bridge/FoTokColorResetClick;
.super Ljava/lang/Object;
.source "FoTokColorResetClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokColorResetClick;->activity:Landroid/app/Activity;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokColorResetClick;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    invoke-static {v0}, Ldev/fotok/bridge/FoTokAccent;->clear(Landroid/content/Context;)V

    const-string v1, "\u0426\u0432\u0435\u0442 \u0441\u0431\u0440\u043e\u0448\u0435\u043d"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokColorUi;->colorPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    :done
    return-void
.end method
