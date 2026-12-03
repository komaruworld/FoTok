.class public final Ldev/fotok/bridge/FoTokStickerDownloadAction;
.super Ljava/lang/Object;
.source "FoTokStickerDownloadAction.java"

.implements Lkotlin/jvm/functions/Function0;

.field private final context:Landroid/content/Context;

.field private final comment:Lcom/ss/android/ugc/aweme/comment/model/Comment;

.method public constructor <init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/Comment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStickerDownloadAction;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokStickerDownloadAction;->comment:Lcom/ss/android/ugc/aweme/comment/model/Comment;

    return-void
.end method

.method public invoke()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStickerDownloadAction;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokStickerDownloadAction;->comment:Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokStickerDownloader;->start(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/Comment;)V

    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object v0
.end method
