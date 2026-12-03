.class public final Ldev/fotok/bridge/FoTokPrivacyOpenClick;
.super Ljava/lang/Object;
.source "FoTokPrivacyOpenClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokPrivacyOpenClick;->context:Landroid/content/Context;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyOpenClick;->context:Landroid/content/Context;

    if-nez v0, :have_context

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :have_context
    if-eqz v0, :done

    :try_start
    new-instance v1, Landroid/content/Intent;

    const-class v2, Ldev/fotok/bridge/FoTokSettingsActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "fotok.screen"

    const-string p1, "privacy"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    instance-of p1, v0, Landroid/app/Activity;

    if-nez p1, :start

    const/high16 p1, 0x10000000

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :start
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :open_error

    return-void

    :open_error
    move-exception p1

    const-string p1, "Не удалось открыть настройки приватности"

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method
