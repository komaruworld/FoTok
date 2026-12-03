# Synthetic 48.0.4 patch fixture.

.class public final Lcom/ss/android/ugc/profile/platform/base/viewmodel/ProfilePlatformViewModel;
.super Lcom/ss/android/ugc/aweme/standard/vm/IProfilePlatformVM;

.method public final wa3(Ljava/lang/String;Lcom/ss/android/ugc/profile/platform/base/data/ProfileUser;LX/0OYJ;Lcom/ss/android/ugc/aweme/profile/model/User;Ljava/lang/String;)V
    .locals 12
    const-string v1, "profile_view_history"
    const/4 v7, 0x1
    const/4 v2, 0x1
    if-ne v7, v2, :cond_1cb

    sget-object v7, LX/1E2r;->LIZ:LX/02px;
    move-object v11, p0
    monitor-enter v11
    const/4 v0, 0x0
    invoke-virtual {v0, v1, v1, v1}, Lcom/ss/android/ugc/profile/business/ci/viewer/api/ProfileViewerApiService;->reportView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)LX/03BG;
    monitor-exit v11
    :cond_1cb
    move-object/from16 v1, p4
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/profile/model/User;->getFollowStatus()I
    return-void
.end method
