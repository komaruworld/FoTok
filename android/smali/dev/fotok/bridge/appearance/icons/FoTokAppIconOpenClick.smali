.class public final Ldev/fotok/bridge/FoTokAppIconOpenClick;
.super Ljava/lang/Object;
.source "FoTokAppIconOpenClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokAppIconOpenClick;->context:Landroid/content/Context;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokAppIconOpenClick;->context:Landroid/content/Context;

    if-eqz v0, :from_view

    move-object p1, v0

    goto :open

    :from_view
    if-nez p1, :read_context

    const/4 p1, 0x0

    goto :open

    :read_context
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    :open
    if-nez p1, :try_open

    return-void

    :try_open
    :try_start_12
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ldev/fotok/bridge/FoTokSettingsActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "fotok.screen"

    const-string v2, "app_icon"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    instance-of v1, p1, Landroid/app/Activity;

    if-nez v1, :launch

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :launch
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_31

    return-void

    :catchall_31
    move-exception v0

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u044b\u0431\u043e\u0440 \u0438\u043a\u043e\u043d\u043a\u0438"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
