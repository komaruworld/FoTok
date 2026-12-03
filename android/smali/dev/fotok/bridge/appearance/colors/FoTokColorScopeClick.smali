.class public final Ldev/fotok/bridge/FoTokColorScopeClick;
.super Ljava/lang/Object;
.source "FoTokColorScopeClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final scope:Ljava/lang/String;

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokColorScopeClick;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokColorScopeClick;->scope:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokColorScopeClick;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    iget-object v1, p0, Ldev/fotok/bridge/FoTokColorScopeClick;->scope:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAccent;->saveScope(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "\u041e\u0431\u043b\u0430\u0441\u0442\u044c \u0446\u0432\u0435\u0442\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokColorUi;->colorPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    :done
    return-void
.end method
