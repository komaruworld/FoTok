# Synthetic 48.0.4 patch fixture.

.class public final Lcom/ss/android/ugc/aweme/story/api/StoryApi;
.super Ljava/lang/Object;

.implements Lcom/ss/android/ugc/aweme/story/api/IStoryApi;
.field public delegate:Lcom/ss/android/ugc/aweme/story/api/IStoryApi;

.method public reportStoryViewed(Ljava/lang/String;Ljava/lang/String;)LX/074S;
    .locals 1
    .param p1
        .annotation runtime Lfixture/Parameter;
        .end annotation
    .end param
    .annotation runtime Lfixture/Route;
        value = "/tiktok/story/view/report/v1"
    .end annotation

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/story/api/StoryApi;->delegate:Lcom/ss/android/ugc/aweme/story/api/IStoryApi;
    invoke-interface {v0, p1, p2}, Lcom/ss/android/ugc/aweme/story/api/IStoryApi;->reportStoryViewed(Ljava/lang/String;Ljava/lang/String;)LX/074S;
    move-result-object v0
    return-object v0
.end method
