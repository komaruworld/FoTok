.class public final Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;
.super Ljava/lang/Object;
.source "FoTokStickerSheetDownloadClick.java"

.implements Landroid/view/View$OnClickListener;

.implements Lkotlin/jvm/functions/Function1;

.field private final context:Landroid/content/Context;

.field private final model:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

.method public constructor <init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;->model:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    return-void
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;->onClick(Landroid/view/View;)V

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;->model:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    if-nez v1, :have_model

    # The chat sticker detail sheet resolves its sticker when the button is tapped.
    invoke-static {}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->currentUnifiedPreview()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v1

    :have_model
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloader;->start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    return-void
.end method
