.class public final Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;
.super Ljava/lang/Object;
.source "FoTokCommentTimeCustomSaveClick.java"

.implements Landroid/content/DialogInterface$OnClickListener;

.field private final activity:Landroid/app/Activity;

.field private final input:Landroid/widget/EditText;

.method public constructor <init>(Landroid/app/Activity;Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;->input:Landroid/widget/EditText;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;->activity:Landroid/app/Activity;

    if-eqz v0, :done

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCommentTimeCustomSaveClick;->input:Landroid/widget/EditText;

    if-eqz v1, :done

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->saveTemplate(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->saveMode(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    :done
    return-void
.end method
