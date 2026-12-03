.class public final Ldev/fotok/bridge/FoTokToggleClick;
.super Ljava/lang/Object;
.source "FoTokToggleClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final defaultValue:Z

.field private final key:Ljava/lang/String;

.field private final switchView:Landroid/widget/Switch;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ZLandroid/widget/Switch;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokToggleClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokToggleClick;->key:Ljava/lang/String;

    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokToggleClick;->defaultValue:Z

    iput-object p4, p0, Ldev/fotok/bridge/FoTokToggleClick;->switchView:Landroid/widget/Switch;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    iget-object v0, p0, Ldev/fotok/bridge/FoTokToggleClick;->switchView:Landroid/widget/Switch;

    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ldev/fotok/bridge/FoTokToggleClick;->context:Landroid/content/Context;

    if-eqz v1, :done

    const-string v2, "fotok"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokToggleClick;->key:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokToggleClick;->key:Ljava/lang/String;

    const-string v3, "fotok.ads"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :commit_pref

    const-string v2, "fotok.hide_ads"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    :commit_pref

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokToggleClick;->context:Landroid/content/Context;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokCountOverride;->init(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Toggle "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ldev/fotok/bridge/FoTokToggleClick;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " commit="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FoTokToggle"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :maybe_clear_rss

    if-eqz v1, :set_switch

    iget-object v2, p0, Ldev/fotok/bridge/FoTokToggleClick;->key:Ljava/lang/String;

    const-string v3, "fotok.rss.enabled"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :set_switch

    iget-object v2, p0, Ldev/fotok/bridge/FoTokToggleClick;->context:Landroid/content/Context;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssScheduler;->start(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokRssScheduler;->checkNow(Landroid/content/Context;Z)V

    goto :set_switch

    :maybe_clear_rss
    iget-object v1, p0, Ldev/fotok/bridge/FoTokToggleClick;->key:Ljava/lang/String;

    const-string v2, "fotok.rss.enabled"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :set_switch

    iget-object v1, p0, Ldev/fotok/bridge/FoTokToggleClick;->context:Landroid/content/Context;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssPrefs;->clearSyntheticStorage(Landroid/content/Context;)V

    :set_switch
    iget-object v1, p0, Ldev/fotok/bridge/FoTokToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    :done
    return-void
.end method
