.class public final Ldev/fotok/bridge/FoTokAppIconClick;
.super Ljava/lang/Object;
.source "FoTokAppIconClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final choice:I

.method public constructor <init>(Landroid/app/Activity;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokAppIconClick;->activity:Landroid/app/Activity;

    iput p2, p0, Ldev/fotok/bridge/FoTokAppIconClick;->choice:I

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Ldev/fotok/bridge/FoTokAppIconClick;->activity:Landroid/app/Activity;

    if-nez p1, :apply

    return-void

    :apply
    iget v0, p0, Ldev/fotok/bridge/FoTokAppIconClick;->choice:I

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokAppIcon;->apply(Landroid/content/Context;I)Z

    move-result p1

    if-nez p1, :refresh

    iget-object p0, p0, Ldev/fotok/bridge/FoTokAppIconClick;->activity:Landroid/app/Activity;

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043c\u0435\u043d\u0438\u0442\u044c \u0438\u043a\u043e\u043d\u043a\u0443"

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :refresh
    iget-object p1, p0, Ldev/fotok/bridge/FoTokAppIconClick;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method
