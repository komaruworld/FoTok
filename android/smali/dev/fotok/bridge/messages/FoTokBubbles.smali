.class public final Ldev/fotok/bridge/FoTokBubbles;
.super Ljava/lang/Object;

.method public static isEnabled()Z
    .locals 3

    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :disabled

    const-string v1, "fotok"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const/4 v2, 0x1
    const-string v1, "fotok.enabled"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :disabled

    const-string v1, "fotok.messages.show_all_bubbles"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0

    :disabled
    const/4 v0, 0x0
    return v0
.end method

# Ключи кеша могут содержать префикс bubble_style_; меню нужны ID самих стилей.
.method public static resourceIds(Ljava/util/Map;)Ljava/util/List;
    .locals 4

    new-instance v0, Ljava/util/TreeSet;
    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;
    if-eqz v2, :next
    iget-object v2, v2, Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;->resourceId:Ljava/lang/String;
    if-eqz v2, :next
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :next
    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    goto :next

    :done
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    return-object v1
.end method

.method public static title()Ljava/lang/String;
    .locals 2

    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;
    move-result-object v0
    const-string v1, "Все баблы"
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
