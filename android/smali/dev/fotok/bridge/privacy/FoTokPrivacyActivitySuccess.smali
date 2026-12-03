.class public final Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;
.super Ljava/lang/Object;
.source "FoTokPrivacyActivitySuccess.java"

.implements Lkotlin/jvm/functions/Function0;

.field private final context:Landroid/content/Context;

.field private final hidden:Z

.field private final originalStatus:Ljava/lang/String;

.field private final switchView:Landroid/widget/Switch;

.method public constructor <init>(Landroid/content/Context;ZLjava/lang/String;Landroid/widget/Switch;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->context:Landroid/content/Context;

    iput-boolean p2, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->hidden:Z

    iput-object p3, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->originalStatus:Ljava/lang/String;

    iput-object p4, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->switchView:Landroid/widget/Switch;

    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .registers 6

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->hidden:Z

    if-eqz v0, :store_local

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->context:Landroid/content/Context;

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    move-object v3, v0

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.privacy.original_activity_status"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->originalStatus:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :store_local

    const-string v0, "Не удалось сохранить исходный онлайн-статус"

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :store_local

    :store_local
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->hidden:Z

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacy;->setHideActivityStatus(Z)Z

    move-result v1

    if-eqz v1, :store_error

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    if-nez v0, :done

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->context:Landroid/content/Context;

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.privacy.original_activity_status"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :done

    :store_error
    const-string v0, "Онлайн-статус изменён, но настройку не удалось сохранить"

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method
