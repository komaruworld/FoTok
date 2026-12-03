.class public final Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;
.super Ljava/lang/Object;
.source "FoTokStreakAutoSendRunnable.java"

.implements Ljava/lang/Runnable;

.field private final sessionId:Ljava/lang/String;

.field private final stickerId:J

.method public constructor <init>(Ljava/lang/String;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;->sessionId:Ljava/lang/String;

    iput-wide p2, p0, Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;->stickerId:J

    return-void
.end method

.method public run()V
    .registers 9

    :try_start_0
    iget-object v0, p0, Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;->sessionId:Ljava/lang/String;

    if-eqz v0, :cond_76

    new-instance v1, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;

    invoke-direct {v1}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;-><init>()V

    const/16 v2, 0x1f4

    iput v2, v1, Lcom/ss/android/ugc/aweme/im/message/content/BaseContent;->type:I

    iget-wide v2, p0, Ldev/fotok/bridge/FoTokStreakAutoSendRunnable;->stickerId:J

    invoke-virtual {v1, v2, v3}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setImageId(J)V

    const-wide v2, 0xa47198d03L

    invoke-virtual {v1, v2, v3}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setPackageId(J)V

    const-string v2, "webp"

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setImageType(Ljava/lang/String;)V

    const-string v2, "heart"

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setDisplayName(Ljava/lang/String;)V

    const/16 v2, 0x140

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setWidth(I)V

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setHeight(I)V

    new-instance v2, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-direct {v2}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "https://p16-tiktokcdn-com.akamaized.net/obj/im-resource-tiktok/01_bigmoji_nudge.webp"

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v3}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUrlList(Ljava/util/List;)V

    const-string v3, "01_bigmoji_nudge.webp"

    invoke-virtual {v2, v3}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUri(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setUrl(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->setStaticUrl(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokTikTokApi;->sendStreakSticker(Ljava/lang/String;LX/0BcF;)V

    const-string v0, "FoTokStreak"

    const-string v1, "notify shown/sticker sent"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_73
    .catchall {:try_start_0 .. :try_end_73} :catchall_77

    :cond_76
    return-void

    :catchall_77
    move-exception v0

    const-string v1, "FoTokStreak"

    const-string v2, "exception occurred in async send"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
