# Synthetic catalog used by both the patch and Android runtime tests.
.class public final Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;
.super Ljava/lang/Object;

.field public bubbleStyles:Ljava/util/concurrent/ConcurrentHashMap;
.field public categories:Ljava/util/Map;
.field public settableBubbleStyleResourceIds:Ljava/util/Set;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getBubbleStyles()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;->bubbleStyles:Ljava/util/concurrent/ConcurrentHashMap;
    return-object v0
.end method

.method public getCategories()Ljava/util/List;
    .locals 1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getCategoryFromId(Ljava/lang/String;)LX/0p1X;
    .registers 3
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;->categories:Ljava/util/Map;
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, LX/0p1X;
    return-object v0
.end method

.method public getLoadedBubbleStyle(Ljava/lang/String;)Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;
    .locals 1
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;->bubbleStyles:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;
    return-object v0
.end method

.method public isBubbleStyleSettable(Ljava/lang/String;)Z
    .locals 1
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;->settableBubbleStyleResourceIds:Ljava/util/Set;
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method
