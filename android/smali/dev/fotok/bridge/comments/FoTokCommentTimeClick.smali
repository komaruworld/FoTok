.class public final Ldev/fotok/bridge/FoTokCommentTimeClick;
.super Ljava/lang/Object;
.source "FoTokCommentTimeClick.java"

.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeClick;->activity:Landroid/app/Activity;

    return-void
.end method

.method private showCustomDialog()V
    .registers 8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeClick;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTime;->customTemplate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x3

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x4

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x5

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;

    invoke-direct {v4, v0, v1}, Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :done
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 v0, 0x5

    if-ne p2, v0, :save_preset

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCommentTimeClick;->showCustomDialog()V

    return-void

    :save_preset
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeClick;->activity:Landroid/app/Activity;

    invoke-static {v0, p2}, Ldev/fotok/bridge/FoTokCommentTime;->saveMode(Landroid/content/Context;I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeClick;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeClick;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTime;->options(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTime;->selected(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-static {v0, v4}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3, v1, v2, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x6

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v3, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :done
    return-void
.end method
