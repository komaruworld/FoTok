.class public final Ldev/fotok/bridge/FoTokCrashHandler;
.super Ljava/lang/Object;
.source "FoTokCrashHandler.java"

.implements Ljava/lang/Thread$UncaughtExceptionHandler;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;

.field private static appContext:Landroid/content/Context;

.field private static volatile currentActivity:Landroid/app/Activity;

.field private static volatile installed:Z

.field private static previousHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static install(Landroid/content/Context;)V
    .registers 2

    .line 25
    sget-boolean v0, Ldev/fotok/bridge/FoTokCrashHandler;->installed:Z

    if-nez v0, :cond_38

    if-nez p0, :cond_7

    goto :goto_38

    .line 29
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Ldev/fotok/bridge/FoTokCrashHandler;->appContext:Landroid/content/Context;

    .line 30
    sget-object p0, Ldev/fotok/bridge/FoTokCrashHandler;->appContext:Landroid/content/Context;

    instance-of p0, p0, Landroid/app/Application;

    if-eqz p0, :cond_1f

    .line 31
    sget-object p0, Ldev/fotok/bridge/FoTokCrashHandler;->appContext:Landroid/content/Context;

    check-cast p0, Landroid/app/Application;

    new-instance v0, Ldev/fotok/bridge/FoTokCrashHandler;

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokCrashHandler;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 34
    :cond_1f
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p0

    sput-object p0, Ldev/fotok/bridge/FoTokCrashHandler;->previousHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 35
    new-instance p0, Ldev/fotok/bridge/FoTokCrashHandler;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokCrashHandler;-><init>()V

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 36
    const/4 p0, 0x1

    sput-boolean p0, Ldev/fotok/bridge/FoTokCrashHandler;->installed:Z

    .line 37
    const-string p0, "FOTOK"

    const-string v0, "FoTok crash handler installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    return-void

    .line 26
    :cond_38
    :goto_38
    return-void
.end method

.method private static showCrashUi(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 102
    sget-object v0, Ldev/fotok/bridge/FoTokCrashHandler;->currentActivity:Landroid/app/Activity;

    .line 103
    if-nez v0, :cond_24

    .line 104
    sget-object p1, Ldev/fotok/bridge/FoTokCrashHandler;->appContext:Landroid/content/Context;

    .line 105
    if-eqz p1, :cond_23

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FoTok crash\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 108
    :cond_23
    return-void

    .line 111
    :cond_24
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Log file:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xdac

    if-le v1, v2, :cond_61

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\n... truncated"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 116
    :cond_61
    new-instance v1, Ldev/fotok/bridge/FoTokCrashDialogRunnable;

    invoke-direct {v1, v0, p0, p1}, Ldev/fotok/bridge/FoTokCrashDialogRunnable;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {v0}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    if-ne p0, p1, :cond_78

    .line 118
    invoke-virtual {v1}, Ldev/fotok/bridge/FoTokCrashDialogRunnable;->run()V

    goto :goto_7b

    .line 120
    :cond_78
    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 122
    :goto_7b
    return-void
.end method

.method private static writeCrashFile(Ljava/io/File;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 6

    .line 90
    :try_start_0
    new-instance v0, Ljava/io/PrintWriter;

    new-instance v1, Ljava/io/FileWriter;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 91
    const-string p0, "FoTok crash"

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 92
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "time="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 93
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "thread="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_41

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_43

    :cond_41
    const-string p1, "unknown"

    :goto_43
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    .line 95
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 96
    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V
    :try_end_57
    .catchall {:try_start_0 .. :try_end_57} :catchall_58

    .line 98
    goto :goto_59

    .line 97
    :catchall_58
    move-exception p0

    .line 99
    :goto_59
    return-void
.end method

.method private static writeCrashLog(Ljava/lang/Thread;Ljava/lang/Throwable;)Ljava/io/File;
    .registers 7

    .line 64
    sget-object v0, Ldev/fotok/bridge/FoTokCrashHandler;->appContext:Landroid/content/Context;

    .line 65
    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 66
    return-object v1

    .line 69
    :cond_6
    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 70
    if-nez v2, :cond_10

    .line 71
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    .line 73
    :cond_10
    if-nez v2, :cond_13

    .line 74
    return-object v1

    .line 77
    :cond_13
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_20

    .line 78
    return-object v1

    .line 81
    :cond_20
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd-HHmmss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 82
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fotok-crash-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".txt"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 83
    invoke-static {v1, p0, p1}, Ldev/fotok/bridge/FoTokCrashHandler;->writeCrashFile(Ljava/io/File;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 84
    new-instance v0, Ljava/io/File;

    const-string v3, "fotok-crash.log"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, p0, p1}, Ldev/fotok/bridge/FoTokCrashHandler;->writeCrashFile(Ljava/io/File;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 85
    return-object v1
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 126
    sput-object p1, Ldev/fotok/bridge/FoTokCrashHandler;->currentActivity:Landroid/app/Activity;

    .line 127
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    .line 153
    sget-object v0, Ldev/fotok/bridge/FoTokCrashHandler;->currentActivity:Landroid/app/Activity;

    if-ne v0, p1, :cond_7

    .line 154
    const/4 p1, 0x0

    sput-object p1, Ldev/fotok/bridge/FoTokCrashHandler;->currentActivity:Landroid/app/Activity;

    .line 156
    :cond_7
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .line 141
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .line 136
    sput-object p1, Ldev/fotok/bridge/FoTokCrashHandler;->currentActivity:Landroid/app/Activity;

    .line 137
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 149
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    .line 131
    sput-object p1, Ldev/fotok/bridge/FoTokCrashHandler;->currentActivity:Landroid/app/Activity;

    .line 132
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    .line 145
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 7

    .line 42
    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokCrashHandler;->writeCrashLog(Ljava/lang/Thread;Ljava/lang/Throwable;)Ljava/io/File;

    move-result-object v0

    .line 43
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    .line 44
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_f
    const-string v0, "log write failed"

    .line 45
    :goto_11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FoTok crash. Log: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FOTOK"

    invoke-static {v3, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 46
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokCrashHandler;->showCrashUi(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const-wide/16 v0, 0x1388

    :try_start_2e
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_31
    .catch Ljava/lang/InterruptedException; {:try_start_2e .. :try_end_31} :catch_32

    .line 51
    goto :goto_33

    .line 50
    :catch_32
    move-exception v0

    .line 53
    :goto_33
    sget-object v0, Ldev/fotok/bridge/FoTokCrashHandler;->previousHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 54
    if-eqz v0, :cond_3d

    if-eq v0, p0, :cond_3d

    .line 55
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 56
    return-void

    .line 59
    :cond_3d
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    .line 60
    const/16 p1, 0xa

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    .line 61
    return-void
.end method
