.class public final Ldev/fotok/bridge/FoTokSettingsSnapshot;
.super Ljava/lang/Object;
.source "FoTokSettingsSnapshot.java"

# direct methods

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized save(Ljava/lang/String;Ljava/io/File;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Ldev/fotok/bridge/FoTokSettingsSnapshot;

    monitor-enter v0

    :try_start_3
    new-instance v1, Ljava/io/File;

    const-string v2, "fotok-before-48.4.2.xml"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_96

    if-eqz v2, :cond_12

    monitor-exit v0

    return-void

    :cond_12
    :try_start_12
    new-instance v2, Ljava/io/File;

    const-string v3, "shared_prefs/fotok.xml.bak"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_26

    new-instance v2, Ljava/io/File;

    const-string v3, "shared_prefs/fotok.xml"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3
    :try_end_2a
    .catchall {:try_start_12 .. :try_end_2a} :catchall_96

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    if-nez p0, :cond_32

    monitor-exit v0

    return-void

    :cond_32
    :try_start_32
    const-string p0, "fotok-settings-"

    const-string v5, ".tmp"

    invoke-static {p0, v5, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_96

    :try_start_3a
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_91

    :try_start_3f
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_44
    .catchall {:try_start_3f .. :try_end_44} :catchall_87

    const/16 v5, 0x2000

    :try_start_46
    new-array v5, v5, [B

    :goto_48
    invoke-virtual {p1, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_54

    const/4 v7, 0x0

    invoke-virtual {v2, v5, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_48

    :cond_54
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5b
    .catchall {:try_start_46 .. :try_end_5b} :catchall_7d

    :try_start_5b
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_87

    :try_start_5e
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long p1, v5, v3

    if-nez p1, :cond_75

    invoke-virtual {p0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1
    :try_end_6d
    .catchall {:try_start_5e .. :try_end_6d} :catchall_91

    if-eqz p1, :cond_75

    :try_start_6f
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_96

    nop

    monitor-exit v0

    return-void

    :cond_75
    :try_start_75
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Could not save FoTok preferences"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7d
    .catchall {:try_start_75 .. :try_end_7d} :catchall_91

    :catchall_7d
    move-exception v1

    :try_start_7e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_82

    goto :goto_86

    :catchall_82
    move-exception v2

    :try_start_83
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_86
    throw v1
    :try_end_87
    .catchall {:try_start_83 .. :try_end_87} :catchall_87

    :catchall_87
    move-exception v1

    :try_start_88
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_8c

    goto :goto_90

    :catchall_8c
    move-exception p1

    :try_start_8d
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_90
    throw v1
    :try_end_91
    .catchall {:try_start_8d .. :try_end_91} :catchall_91

    :catchall_91
    move-exception p1

    :try_start_92
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    throw p1

    :catchall_96
    move-exception p0

    monitor-exit v0
    :try_end_98
    .catchall {:try_start_92 .. :try_end_98} :catchall_96

    throw p0
.end method
