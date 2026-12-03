.class public final Ldev/fotok/bridge/FoTokStickerModerationBypass;
.super Ljava/lang/Object;
.source "FoTokStickerModerationBypass.java"

.field private static volatile context:Landroid/content/Context;

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :use_context

    move-object p0, v0

    :use_context
    sput-object p0, Ldev/fotok/bridge/FoTokStickerModerationBypass;->context:Landroid/content/Context;

    :done
    return-void
.end method

.method private static isEnabled()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method public static sanitize(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;
    .registers 12

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->shouldHideStickerTemplate(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;)Z

    move-result v0

    if-eqz v0, :restore_moderated

    :try_blocked_start
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;->imageComponent:Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;

    if-eqz v0, :done

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x3e

    invoke-static/range {v0 .. v5}, Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;->LIZ(Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;Ljava/util/List;Lcom/ss/android/ugc/aweme/im/message/template/component/ResolutionComponent;Ljava/lang/String;Lcom/ss/android/ugc/aweme/im/message/template/component/IconTypeComponent;I)Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;

    move-result-object v1

    move-object v0, p0

    sget-object v2, Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;->EMPTY_FALLBACK:Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const v10, 0xfffc

    invoke-static/range {v0 .. v10}, Ldev/fotok/bridge/FoTokTikTokApi;->copySticker(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;IILcom/ss/android/ugc/aweme/im/message/template/component/MixStudioComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/PreviewHintComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseRequestComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseResponseComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/AttachmentComponent;I)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object p0
    :try_blocked_end
    .catchall {:try_blocked_start .. :try_blocked_end} :blocked_error

    return-object p0

    :blocked_error
    move-exception v0

    const-string v1, "FoTokStickerBypass"

    const-string v2, "sticker suppression failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p0

    :restore_moderated

    invoke-static {}, Ldev/fotok/bridge/FoTokStickerModerationBypass;->isEnabled()Z

    move-result v0

    if-eqz v0, :done

    :try_start
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;->imageComponent:Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;

    if-eqz v0, :done

    iget-object v0, v0, Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;->urls:Ljava/util/List;

    if-eqz v0, :done

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :done

    move-object v0, p0

    const/4 v1, 0x0

    sget-object v2, Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;->EMPTY_FALLBACK:Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const v10, 0xfffd

    invoke-static/range {v0 .. v10}, Ldev/fotok/bridge/FoTokTikTokApi;->copySticker(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;IILcom/ss/android/ugc/aweme/im/message/template/component/MixStudioComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/PreviewHintComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseRequestComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseResponseComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/AttachmentComponent;I)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object p0

    const-string v0, "FoTokStickerBypass"

    const-string v1, "fallback cleared"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception v0

    const-string v1, "FoTokStickerBypass"

    const-string v2, "sanitize failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-object p0
.end method

.method public static visibleStickerType(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-eqz p0, :done

    invoke-static {}, Ldev/fotok/bridge/FoTokStickerModerationBypass;->isEnabled()Z

    move-result v0

    if-eqz v0, :done

    :try_start
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;->imageComponent:Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;

    if-eqz v0, :done

    iget-object v0, v0, Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;->urls:Ljava/util/List;

    if-eqz v0, :done

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :done

    const-string p1, "2"

    const-string v0, "FoTokStickerBypass"

    const-string v1, "type forced animated"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p1

    :catchall
    move-exception v0

    const-string v1, "FoTokStickerBypass"

    const-string v2, "type override failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-object p1
.end method
