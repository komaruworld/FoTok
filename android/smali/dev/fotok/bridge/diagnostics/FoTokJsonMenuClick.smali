.class public final Ldev/fotok/bridge/FoTokJsonMenuClick;
.super Ljava/lang/Object;
.source "FoTokJsonMenuClick.java"

.implements Landroid/view/View$OnClickListener;
.implements Lkotlin/jvm/functions/Function0;
.implements Lkotlin/jvm/functions/Function1;

.field private final context:Landroid/content/Context;

.field private final target:Ljava/lang/Object;

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokJsonMenuClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokJsonMenuClick;->target:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokJsonMenuClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokJsonMenuClick;->target:Ljava/lang/Object;

    return-void
.end method

.method public static copy(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    if-eqz p0, :done

    if-eqz p1, :toast_fail

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x30000

    if-le v0, v1, :copy_clip

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokJsonMenuClick;->shareLargeJson(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :copy_clip
    :try_start
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/content/ClipboardManager;

    if-eqz v1, :toast_fail

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "FoTok JSON"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch_copy

    const-string p1, "JSON скопирован"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :catch_copy
    move-exception v0

    const-string p1, "Не удалось скопировать JSON"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :toast_fail
    const-string p1, "Clipboard недоступен"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method

.method private static shareLargeJson(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    if-eqz p0, :done

    if-eqz p1, :done

    :try_start
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokJsonMenuClick;->saveLargeJson(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :toast_fail

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/json"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.SUBJECT"

    const-string v2, "FoTok JSON"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    const-string v2, "FoTok JSON экспортирован файлом"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x10000001

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "Поделиться JSON"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const v1, 0x10000001

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch_share

    return-void

    :toast_fail
    const-string p1, "Не удалось сохранить JSON"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :catch_share
    move-exception p1

    const-string v0, "FoTokJsonMenu"

    const-string v1, "large JSON export failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p1, "Не удалось открыть экспорт JSON"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method

.method private static saveLargeJson(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .registers 10

    const/4 v7, 0x0

    :try_start
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "_display_name"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fotok-json-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "mime_type"

    const-string v2, "application/json"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :skip_relative_path

    const-string v1, "relative_path"

    const-string v2, "Download/FoTok"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :skip_relative_path
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v1, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :done

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0

    if-eqz p0, :done

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end
    .catchall {:try_start .. :try_end} :catch_save

    return-object v0

    :catch_save
    move-exception p0

    const-string p1, "FoTokJsonMenu"

    const-string v0, "large JSON save failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-object v7
.end method

.method private static toGsonJson(Ljava/lang/Object;)Ljava/lang/String;
    .registers 10

    :try_start
    const-string v0, "com.google.gson.Gson"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "toJson"

    const-string v3, "LJIILL"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move v3, v1

    :method_loop
    const/4 v4, 0x2

    if-ge v3, v4, :fail

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    move v5, v1

    :scan_loop
    array-length v6, v4

    if-ge v5, v6, :next_name

    aget-object v6, v4, v5

    aget-object v7, v2, v3

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :check_params

    goto :next_method

    :check_params
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    const/4 v8, 0x1

    if-eq v7, v8, :call

    goto :next_method

    :call
    new-array v7, v8, [Ljava/lang/Object;

    aput-object p0, v7, v1

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :next_method

    check-cast v6, Ljava/lang/String;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v6

    :next_method
    add-int/lit8 v5, v5, 0x1

    goto :scan_loop

    :next_name
    add-int/lit8 v3, v3, 0x1

    goto :method_loop

    :catchall
    move-exception p0

    const-string v0, "FoTokJsonMenu"

    const-string v1, "gson json failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :fail
    const/4 p0, 0x0

    return-object p0
.end method

.method private exportJson()V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokJsonMenuClick;->target:Ljava/lang/Object;

    instance-of v1, v0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-nez v1, :serialize

    instance-of v1, v0, LX/0BVO;

    if-nez v1, :serialize

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMessageJson;->lastMessageOr(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :serialize
    invoke-static {v0}, Ldev/fotok/bridge/FoTokMessageJson;->toApiJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokJsonMenuClick;->context:Landroid/content/Context;

    if-eqz v0, :unavailable

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokJsonMenuClick;->copy(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :unavailable
    const-string v0, "JSON для этого объекта недоступен"

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokJsonMenuClick;->exportJson()V

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokJsonMenuClick;->exportJson()V

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokJsonMenuClick;->exportJson()V

    return-void
.end method
