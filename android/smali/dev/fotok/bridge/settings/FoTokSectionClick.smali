.class public final Ldev/fotok/bridge/FoTokSectionClick;
.super Ljava/lang/Object;
.source "FoTokSectionClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final screen:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSectionClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSectionClick;->screen:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSectionClick;->context:Landroid/content/Context;

    if-nez v0, :context_ready

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :context_ready
    if-eqz v0, :done

    :try_start
    const-class v2, Ldev/fotok/bridge/FoTokSettingsActivity;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSectionClick;->screen:Ljava/lang/String;
    const-string p1, "camera"
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :screen_activity
    const-class v2, Ldev/fotok/bridge/FoTokCameraActivity;
    :screen_activity
    new-instance v1, Landroid/content/Intent;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "fotok.screen"

    iget-object p0, p0, Ldev/fotok/bridge/FoTokSectionClick;->screen:Ljava/lang/String;

    invoke-virtual {v1, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    instance-of p0, v0, Landroid/app/Activity;

    if-nez p0, :start

    const/high16 p0, 0x10000000

    invoke-virtual {v1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :start
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :open_failed

    goto :done

    :open_failed
    move-exception p0

    const-string p0, "Не удалось открыть раздел"

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method
