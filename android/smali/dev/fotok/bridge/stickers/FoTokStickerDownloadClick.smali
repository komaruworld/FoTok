.class public final Ldev/fotok/bridge/FoTokStickerDownloadClick;
.super Ljava/lang/Object;
.source "FoTokStickerDownloadClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final sticker:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokStickerDownloadClick;->sticker:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadClick;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerDownloadClick;->sticker:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloader;->start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V

    return-void
.end method
