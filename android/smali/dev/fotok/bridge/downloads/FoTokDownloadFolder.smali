.class final Ldev/fotok/bridge/FoTokDownloadFolder;
.super Ljava/lang/Object;
.source "FoTokDownloadFolder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable;
    }
.end annotation


# static fields
.field static final ACCESS:I = 0x3

.field static final MEDIA:Ljava/lang/String; = "fotok.download.media_folder"

.field static final STICKERS:Ljava/lang/String; = "fotok.download.sticker_folder"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static directory(Landroid/net/Uri;)Landroid/net/Uri;
    .registers 2

    .line 39
    nop

    .line 40
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-static {p0, v0}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 26
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static replace(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 10

    .line 60
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 61
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 62
    const/4 v2, 0x3

    if-eqz p2, :cond_e

    .line 63
    invoke-virtual {v1, p2, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 65
    :cond_e
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDownloadFolder;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 66
    if-nez p2, :cond_1a

    const/4 v4, 0x0

    goto :goto_1e

    :cond_1a
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1e
    invoke-interface {v3, p1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".name"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 67
    invoke-interface {v3, v4, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 68
    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    const-string p3, "fotok.download.media_folder"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_46

    const-string p3, "fotok.download.sticker_folder"

    .line 72
    :cond_46
    if-eqz v0, :cond_5d

    invoke-virtual {v0, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5d

    invoke-static {p0, p3}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    .line 74
    :try_start_58
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentResolver;->releasePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_5b
    .catch Ljava/lang/SecurityException; {:try_start_58 .. :try_end_5b} :catch_5c

    .line 77
    goto :goto_5d

    .line 75
    :catch_5c
    move-exception p0

    .line 79
    :cond_5d
    :goto_5d
    return-void
.end method

.method static save(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 109
    nop

    .line 110
    nop

    .line 111
    nop

    .line 113
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_9
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDownloadFolder;->directory(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1, p3, p2}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 114
    if-eqz v0, :cond_5e

    .line 117
    const-string p1, "w"

    invoke-virtual {p0, v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_19} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_19} :catch_68
    .catchall {:try_start_9 .. :try_end_19} :catchall_66

    .line 118
    if-eqz p1, :cond_4b

    .line 121
    const p2, 0x8000

    :try_start_1e
    new-array p2, p2, [B
    :try_end_20
    .catchall {:try_start_1e .. :try_end_20} :catchall_49

    .line 122
    const/4 p3, 0x1

    move v2, p3

    .line 124
    :goto_22
    nop

    .line 125
    :try_start_23
    invoke-virtual {p4, p2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 126
    if-gez v3, :cond_34

    if-nez v2, :cond_2c

    goto :goto_34

    .line 127
    :cond_2c
    new-instance p2, Ljava/io/IOException;

    const-string p4, "Empty media response"

    invoke-direct {p2, p4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_34
    .catchall {:try_start_23 .. :try_end_34} :catchall_46

    .line 129
    :cond_34
    :goto_34
    nop

    .line 130
    if-gez v3, :cond_40

    .line 131
    nop

    .line 136
    if-eqz p1, :cond_3d

    :try_start_3a
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3d} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_3d} :catch_68
    .catchall {:try_start_3a .. :try_end_3d} :catchall_66

    .line 137
    :cond_3d
    nop

    .line 144
    nop

    .line 152
    return-void

    .line 133
    :cond_40
    :try_start_40
    invoke-virtual {p1, p2, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 134
    nop

    .line 135
    move v2, v1

    goto :goto_22

    .line 117
    :catchall_46
    move-exception p2

    move v1, p3

    goto :goto_53

    :catchall_49
    move-exception p2

    goto :goto_53

    .line 119
    :cond_4b
    new-instance p2, Ljava/io/IOException;

    const-string p3, "Unable to open document"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_53
    .catchall {:try_start_40 .. :try_end_53} :catchall_49

    .line 117
    :goto_53
    if-eqz p1, :cond_5d

    :try_start_55
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5d

    :catchall_59
    move-exception p1

    :try_start_5a
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5d
    :goto_5d
    throw p2

    .line 115
    :cond_5e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unable to create document"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_66} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_66} :catch_68
    .catchall {:try_start_5a .. :try_end_66} :catchall_66

    .line 144
    :catchall_66
    move-exception p1

    goto :goto_74

    .line 138
    :catch_68
    move-exception p1

    goto :goto_6b

    :catch_6a
    move-exception p1

    .line 139
    :goto_6b
    if-eqz v1, :cond_6e

    .line 140
    :try_start_6d
    throw p1

    .line 142
    :cond_6e
    new-instance p2, Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable;

    invoke-direct {p2, p1}, Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable;-><init>(Ljava/lang/Exception;)V

    throw p2
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_66

    .line 144
    :goto_74
    if-eqz v0, :cond_7d

    .line 146
    :try_start_76
    invoke-static {p0, v0}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_79} :catch_7c
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_79} :catch_7a

    .line 149
    goto :goto_7d

    .line 147
    :catch_7a
    move-exception p0

    goto :goto_7d

    :catch_7c
    move-exception p0

    .line 151
    :cond_7d
    :goto_7d
    throw p1
.end method

.method static saveMedia(Landroid/content/Context;Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    const-string v0, "fotok.download.media_folder"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 97
    if-nez v0, :cond_a

    .line 98
    const/4 p0, 0x0

    return p0

    .line 100
    :cond_a
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 101
    :try_start_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, v0, p2, p4, p1}, Ldev/fotok/bridge/FoTokDownloadFolder;->save(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_22
    .catchall {:try_start_e .. :try_end_22} :catchall_29

    .line 102
    if-eqz p1, :cond_27

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 103
    :cond_27
    const/4 p0, 0x1

    return p0

    .line 100
    :catchall_29
    move-exception p0

    if-eqz p1, :cond_34

    :try_start_2c
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw p0
.end method

.method static selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .registers 3

    .line 30
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDownloadFolder;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 31
    if-nez p0, :cond_c

    goto :goto_10

    :cond_c
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_10
    return-object v0
.end method

.method static showError(Landroid/content/Context;)V
    .registers 2

    .line 82
    nop

    .line 83
    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430. \u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u043f\u0430\u043f\u043a\u0443"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method static summary(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 35
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDownloadFolder;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".name"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u041f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static writableName(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
    .registers 11

    .line 45
    const-string v0, "primary:"

    const-string v1, "_display_name"

    const-string v2, "flags"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    .line 46
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDownloadFolder;->directory(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 47
    if-eqz p0, :cond_65

    :try_start_18
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_65

    .line 48
    const/4 v1, 0x1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_28

    goto :goto_65

    .line 51
    :cond_28
    const-string v1, "com.android.externalstorage.documents"

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 52
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 53
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1
    :try_end_46
    .catchall {:try_start_18 .. :try_end_46} :catchall_57

    .line 56
    :cond_46
    if-eqz p0, :cond_4b

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 53
    :cond_4b
    return-object p1

    .line 55
    :cond_4c
    const/4 p1, 0x0

    :try_start_4d
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_57

    .line 56
    if-eqz p0, :cond_56

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 55
    :cond_56
    return-object p1

    .line 46
    :catchall_57
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_64

    :try_start_5b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    goto :goto_64

    :catchall_5f
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_64
    :goto_64
    throw p1

    .line 49
    :cond_65
    :goto_65
    nop

    .line 56
    if-eqz p0, :cond_6b

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 49
    :cond_6b
    const/4 p0, 0x0

    return-object p0
.end method
