.class final Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;
.super Ljava/lang/Object;
.source "FoTokFakeStreakClick.java"

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokFakeStreakClick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OpenRunnable"
.end annotation

.field private final context:Landroid/content/Context;

.field private final state:Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;

.method constructor <init>(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V
    .registers 3

    .line 548
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 549
    iput-object p1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;->context:Landroid/content/Context;

    .line 550
    iput-object p2, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;->state:Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;

    .line 551
    return-void
.end method

.method public run()V
    .registers 4

    .line 556
    :try_start_0
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;->state:Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->openPreloadedOrInvoke(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V

    .line 557
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;->context:Landroid/content/Context;

    const-string v1, "Open \u0432\u044b\u0437\u0432\u0430\u043d"

    # invokes: Ldev/fotok/bridge/FoTokFakeStreakClick;->showMessage(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->access$300(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 560
    goto :goto_18

    .line 558
    :catchall_10
    move-exception v0

    .line 559
    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$OpenRunnable;->context:Landroid/content/Context;

    const-string v2, "Reflect Error"

    # invokes: Ldev/fotok/bridge/FoTokFakeStreakClick;->showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v2, v0}, Ldev/fotok/bridge/FoTokFakeStreakClick;->access$400(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 561
    :goto_18
    return-void
.end method
