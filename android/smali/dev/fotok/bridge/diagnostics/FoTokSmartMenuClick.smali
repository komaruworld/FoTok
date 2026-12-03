.class public final Ldev/fotok/bridge/FoTokSmartMenuClick;
.super Ljava/lang/Object;
.source "FoTokSmartMenuClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Ldev/fotok/bridge/FoTokSmartMenuClick;->context:Landroid/content/Context;

    .line 14
    return-void
.end method

.method private resolveContext(Landroid/view/View;)Landroid/content/Context;
    .registers 3

    .line 35
    iget-object v0, p0, Ldev/fotok/bridge/FoTokSmartMenuClick;->context:Landroid/content/Context;

    if-eqz v0, :cond_7

    .line 36
    iget-object p1, p0, Ldev/fotok/bridge/FoTokSmartMenuClick;->context:Landroid/content/Context;

    return-object p1

    .line 38
    :cond_7
    if-eqz p1, :cond_e

    .line 39
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    return-object p1

    .line 41
    :cond_e
    const/4 p1, 0x0

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 18
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokSmartMenuClick;->resolveContext(Landroid/view/View;)Landroid/content/Context;

    move-result-object p1

    .line 19
    if-nez p1, :cond_7

    .line 20
    return-void

    .line 23
    :cond_7
    :try_start_7
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ldev/fotok/bridge/FoTokSettingsActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 24
    const-string v1, "fotok.screen"

    const-string v2, "smart"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 25
    instance-of v1, p1, Landroid/app/Activity;

    if-nez v1, :cond_1e

    .line 26
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 28
    :cond_1e
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_22

    .line 31
    goto :goto_2d

    .line 29
    :catchall_22
    move-exception v0

    .line 30
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0431\u0435\u0442\u0430 \u0444\u0443\u043d\u043a\u0446\u0438\u0438"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 32
    :goto_2d
    return-void
.end method
