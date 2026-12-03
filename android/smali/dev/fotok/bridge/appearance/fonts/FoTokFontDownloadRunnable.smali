.class public final Ldev/fotok/bridge/FoTokFontDownloadRunnable;
.super Ljava/lang/Object;
.source "FoTokFontDownloadRunnable.java"

.implements Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private final name:Ljava/lang/String;

.field private final url:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->name:Ljava/lang/String;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->url:Ljava/lang/String;

    return-void
.end method

.method public run()V
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start
    new-instance v2, Ljava/net/URL;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->url:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    const/16 v3, 0x3a98

    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v2, v3}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iget-object v2, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->context:Landroid/content/Context;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokFont;->fontDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :failed

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".ttf"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v1, v5

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-static {v1}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->context:Landroid/content/Context;

    invoke-static {v3, v2}, Ldev/fotok/bridge/FoTokFont;->savePath(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Шрифт "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " применён. Перезапусти TikTok"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->context:Landroid/content/Context;

    invoke-static {v4, v2}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-void

    :catchall
    move-exception v2

    goto :failed

    :failed
    invoke-static {v1}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->closeQuietly(Ljava/io/Closeable;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Не удалось скачать "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFontDownloadRunnable;->context:Landroid/content/Context;

    invoke-static {v3, v2}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
