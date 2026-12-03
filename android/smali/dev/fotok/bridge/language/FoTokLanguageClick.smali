.class public final Ldev/fotok/bridge/FoTokLanguageClick;
.super Ljava/lang/Object;
.source "FoTokLanguageClick.java"

.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokLanguage;->fromIndex(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ldev/fotok/bridge/FoTokLanguage;->save(Landroid/content/Context;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    const-string v1, "\u042f\u0437\u044b\u043a FoTok"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokLanguage;->options(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokLanguage;->selectedIndex(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLanguageClick;->activity:Landroid/app/Activity;

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
