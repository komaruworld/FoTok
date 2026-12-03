.class public final Ldev/fotok/bridge/FoTokStreakAuto;
.super Ljava/lang/Object;
.source "FoTokStreakAuto.java"

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAndSendById(Landroid/content/Context;Ljava/lang/String;)V
    .registers 14

    if-eqz p0, :cond_exit
    if-eqz p1, :cond_exit
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :cond_start

    :cond_exit
    return-void

    :cond_start
    :try_start
    const-string v0, "fotok"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0

    # Check toggle "fotok.autostreak"
    const-string v2, "fotok.autostreak"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-nez v2, :cond_toggle_on
    const-string v10, "FoTokStreak"
    const-string v11, "toggle disabled"
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void

    :cond_toggle_on
    const-string v10, "FoTokStreak"

    const-string v11, "auto-send enabled; checking streak service"

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ldev/fotok/bridge/FoTokTikTokApi;->getStreakService()Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;
    move-result-object v3
    if-nez v3, :cond_service_ok
    const-string v10, "FoTokStreak"
    const-string v11, "no streak service"
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void

    :cond_service_ok
    # Load streak data once and require an existing streak.
    invoke-static {v3, p1, v1}, Ldev/fotok/bridge/FoTokTikTokApi;->loadStreak(Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;Ljava/lang/String;Z)Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;
    move-result-object v4
    if-eqz v4, :cond_no_streak

    iget v5, v4, Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;->streak:I
    if-gtz v5, :cond_streak_ok

    :cond_no_streak
    const-string v10, "FoTokStreak"
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "no streak active for "
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void

    :cond_streak_ok
    # Send only during the grace window. ACTIVE means today's streak is safe.
    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokTikTokApi;->getStreakStatus(Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;)LX/0IXR;
    move-result-object v3

    sget-object v4, LX/0IXR;->SECONDARY_ACTIVE:LX/0IXR;
    if-eq v3, v4, :cond_renewal_window

    const-string v10, "FoTokStreak"
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "outside streak renewal window for "
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void

    :cond_renewal_window
    # Time checking: key = "fotok.autostreak.sent_time." + sessionId
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "fotok.autostreak.sent_time."
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3

    const-wide/16 v4, 0x0
    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6

    sub-long v8, v6, v4

    # threshold = 12 * 60 * 60 * 1000 = 43200000 = 0x2932E00L
    const-wide v10, 0x2932E00L
    cmp-long v8, v8, v10
    if-gez v8, :cond_send_now
    const-string v10, "FoTokStreak"
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "already sent within 12h: "
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void

    :cond_send_now
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokStreakStickerId;->resolve(Landroid/content/SharedPreferences;)J
    move-result-wide v2

    new-instance v5, Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;
    invoke-direct {v5, p1, v2, v3}, Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;-><init>(Ljava/lang/String;J)V
    new-instance v6, Ljava/lang/Thread;
    const-string v7, "FoTokStreakAuto"
    invoke-direct {v6, v5, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    const-string v10, "FoTokStreak"
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "send queued for "
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0
    const-string v10, "FoTokStreak"
    const-string v11, "exception occurred in checkAndSendById"
    invoke-static {v10, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
