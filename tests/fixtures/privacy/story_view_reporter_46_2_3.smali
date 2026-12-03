# Synthetic legacy story-report fixture.
.class public final LX/07e2;
.super Ljava/lang/Object;
.implements LX/07e1;

.method public final LIZJ(Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    sget-object v0, Lcom/ss/android/ugc/aweme/story/api/StoryApi;->LIZIZ:Lcom/ss/android/ugc/aweme/story/api/StoryApi;
    const/4 v1, 0x0
    invoke-virtual {v0, p2, p3, v1}, Lcom/ss/android/ugc/aweme/story/api/StoryApi;->reportStoryViewed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)LX/055R;
    invoke-static {}, LX/07e4;->LIZ()Z
    move-result v0
    if-eqz v0, :done
    new-instance v0, LX/0PUh;
    invoke-direct {v0, p2}, LX/0PUh;-><init>(Ljava/lang/String;)V
    :done
    return-void
.end method

.method public final LIZLLL(Lcom/ss/android/ugc/aweme/feed/model/Aweme;Ljava/lang/String;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
