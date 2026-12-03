.class public final Ldev/fotok/bridge/FoTokFont;
.super Ljava/lang/Object;
.source "FoTokFont.java"

.field private static cachedPath:Ljava/lang/String;

.field private static cachedTypeface:Landroid/graphics/Typeface;

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/widget/TextView;)V
    .registers 4

    :try_start
    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->selectedPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->loadTypeface(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :done

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method public static clear(Landroid/content/Context;)V
    .registers 5

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_original

    move-object p0, v0

    :use_original
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.font_path"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedPath:Ljava/lang/String;

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedTypeface:Landroid/graphics/Typeface;

    const-string v0, "Шрифт сброшен"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method public static closeQuietly(Ljava/io/Closeable;)V
    .registers 2

    if-eqz p0, :done

    :try_start
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception p0

    :done
    return-void
.end method

.method public static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5

    const/16 v0, 0x2000

    new-array v0, v0, [B

    :loop
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-gez v1, :write

    return-void

    :write
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :loop
.end method

.method public static download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_original

    move-object p0, v0

    :use_original
    new-instance v0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;

    invoke-direct {v0, p0, p1, p2}, Ldev/fotok/bridge/FoTokFontDownloadRunnable;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/Thread;

    const-string v2, "FoTokFontDownload"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-string v0, "Скачиваю шрифт..."

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method public static fontDir(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    if-eqz p0, :none

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_original

    move-object p0, v0

    :use_original
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "fotok-fonts"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0

    :none
    const/4 v0, 0x0

    return-object v0
.end method

.method private static addSystemFontsFrom(Ljava/util/List;Ljava/lang/String;)V
    .registers 9

    :try_start
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :done

    array-length v0, p1

    const/4 v1, 0x0

    :loop
    if-ge v1, v0, :done

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :next

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".ttf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :add

    const-string v5, ".otf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :check_ttc

    goto :add

    :check_ttc
    const-string v5, ".ttc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :add

    goto :next

    :add
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :next

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :next
    add-int/lit8 v1, v1, 0x1

    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception p0

    :done
    return-void
.end method

.method public static systemFonts()Ljava/util/List;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "/system/fonts"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->addSystemFontsFrom(Ljava/util/List;Ljava/lang/String;)V

    const-string v1, "/product/fonts"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->addSystemFontsFrom(Ljava/util/List;Ljava/lang/String;)V

    const-string v1, "/system_ext/fonts"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->addSystemFontsFrom(Ljava/util/List;Ljava/lang/String;)V

    const-string v1, "/vendor/fonts"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->addSystemFontsFrom(Ljava/util/List;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v0
.end method

.method public static customFonts(Landroid/content/Context;)Ljava/util/List;
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFont;->fontDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :done

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->addSystemFontsFrom(Ljava/util/List;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    :done
    return-object v0
.end method

.method private static loadTypeface(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 4

    if-eqz p0, :none

    sget-object v0, Ldev/fotok/bridge/FoTokFont;->cachedTypeface:Landroid/graphics/Typeface;

    if-eqz v0, :load

    sget-object v1, Ldev/fotok/bridge/FoTokFont;->cachedPath:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :load

    return-object v0

    :load
    :try_start
    invoke-static {p0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object p0, Ldev/fotok/bridge/FoTokFont;->cachedPath:Ljava/lang/String;

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedTypeface:Landroid/graphics/Typeface;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v0

    const/4 v0, 0x0

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedPath:Ljava/lang/String;

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedTypeface:Landroid/graphics/Typeface;

    return-object v0

    :none
    const/4 v0, 0x0

    return-object v0
.end method

.method private static fontExtension(Ljava/io/BufferedInputStream;)Ljava/lang/String;
    .locals 2

    # Document IDs and MIME types are provider-specific. Read the sfnt signature.
    const/4 v0, 0x4
    invoke-virtual {p0, v0}, Ljava/io/BufferedInputStream;->mark(I)V
    new-instance v0, Ljava/io/DataInputStream;
    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I
    move-result v0
    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->reset()V

    const/high16 v1, 0x10000
    if-eq v0, v1, :truetype
    const v1, 0x74727565    # true
    if-eq v0, v1, :truetype
    const v1, 0x4f54544f    # OTTO
    if-eq v0, v1, :opentype
    const v1, 0x74746366    # ttcf
    if-eq v0, v1, :collection

    const/4 v0, 0x0
    return-object v0

    :truetype
    const-string v0, ".ttf"
    return-object v0

    :opentype
    const-string v0, ".otf"
    return-object v0

    :collection
    const-string v0, ".ttc"
    return-object v0
.end method

.method public static saveFromResult(Landroid/app/Activity;ILandroid/content/Intent;)Z
    .locals 8

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p1, v1, :done

    if-eqz p0, :done

    if-eqz p2, :done

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :done

    const/4 v3, 0x0    # input
    const/4 v4, 0x0    # output
    const/4 v5, 0x0    # file to remove on failure

    :try_start
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    if-eqz v3, :failed
    new-instance v1, Ljava/io/BufferedInputStream;
    invoke-direct {v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    move-object v3, v1
    invoke-static {v3}, Ldev/fotok/bridge/FoTokFont;->fontExtension(Ljava/io/BufferedInputStream;)Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :failed

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFont;->fontDir(Landroid/content/Context;)Ljava/io/File;
    move-result-object v2
    const-string v1, "custom-font-"
    const-string v7, ""
    invoke-static {v1, v7, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    move-result-object v5
    new-instance v1, Ljava/io/FileOutputStream;
    invoke-direct {v1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    move-object v4, v1
    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokFont;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    const/4 v4, 0x0
    invoke-static {v3}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V
    const/4 v3, 0x0

    invoke-static {v5}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;
    move-result-object v1
    # Some Android versions return DEFAULT when the file exists but cannot be loaded.
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    if-eq v1, v2, :failed
    if-eqz v1, :failed

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    new-instance v1, Ljava/io/File;
    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v5, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v2
    if-eqz v2, :failed
    move-object v5, v1
    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokFont;->savePath(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    const-string v1, "Шрифт применён. Перезапусти TikTok"
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1
    return v0

    :catchall
    move-exception v1

    :failed
    invoke-static {v4}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V
    invoke-static {v3}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V
    if-eqz v5, :report_failure
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :report_failure
    const-string v1, "Не удалось загрузить шрифт"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return v0
.end method

.method public static savePath(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    if-eqz p0, :done

    if-eqz p1, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_original

    move-object p0, v0

    :use_original
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.font_path"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedPath:Ljava/lang/String;

    sput-object v0, Ldev/fotok/bridge/FoTokFont;->cachedTypeface:Landroid/graphics/Typeface;

    :done
    return-void
.end method

.method private static selectedPath(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :use_original

    move-object p0, v1

    :use_original
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.font_path"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :done
    return-object v0
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    :try_start
    if-eqz p0, :done

    if-eqz p1, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_original

    move-object p0, v0

    :use_original
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :direct

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Ldev/fotok/bridge/FoTokFontToastRunnable;

    invoke-direct {v2, p0, p1}, Ldev/fotok/bridge/FoTokFontToastRunnable;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :done

    :direct
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method
