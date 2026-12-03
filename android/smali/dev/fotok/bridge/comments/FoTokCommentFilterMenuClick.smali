.class public final Ldev/fotok/bridge/FoTokCommentFilterMenuClick;
.super Ljava/lang/Object;
.source "FoTokCommentFilterMenuClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;->context:Landroid/content/Context;

    .line 13
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 17
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;->context:Landroid/content/Context;

    if-eqz v0, :cond_7

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentFilterMenuClick;->context:Landroid/content/Context;

    goto :goto_f

    :cond_7
    if-nez p1, :cond_b

    const/4 p1, 0x0

    goto :goto_f

    :cond_b
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 18
    :goto_f
    if-nez p1, :cond_12

    .line 19
    return-void

    .line 22
    :cond_12
    :try_start_12
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ldev/fotok/bridge/FoTokSettingsActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 23
    const-string v1, "fotok.screen"

    const-string v2, "comments"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 24
    instance-of v1, p1, Landroid/app/Activity;

    if-nez v1, :cond_29

    .line 25
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 27
    :cond_29
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2c
    .catchall {:try_start_12 .. :try_end_2c} :catchall_2d

    .line 30
    goto :goto_33

    .line 28
    :catchall_2d
    move-exception v0

    .line 29
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0444\u0438\u043b\u044c\u0442\u0440 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u0432"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 31
    :goto_33
    return-void
.end method
