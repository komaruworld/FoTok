.class public final Ldev/fotok/bridge/FoTokProfileNavigation;
.super Ljava/lang/Object;
.source "FoTokProfileNavigation.java"

.method public static restoreEditor(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Z)V
    .registers 8

    if-eqz p0, :done
    if-eqz p1, :done

    :try_start
    const/4 v0, 0x0
    invoke-static {v0}, Ldev/fotok/bridge/FoTokAbOverrides;->profileLeftAlignValue(I)I
    move-result v0
    if-eqz v0, :done

    const-string v1, "nav_bar_start_edit"
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokProfileNavigation;->findComponent(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Ljava/lang/String;)Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;
    move-result-object v0
    if-nez v0, :done

    const-string v1, "nav_bar_start_find_friends"
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokProfileNavigation;->findComponent(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Ljava/lang/String;)Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;
    move-result-object v2
    if-eqz v2, :done

    # Match TikTok's own default editor component, including its router action.
    new-instance v3, Lcom/google/gson/n;
    invoke-direct {v3}, Lcom/google/gson/n;-><init>()V
    new-instance v4, Lcom/google/gson/n;
    invoke-direct {v4}, Lcom/google/gson/n;-><init>()V
    const-string v0, "icon_key"
    const-string v1, "IconPencil"
    invoke-virtual {v4, v0, v1}, Lcom/google/gson/n;->LJJII(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "icon"
    invoke-virtual {v3, v0, v4}, Lcom/google/gson/n;->LJJ(Ljava/lang/String;Lcom/google/gson/k;)V

    new-instance v4, Lcom/ss/android/ugc/profile/platform/base/data/Action;
    invoke-direct {v4}, Lcom/ss/android/ugc/profile/platform/base/data/Action;-><init>()V
    const-string v0, "router"
    invoke-virtual {v4, v0}, Lcom/ss/android/ugc/profile/platform/base/data/Action;->setType(Ljava/lang/String;)V
    new-instance v5, Lcom/ss/android/ugc/profile/platform/base/data/Action$RouterInfo;
    invoke-direct {v5}, Lcom/ss/android/ugc/profile/platform/base/data/Action$RouterInfo;-><init>()V
    const-string v0, "aweme://profile_edit"
    invoke-virtual {v5, v0}, Lcom/ss/android/ugc/profile/platform/base/data/Action$RouterInfo;->setUrl(Ljava/lang/String;)V
    invoke-virtual {v4, v5}, Lcom/ss/android/ugc/profile/platform/base/data/Action;->setRouter(Lcom/ss/android/ugc/profile/platform/base/data/Action$RouterInfo;)V
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object v4

    const-string v0, "nav"
    const-string v1, "edit_profile"
    invoke-static {v0, v1}, LX/0ORW;->LIZ(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    move-result-object v5

    iput-object v3, v2, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->bizData:Lcom/google/gson/n;
    iput-object v4, v2, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->actions:Ljava/util/List;
    iput-object v5, v2, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->eventParams:Ljava/util/List;
    const-string v0, "nav_bar_base_item"
    iput-object v0, v2, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->componentId:Ljava/lang/String;
    const-string v0, "nav_bar_start_edit"
    iput-object v0, v2, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->componentName:Ljava/lang/String;

    const-string v0, "FoTokProfile"
    const-string v1, "Restored native profile editor action"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :failed

    :done
    return-void

    :failed
    move-exception v0
    const-string v1, "FoTokProfile"
    const-string v2, "Could not restore profile editor action"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method private static findComponent(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Ljava/lang/String;)Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;
    .registers 5

    if-eqz p0, :missing
    iget-object v0, p0, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->componentName:Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :children
    return-object p0

    :children
    iget-object v0, p0, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;->components:Ljava/util/List;
    if-eqz v0, :missing
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :missing
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;
    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokProfileNavigation;->findComponent(Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;Ljava/lang/String;)Lcom/ss/android/ugc/profile/platform/base/data/ProfileComponents;
    move-result-object v0
    if-eqz v0, :next
    return-object v0

    :missing
    const/4 v0, 0x0
    return-object v0
.end method
