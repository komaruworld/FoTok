.class public final Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;
.super Ljava/lang/Object;
.source "FoTokViewInspectorWindowCallback.java"

.implements Landroid/view/Window$Callback;

.field private final activity:Landroid/app/Activity;
.field private final original:Landroid/view/Window$Callback;

.method public constructor <init>(Landroid/app/Activity;Landroid/view/Window$Callback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    return-void
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    if-eqz p1, :delegate

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :delegate

    :try_start
    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->activity:Landroid/app/Activity;

    if-eqz v0, :delegate_try

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :delegate_try

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :delegate_try

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-static {v0, v1, v2, v3}, Ldev/fotok/bridge/FoTokViewInspector;->copyFromTouch(Landroid/app/Activity;Landroid/view/View;FF)V
    :try_end
    .catchall {:try_start .. :try_end} :delegate

    :delegate_try
    nop

    :delegate
    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onActionModeFinished(Landroid/view/ActionMode;)V

    :done
    return-void
.end method

.method public onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onActionModeStarted(Landroid/view/ActionMode;)V

    :done
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0}, Landroid/view/Window$Callback;->onAttachedToWindow()V

    :done
    return-void
.end method

.method public onContentChanged()V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokJsonMenu;->schedule(Landroid/app/Activity;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0}, Landroid/view/Window$Callback;->onContentChanged()V

    :done
    return-void
.end method

.method public onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public onCreatePanelView(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_null

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :handled_null
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDetachedFromWindow()V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0}, Landroid/view/Window$Callback;->onDetachedFromWindow()V

    :done
    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    :done
    return-void
.end method

.method public onPointerCaptureChanged(Z)V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onPointerCaptureChanged(Z)V

    :done
    return-void
.end method

.method public onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;",
            "Landroid/view/Menu;",
            "I)V"
        }
    .end annotation

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1, p2, p3}, Landroid/view/Window$Callback;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    :done
    return-void
.end method

.method public onSearchRequested()Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0}, Landroid/view/Window$Callback;->onSearchRequested()Z

    move-result v0

    return v0

    :handled_false
    const/4 v0, 0x0

    return v0
.end method

.method public onSearchRequested(Landroid/view/SearchEvent;)Z
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_false

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onSearchRequested(Landroid/view/SearchEvent;)Z

    move-result p1

    return p1

    :handled_false
    const/4 p1, 0x0

    return p1
.end method

.method public onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V

    :done
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :done

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowFocusChanged(Z)V

    :done
    return-void
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_null

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1

    :handled_null
    const/4 p1, 0x0

    return-object p1
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .locals 1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;->original:Landroid/view/Window$Callback;

    if-eqz v0, :handled_null

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1

    :handled_null
    const/4 p1, 0x0

    return-object p1
.end method
