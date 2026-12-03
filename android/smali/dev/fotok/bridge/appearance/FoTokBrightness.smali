.class public final Ldev/fotok/bridge/FoTokBrightness;
.super Ljava/lang/Object;

# Android treats -1 as "follow the system", including automatic brightness.
.method public static setWindowBrightness(FLandroid/view/WindowManager$LayoutParams;)V
    .locals 3

    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->context()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :system

    const-string v1, "fotok"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const/4 v2, 0x1
    const-string v1, "fotok.enabled"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :apply
    const-string v1, "fotok.display.system_brightness"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :apply

    :system
    const/high16 p0, -0x40800000    # -1.0f
    :apply
    iput p0, p1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F
    return-void
.end method
