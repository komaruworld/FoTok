.class public final Ldev/fotok/bridge/FoTokPrivacyToggleClick;
.super Ljava/lang/Object;
.source "FoTokPrivacyToggleClick.java"

.implements Landroid/view/View$OnClickListener;
.implements Lkotlin/jvm/functions/Function0;
.implements Lkotlin/jvm/functions/Function1;

.field private final context:Landroid/content/Context;

.field private final mode:I

.field private oldValue:Z

.field private pendingValue:Z

.field private pendingView:Landroid/view/View;

.field private readPending:Z

.field private final switchView:Landroid/widget/Switch;

.method public constructor <init>(Landroid/content/Context;ILandroid/widget/Switch;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->context:Landroid/content/Context;

    iput p2, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->mode:I

    iput-object p3, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    return-void
.end method

.method private clearReadOriginal()V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->context:Landroid/content/Context;

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.privacy.original_message_read_status"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.privacy.original_message_read_status_saved"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private rollbackActivity()V
    .registers 3

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->oldValue:Z

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacy;->setHideActivityStatus(Z)Z

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    return-void
.end method

.method private rollbackRead()V
    .registers 3

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->oldValue:Z

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacy;->setHideReadReceipts(Z)Z

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->clearReadOriginal()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->setReadPending(Z)V

    return-void
.end method

.method private setReadPending(Z)V
    .registers 4

    iput-boolean p1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->readPending:Z

    xor-int/lit8 v0, p1, 0x1

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setEnabled(Z)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->pendingView:Landroid/view/View;

    if-eqz v1, :done

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    :done
    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private toggleActivity(Z)V
    .registers 9

    :try_start
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->context:Landroid/content/Context;

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {}, LX/0CEf;->LIZ()Lcom/ss/android/ugc/aweme/im/activestatus/api/service/IMActiveStatusApi;

    move-result-object v1

    if-eqz v1, :failed

    invoke-interface {v1}, Lcom/ss/android/ugc/aweme/im/saas/api/activestatus/IMSaasActiveStatusApi;->LJI()LX/0CI8;

    move-result-object v1

    if-eqz v1, :failed

    invoke-interface {v1}, LX/0CI8;->LJI()LX/0O9f;

    move-result-object v2

    sget-object v3, LX/0O9f;->PUBLIC:LX/0O9f;

    if-eq v2, v3, :target_ready

    sget-object v3, LX/0O9f;->FRIENDS:LX/0O9f;

    if-eq v2, v3, :target_ready

    const-string v2, "fotok.privacy.original_activity_status"

    const-string v3, "FRIENDS"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "PUBLIC"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :use_friends

    sget-object v2, LX/0O9f;->PUBLIC:LX/0O9f;

    goto :target_ready

    :use_friends
    sget-object v2, LX/0O9f;->FRIENDS:LX/0O9f;

    :target_ready
    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPrivacy;->setHideActivityStatus(Z)Z

    move-result v0

    if-eqz v0, :failed

    new-instance v3, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->context:Landroid/content/Context;

    iget-object v6, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-direct {v3, v5, p1, v4, v6}, Ldev/fotok/bridge/FoTokPrivacyActivitySuccess;-><init>(Landroid/content/Context;ZLjava/lang/String;Landroid/widget/Switch;)V

    invoke-interface {v1, v2, v3}, LX/0CI8;->LJ(LX/0O9f;Lkotlin/jvm/functions/Function0;)V
    :try_end
    .catchall {:try_start .. :try_end} :activity_error

    return-void

    :failed
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->rollbackActivity()V

    const-string v0, "Настройка онлайн-статуса недоступна"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    return-void

    :activity_error
    move-exception v0

    const-string v1, "FoTokPrivacy"

    const-string v2, "Failed to update activity status"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->rollbackActivity()V

    const-string v0, "Не удалось изменить онлайн-статус"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    return-void
.end method

.method private toggleRead(Z)V
    .registers 11

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->setReadPending(Z)V

    :try_start
    invoke-static {p1}, Ldev/fotok/bridge/FoTokPrivacy;->setHideReadReceipts(Z)Z

    move-result v0

    if-eqz v0, :failed

    sget-object v0, Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LIZ:LX/0BZj;

    invoke-virtual {v0}, LX/0BZj;->LIZ()Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;

    move-result-object v0

    if-eqz v0, :failed

    move-object v1, v0

    const-string v2, "message_read_status"

    const/4 v3, 0x1

    invoke-static {}, LX/03Ov;->LIZ()LX/03PN;

    move-result-object v4

    invoke-static {}, LX/04ER;->LIZIZ()LX/03PN;

    move-result-object v5

    move-object v6, p0

    move-object v7, p0

    const/4 v8, 0x1

    invoke-interface/range {v1 .. v8}, Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LJIIIZ(Ljava/lang/String;ILX/03PN;LX/03PN;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Z)V
    :try_end
    .catchall {:try_start .. :try_end} :read_error

    return-void

    :failed
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->rollbackRead()V

    const-string v0, "Настройка статуса прочтения недоступна"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    return-void

    :read_error
    move-exception v0

    const-string v1, "FoTokPrivacy"

    const-string v2, "Failed to start read-status update"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->rollbackRead()V

    const-string v0, "Не удалось изменить статус прочтения"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    return-void
.end method

.method private toggleTyping(Z)V
    .registers 4

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPrivacy;->setHideTyping(Z)Z

    move-result v0

    if-nez v0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideTyping()Z

    move-result v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    const-string v0, "Не удалось сохранить настройку набора текста"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    :done
    return-void
.end method

.method private toggleStoryViews(Z)V
    .registers 4

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPrivacy;->setHideStoryViews(Z)Z

    move-result v0

    if-nez v0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideStoryViews()Z

    move-result v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    const-string v0, "Не удалось сохранить настройку просмотра историй"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    :done
    return-void
.end method

.method private toggleProfileViews(Z)V
    .registers 4

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPrivacy;->setHideProfileViews(Z)Z

    move-result v0

    if-nez v0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideProfileViews()Z

    move-result v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    const-string v0, "Не удалось сохранить настройку просмотра профилей"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    :done
    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :done

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->pendingValue:Z

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacy;->setHideReadReceipts(Z)Z

    move-result v1

    if-eqz v1, :store_failed

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->clearReadOriginal()V

    goto :finish_read

    :store_failed
    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->oldValue:Z

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPrivacy;->setHideReadReceipts(Z)Z

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    const-string v0, "Статус изменён, но настройку не удалось сохранить"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    :finish_read
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->setReadPending(Z)V

    :done
    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    instance-of v0, p1, Ljava/lang/Throwable;

    if-eqz v0, :skip_log

    check-cast p1, Ljava/lang/Throwable;

    const-string v0, "FoTokPrivacy"

    const-string v1, "Read-status update failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :skip_log
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->rollbackRead()V

    const-string v0, "Не удалось изменить статус прочтения"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->showError(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->readPending:Z

    if-nez v0, :done

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->oldValue:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->pendingValue:Z

    iget v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->mode:I

    if-nez v0, :check_read

    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->toggleActivity(Z)V

    return-void

    :check_read
    const/4 v2, 0x1

    if-ne v0, v2, :check_typing

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->pendingView:Landroid/view/View;

    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->toggleRead(Z)V

    return-void

    :check_typing
    const/4 p1, 0x2

    if-ne v0, p1, :check_story_views

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->toggleTyping(Z)V

    return-void

    :check_story_views
    const/4 p1, 0x3

    if-ne v0, p1, :check_profile_views

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->toggleStoryViews(Z)V

    return-void

    :check_profile_views
    const/4 p1, 0x4

    if-ne v0, p1, :restore

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->toggleProfileViews(Z)V

    return-void

    :restore
    iget-object p1, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->switchView:Landroid/widget/Switch;

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPrivacyToggleClick;->oldValue:Z

    invoke-virtual {p1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    :done
    return-void
.end method
