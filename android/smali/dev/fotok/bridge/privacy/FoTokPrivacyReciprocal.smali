.class public final Ldev/fotok/bridge/FoTokPrivacyReciprocal;
.super Ljava/lang/Object;
.source "FoTokPrivacyReciprocal.java"

.implements Ljava/lang/Runnable;
.implements Lkotlin/jvm/functions/Function0;
.implements Lkotlin/jvm/functions/Function1;

.field private attempts:I

.field private final context:Landroid/content/Context;

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_given_context

    move-object p1, v0

    :use_given_context
    iput-object p1, p0, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->context:Landroid/content/Context;

    return-void
.end method

.method private reconcileActivity()Z
    .registers 6

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideActivityStatus()Z

    move-result v0

    if-eqz v0, :done

    invoke-static {}, LX/0CEf;->LIZ()Lcom/ss/android/ugc/aweme/im/activestatus/api/service/IMActiveStatusApi;

    move-result-object v1

    if-eqz v1, :retry

    invoke-interface {v1}, Lcom/ss/android/ugc/aweme/im/saas/api/activestatus/IMSaasActiveStatusApi;->LJI()LX/0CI8;

    move-result-object v1

    if-eqz v1, :retry

    invoke-interface {v1}, LX/0CI8;->LJI()LX/0O9f;

    move-result-object v2

    sget-object v3, LX/0O9f;->PUBLIC:LX/0O9f;

    if-eq v2, v3, :done

    sget-object v3, LX/0O9f;->FRIENDS:LX/0O9f;

    if-eq v2, v3, :done

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->context:Landroid/content/Context;

    const-string v2, "fotok"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "fotok.privacy.original_activity_status"

    const-string v3, "FRIENDS"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "PUBLIC"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :use_friends

    sget-object v2, LX/0O9f;->PUBLIC:LX/0O9f;

    goto :send

    :use_friends
    sget-object v2, LX/0O9f;->FRIENDS:LX/0O9f;

    :send
    invoke-interface {v1, v2, p0}, LX/0CI8;->LJ(LX/0O9f;Lkotlin/jvm/functions/Function0;)V

    :done
    const/4 v0, 0x0

    return v0

    :retry
    const/4 v0, 0x1

    return v0
.end method

.method private reconcileReadReceipts()Z
    .registers 10

    invoke-static {}, Ldev/fotok/bridge/FoTokPrivacy;->hideReadReceipts()Z

    move-result v0

    if-eqz v0, :done

    sget-object v0, Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LIZ:LX/0BZj;

    invoke-virtual {v0}, LX/0BZj;->LIZ()Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;

    move-result-object v0

    if-eqz v0, :retry

    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LJIJJLI()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :send

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :done

    :send
    move-object v1, v0

    const-string v2, "message_read_status"

    const/4 v3, 0x1

    invoke-static {}, LX/03Ov;->LIZ()LX/03PN;

    move-result-object v4

    invoke-static {}, LX/04ER;->LIZIZ()LX/03PN;

    move-result-object v5

    move-object v6, p0

    move-object v7, p0

    const/4 v8, 0x1

    invoke-interface/range {v1 .. v8}, Lcom/ss/android/ugc/aweme/im/saas/host/api/feature/privacy/PrivacySettingsFeature;->LJIIIZ(Ljava/lang/String;ILX/03PN;LX/03PN;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Z)V

    :done
    const/4 v0, 0x0

    return v0

    :retry
    const/4 v0, 0x1

    return v0
.end method

.method private retry()V
    .registers 4

    iget v0, p0, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->attempts:I

    const/4 v1, 0x6

    if-ge v0, v1, :done

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->attempts:I

    const-wide/16 v0, 0x1388

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->scheduleAfter(J)V

    :done
    return-void
.end method

.method private scheduleAfter(J)V
    .registers 5

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static schedule(Landroid/content/Context;)V
    .registers 4

    if-eqz p0, :done

    new-instance v0, Ldev/fotok/bridge/FoTokPrivacyReciprocal;

    invoke-direct {v0, p0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0xbb8

    invoke-direct {v0, v1, v2}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->scheduleAfter(J)V

    :done
    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    instance-of v0, p1, Ljava/lang/Throwable;

    if-eqz v0, :done

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->retry()V

    :done
    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public run()V
    .registers 4

    :try_start
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->reconcileActivity()Z

    move-result v0

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->reconcileReadReceipts()Z

    move-result v1

    or-int/2addr v0, v1

    if-eqz v0, :done

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->retry()V
    :try_end
    .catchall {:try_start .. :try_end} :failed

    :done
    return-void

    :failed
    move-exception v0

    const-string v1, "FoTokPrivacy"

    const-string v2, "Reciprocal privacy reconciliation failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPrivacyReciprocal;->retry()V

    return-void
.end method
