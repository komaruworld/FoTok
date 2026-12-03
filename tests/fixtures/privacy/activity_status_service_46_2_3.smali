# Synthetic 46.2.3 patch fixture.

.class public final Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;
.super Ljava/lang/Object;

.implements Lcom/ss/android/ugc/aweme/im/activity/status/sdk/api/ActivityStatusService;
.field public client:LX/0CLg;

.method public final LJIIIZ(Ljava/lang/String;LX/0COX;)V
    .locals 5
    const-string v0, "activate service("
    iget-object v4, p0, Lcom/ss/android/ugc/aweme/im/activity/status/sdk/core/ActivityStatusContainer;->client:LX/0CLg;
    invoke-virtual {v4, p2}, LX/0CLg;->LJFF(LX/0COX;)V
    new-instance v1, LX/0COl;
    return-void
.end method
