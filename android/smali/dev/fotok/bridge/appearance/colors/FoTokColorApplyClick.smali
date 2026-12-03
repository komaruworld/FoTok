.class public final Ldev/fotok/bridge/FoTokColorApplyClick;
.super Ljava/lang/Object;
.source "FoTokColorApplyClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final input:Landroid/widget/EditText;

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokColorApplyClick;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokColorApplyClick;->input:Landroid/widget/EditText;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokColorApplyClick;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    iget-object v1, p0, Ldev/fotok/bridge/FoTokColorApplyClick;->input:Landroid/widget/EditText;

    if-eqz v1, :done

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokAccent;->parseColor(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :bad_color

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokAccent;->saveColor(Landroid/content/Context;I)V

    const-string v2, "\u0426\u0432\u0435\u0442 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d"

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokColorUi;->colorPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    goto :done

    :bad_color
    const-string v1, "\u0412\u0432\u0435\u0434\u0438 \u0446\u0432\u0435\u0442 \u0432 \u0444\u043e\u0440\u043c\u0430\u0442\u0435 #RRGGBB"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method
