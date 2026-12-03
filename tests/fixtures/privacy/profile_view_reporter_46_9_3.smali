# Synthetic 46.9.3 patch fixture.

.class public final Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;
.super Lcom/ss/android/ugc/aweme/standard/vm/IProfilePlatformVM;

.method public final Q83(Ljava/lang/String;Lcom/ss/android/ugc/profile/platform/base/data/ProfileUser;LX/0OOc;Lcom/ss/android/ugc/aweme/profile/model/User;Ljava/lang/String;)V
    .locals 12
    const-string v7, "profile_view_history"
    move-object v1, v7
    const/4 v7, 0x1
    const/4 v2, 0x1
    if-ne v7, v2, :cond_1c9

    sget-object v7, LX/11By;->LIZ:LX/02nn;
    move-object v11, p0
    monitor-enter v11
    const/4 v0, 0x0
    invoke-virtual {v0, v1, v1, v1}, Lcom/ss/android/ugc/profile/business/ci/viewer/api/ProfileViewerApiService;->reportView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)LX/02tT;
    monitor-exit v11
    :cond_1c9
    move-object/from16 v1, p4
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/profile/model/User;->getFollowStatus()I
    return-void
.end method
