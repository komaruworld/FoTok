.class public final Ldev/fotok/bridge/FoTokStickerFormatClick;
.super Ljava/lang/Object;
.source "FoTokStickerFormatClick.java"

.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final animated:Z

.method public constructor <init>(Landroid/app/Activity;Z)V
    .registers 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    .line 16
    iput-boolean p2, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    .line 17
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 37
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    .line 38
    invoke-static {p2, v1}, Ldev/fotok/bridge/FoTokStickerFormat;->fromIndex(IZ)Ljava/lang/String;

    move-result-object p2

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    .line 37
    invoke-static {v0, p2, v1}, Ldev/fotok/bridge/FoTokStickerFormat;->save(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 39
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 40
    iget-object p1, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    .line 41
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 21
    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    if-eqz p1, :cond_7

    const-string p1, "\u0410\u043d\u0438\u043c\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u044b\u0435 \u0441\u0442\u0438\u043a\u0435\u0440\u044b"

    goto :goto_9

    :cond_7
    const-string p1, "\u0421\u0442\u0430\u0442\u0438\u0447\u043d\u044b\u0435 \u0441\u0442\u0438\u043a\u0435\u0440\u044b"

    .line 23
    :goto_9
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-eqz v0, :cond_20

    .line 24
    new-array v0, v4, [Ljava/lang/String;

    const-string v4, ".gif"

    aput-object v4, v0, v3

    const-string v3, ".mp4"

    aput-object v3, v0, v2

    const-string v2, ".webm"

    aput-object v2, v0, v1

    goto :goto_2e

    .line 25
    :cond_20
    new-array v0, v4, [Ljava/lang/String;

    const-string v4, ".png"

    aput-object v4, v0, v3

    const-string v3, ".jpg"

    aput-object v3, v0, v2

    const-string v2, ".jpeg"

    aput-object v2, v0, v1

    .line 26
    :goto_2e
    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    iget-boolean v2, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    .line 27
    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokStickerFormat;->selected(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->animated:Z

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokStickerFormat;->indexOf(Ljava/lang/String;Z)I

    move-result v1

    .line 28
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 29
    iget-object v3, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    invoke-static {v3, p1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 30
    invoke-virtual {p1, v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 31
    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokStickerFormatClick;->activity:Landroid/app/Activity;

    invoke-static {v2, v0}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 32
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 33
    return-void
.end method
