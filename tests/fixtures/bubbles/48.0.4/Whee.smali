# Synthetic visibility and selection gates.
.class public final LX/1kJa;
.super Ljava/lang/Object;

.field public static catalog:Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;
.field public static gate:Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle$MessageBubbleStyleData;

.method public static LIZ(Ljava/util/List;)Ljava/util/List;
    .locals 2
    sget-object v0, LX/1kJa;->catalog:Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;
    const-string v1, "fixture"
    invoke-virtual {v0, v1}, Lcom/ss/android/ugc/aweme/resources/ChatCustomizeResourceHelper;->getLoadedBubbleStyle(Ljava/lang/String;)Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;
    sget-object v0, LX/1kJa;->gate:Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle$MessageBubbleStyleData;
    iget-boolean v0, v0, Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle$MessageBubbleStyleData;->isLockedWheeBubble:Z
    if-eqz v0, :visible
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p0
    :visible
    return-object p0
.end method

.method public static LIZIZ(Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle;)Z
    .locals 1
    sget-object v0, LX/1kJa;->gate:Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle$MessageBubbleStyleData;
    iget-boolean v0, v0, Lcom/ss/android/ugc/aweme/models/MessageBubbleStyle$MessageBubbleStyleData;->isLockedWheeBubble:Z
    return v0
.end method
