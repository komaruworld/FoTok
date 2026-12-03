.class public final Ldev/fotok/bridge/FoTokActivityFinishClick;
.super Ljava/lang/Object;
.source "FoTokActivityFinishClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokActivityFinishClick;->activity:Landroid/app/Activity;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p0, p0, Ldev/fotok/bridge/FoTokActivityFinishClick;->activity:Landroid/app/Activity;

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :done
    return-void
.end method
