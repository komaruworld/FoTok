.class final Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;
.super Landroid/text/style/ClickableSpan;
.source "FoTokDeletedMessages.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OpenSpan"
.end annotation

.field final color:I

.field final snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

.method constructor <init>(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;I)V
    .registers 3

    .line 2690
    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 2691
    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    .line 2692
    iput p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;->color:I

    .line 2693
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 2697
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;->snapshot:Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->openSnapshot(Landroid/content/Context;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V
    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$3400(Landroid/content/Context;Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)V

    .line 2698
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 2702
    iget v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$OpenSpan;->color:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 2703
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 2704
    return-void
.end method
