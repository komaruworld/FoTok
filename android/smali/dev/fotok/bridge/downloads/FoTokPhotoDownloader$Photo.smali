.class final Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;
.super Ljava/lang/Object;
.source "FoTokPhotoDownloader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokPhotoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Photo"
.end annotation

.field final localFile:Ljava/io/File;

.field final secretKey:Ljava/lang/String;

.field final urls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.method constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .line 502
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 500
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    .line 503
    iput-object p1, p0, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->localFile:Ljava/io/File;

    .line 504
    iput-object p2, p0, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->secretKey:Ljava/lang/String;

    .line 505
    return-void
.end method

.method addUrl(Ljava/lang/String;)V
    .registers 3

    .line 521
    if-nez p1, :cond_3

    .line 522
    return-void

    .line 524
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stripUrlKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 525
    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_17
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    .line 526
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->urls:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 528
    :cond_24
    return-void
.end method

.method addUrls(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V
    .registers 3

    .line 508
    if-nez p1, :cond_3

    .line 509
    return-void

    .line 511
    :cond_3
    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUrlList()Ljava/util/List;

    move-result-object p1

    .line 512
    if-nez p1, :cond_a

    .line 513
    return-void

    .line 515
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 516
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPhotoDownloader;->stringValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokPhotoDownloader$Photo;->addUrl(Ljava/lang/String;)V

    .line 517
    goto :goto_e

    .line 518
    :cond_20
    return-void
.end method
