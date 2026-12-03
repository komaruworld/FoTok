.class public final Ldev/fotok/bridge/FoTokStickerDownloader;
.super Ljava/lang/Object;
.source "FoTokStickerDownloader.java"

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addModelUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V
    .locals 4

    if-eqz p1, :done

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUrlList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :done

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :next_url
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokStickerDownloader;->normalizeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :next_url

    invoke-interface {p0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :next_url

    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :next_url

    :done
    return-void
.end method

.method private static addStructUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;)V
    .locals 1

    if-eqz p1, :done

    iget-object v0, p1, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->highResolutionUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerDownloader;->addModelUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    iget-object v0, p1, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->midResolutionUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerDownloader;->addModelUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    iget-object v0, p1, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->lowResolutionUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerDownloader;->addModelUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    :done
    return-void
.end method

.method private static launch(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    :try_start
    if-eqz p0, :done

    if-eqz p1, :missing

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :missing

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :have_context

    move-object v0, p0

    :have_context
    const-string v1, "Скачивание стикера…"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v2, Ldev/fotok/bridge/FoTokStickerDownloadTask;

    invoke-direct {v2, v0, p1, p2, p3}, Ldev/fotok/bridge/FoTokStickerDownloadTask;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/Thread;

    const-string v4, "FoTokStickerDownload"

    invoke-direct {v3, v2, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :done

    :missing
    const-string v0, "Не удалось найти исходный файл стикера"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    const-string v1, "FoTokStickerDownload"

    const-string v2, "Unable to start raw sticker download"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v0, "Не удалось скачать стикер"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :done
    return-void
.end method

.method private static normalizeUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :missing

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :missing

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :found

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :missing

    :found
    return-object v0

    :missing
    const/4 v0, 0x0

    return-object v0
.end method

.method private static resolveStickerUrls(Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)Ljava/util/List;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :done

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getAnimatedUrl()Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloader;->addStructUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :done

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getStaticUrl()Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloader;->addStructUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;)V

    :done
    return-object v0
.end method

.method public static start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokStickerDownloader;->addModelUrls(Ljava/util/List;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    if-eqz p1, :missing_id

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUri()Ljava/lang/String;

    move-result-object v1

    goto :have_id

    :missing_id
    const/4 v1, 0x0

    :have_id
    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Ldev/fotok/bridge/FoTokStickerDownloader;->launch(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V
    .locals 4

    invoke-static {p1}, Ldev/fotok/bridge/FoTokStickerDownloader;->resolveStickerUrls(Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokStickerOriginal;->rememberLegacy(Ljava/lang/Object;Ljava/util/List;)V

    if-eqz p1, :missing_metadata

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getGiphyFormat()Ljava/lang/String;

    move-result-object v2

    goto :have_metadata

    :missing_metadata
    const/4 v1, 0x0

    const/4 v2, 0x0

    :have_metadata
    invoke-static {p0, v0, v1, v2}, Ldev/fotok/bridge/FoTokStickerDownloader;->launch(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/Comment;)V
    .locals 2

    if-eqz p1, :missing

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getStickerStruct()Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    move-result-object v0

    if-eqz v0, :missing

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokStickerDownloader;->start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V

    return-void

    :missing
    const-string v1, "Не удалось найти исходный файл стикера"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
