.class public final Ldev/fotok/bridge/FoTokViewInspectorTouch;
.super Ljava/lang/Object;
.source "FoTokViewInspectorTouch.java"

.implements Landroid/view/View$OnTouchListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokViewInspectorTouch;->activity:Landroid/app/Activity;

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorTouch;->activity:Landroid/app/Activity;
    if-eqz v0, :ignore

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-eqz v1, :copy

    :ignore
    const/4 v0, 0x0
    return v0

    :copy
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F
    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F
    move-result v2

    invoke-static {v0, p1, v1, v2}, Ldev/fotok/bridge/FoTokViewInspector;->copyFromTouch(Landroid/app/Activity;Landroid/view/View;FF)V

    const/4 v0, 0x0
    return v0
.end method
