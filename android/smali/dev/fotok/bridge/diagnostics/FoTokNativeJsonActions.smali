.class public final Ldev/fotok/bridge/FoTokNativeJsonActions;
.super Ljava/lang/Object;
.source "FoTokNativeJsonActions.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendCommentAction(Ljava/util/List;Landroid/content/Context;Ljava/lang/Object;)Ljava/util/List;
    .registers 14

    if-eqz p0, :return_original

    if-eqz p1, :return_original

    instance-of v0, p2, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-eqz v0, :return_original

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :scan_actions
    if-ge v1, v0, :scan_done

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, LX/16VK;

    if-eqz v4, :next_action

    check-cast v3, LX/16VK;

    iget-object v4, v3, LX/16VK;->LIZIZ:Ljava/lang/String;

    const-string v5, "copy_comment_json"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :check_photo_key

    const/4 v7, 0x1

    goto :next_action

    :check_photo_key
    # TikTok only offers save_photo when the author allows downloads.
    const-string v5, "save_photo"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :photo_key

    const-string v5, "fotok_download_photo"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :check_sticker_key

    :photo_key
    const/4 v8, 0x1

    goto :next_action

    :check_sticker_key
    const-string v5, "download_sticker"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :check_copy_key

    const/4 v9, 0x1

    goto :next_action

    :check_copy_key
    const-string v3, "copy"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :next_action

    add-int/lit8 v2, v1, 0x1

    :next_action
    add-int/lit8 v1, v1, 0x1

    goto :scan_actions

    :scan_done
    if-nez v7, :json_ready

    const-string v3, "icon_doc_on_doc"

    const v4, 0x7f01068c

    invoke-static {p1, v3, v4}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const-string v5, "Скопировать JSON"

    new-instance v10, Ldev/fotok/bridge/FoTokJsonMenuClick;

    invoke-direct {v10, p1, p2}, Ldev/fotok/bridge/FoTokJsonMenuClick;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const-string v3, "copy_comment_json"

    invoke-static {v3, v4, v5, v10}, Ldev/fotok/bridge/FoTokNativeJsonActions;->newCommentRow(Ljava/lang/String;ILjava/lang/String;Lkotlin/jvm/functions/Function0;)LX/16VK;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    :json_ready
    if-nez v8, :photo_ready

    invoke-static {p2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->hasCommentPhotos(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :photo_ready

    const-string v3, "icon_arrow_down_to_line"

    const v4, 0x7f0101c8

    invoke-static {p1, v3, v4}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const-string v5, "Скачать фото"

    invoke-static {p1, v5}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ldev/fotok/bridge/FoTokPhotoDownloadAction;

    const/4 v3, 0x0

    invoke-direct {v10, p1, p2, v3}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;-><init>(Landroid/content/Context;Ljava/lang/Object;Z)V

    const-string v3, "fotok_download_photo"

    invoke-static {v3, v4, v5, v10}, Ldev/fotok/bridge/FoTokNativeJsonActions;->newCommentRow(Ljava/lang/String;ILjava/lang/String;Lkotlin/jvm/functions/Function0;)LX/16VK;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    :photo_ready
    # The stock save_sticker row, which also carries our download row, is gated
    # by experiments and the viewer's region, so add the download row directly.
    if-nez v9, :return_actions

    move-object v3, p2

    check-cast v3, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-virtual {v3}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getStickerStruct()Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    move-result-object v4

    if-eqz v4, :return_actions

    new-instance v10, Ldev/fotok/bridge/FoTokStickerDownloadAction;

    invoke-direct {v10, p1, v3}, Ldev/fotok/bridge/FoTokStickerDownloadAction;-><init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/Comment;)V

    const-string v3, "icon_arrow_down_to_line"

    const v4, 0x7f0101c8

    invoke-static {p1, v3, v4}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const-string v5, "Скачать стикер"

    invoke-static {p1, v5}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "download_sticker"

    invoke-static {v3, v4, v5, v10}, Ldev/fotok/bridge/FoTokNativeJsonActions;->newCommentRow(Ljava/lang/String;ILjava/lang/String;Lkotlin/jvm/functions/Function0;)LX/16VK;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :return_actions
    return-object v6

    :return_original
    return-object p0
.end method

.method private static newCommentRow(Ljava/lang/String;ILjava/lang/String;Lkotlin/jvm/functions/Function0;)LX/16VK;
    .registers 6

    new-instance v0, LX/16VK;

    invoke-direct {v0}, LX/16VK;-><init>()V

    iput-object p0, v0, LX/16VK;->LIZIZ:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, LX/16VK;->LIZJ:Ljava/lang/Integer;

    iput-object p2, v0, LX/16VK;->LIZLLL:Ljava/lang/String;

    iput-object p3, v0, LX/16VK;->LJ:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public static appendMessageAction(Ljava/util/List;Landroid/view/View;Ljava/lang/Object;)V
    .registers 15

    if-eqz p0, :done

    if-eqz p1, :done

    instance-of v9, p2, LX/0BVO;

    if-eqz v9, :done

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v10

    const/4 v9, 0x0

    :scan_actions
    if-ge v9, v10, :create_action

    invoke-interface {p0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v0, v11, LX/1Gz6;

    if-eqz v0, :next_action

    check-cast v11, LX/1Gz6;

    iget-object v11, v11, LX/1Gz6;->LIZ:Ljava/lang/String;

    const-string v0, "fotok_message_json"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :done

    :next_action
    add-int/lit8 v9, v9, 0x1

    goto :scan_actions

    :create_action
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    if-eqz v9, :done

    new-instance v0, LX/1Gz6;

    const-string v1, "fotok_message_json"

    sget-object v2, LX/1Dpc;->COPY:LX/1Dpc;

    new-instance v3, LX/1Gqx;

    const-string v10, "icon_doc_on_doc"

    const v11, 0x7f01068c

    invoke-static {v9, v10, v11}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    invoke-direct {v3, v10}, LX/1Gqx;-><init>(I)V

    new-instance v4, LX/1Gqu;

    const-string v10, "Скопировать JSON"

    invoke-direct {v4, v10}, LX/1Gqu;-><init>(Ljava/lang/String;)V

    sget-object v5, LX/1Gyz;->PRIMARY:LX/1Gyz;

    new-instance v6, LX/1HGP;

    invoke-direct {v6}, LX/1HGP;-><init>()V

    const/4 v7, 0x0

    new-instance v8, Ldev/fotok/bridge/FoTokJsonMenuClick;

    invoke-direct {v8, v9, p2}, Ldev/fotok/bridge/FoTokJsonMenuClick;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-direct/range {v0 .. v8}, LX/1Gz6;-><init>(Ljava/lang/String;Ljava/lang/Enum;LX/1Gqy;LX/1Gqw;LX/1Gyz;LX/1HGP;ZLkotlin/jvm/functions/Function1;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Stickers sent in chats have no sticker-set sheet, so offer a direct download.
    invoke-static {p2}, Ldev/fotok/bridge/FoTokMessageJson;->stickerUrlModel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v11

    if-eqz v11, :photo_action

    new-instance v0, LX/1Gz6;

    const-string v1, "fotok_message_sticker"

    sget-object v2, LX/1Dpc;->COPY:LX/1Dpc;

    invoke-static {v9}, Ldev/fotok/bridge/FoTokNativeJsonActions;->downloadIcon(Landroid/content/Context;)LX/1Gqx;

    move-result-object v3

    new-instance v4, LX/1Gqu;

    const-string v10, "Скачать стикер"

    invoke-static {v10}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v4, v10}, LX/1Gqu;-><init>(Ljava/lang/String;)V

    sget-object v5, LX/1Gyz;->PRIMARY:LX/1Gyz;

    new-instance v6, LX/1HGP;

    invoke-direct {v6}, LX/1HGP;-><init>()V

    const/4 v7, 0x0

    new-instance v8, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;

    invoke-direct {v8, v9, v11}, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;-><init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-direct/range {v0 .. v8}, LX/1Gz6;-><init>(Ljava/lang/String;Ljava/lang/Enum;LX/1Gqy;LX/1Gqw;LX/1Gyz;LX/1HGP;ZLkotlin/jvm/functions/Function1;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :done

    # TikTok has no save action for chat photos at all.
    :photo_action
    invoke-static {p2}, Ldev/fotok/bridge/FoTokPhotoDownloader;->hasMessagePhotos(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :done

    new-instance v0, LX/1Gz6;

    const-string v1, "fotok_message_photo"

    sget-object v2, LX/1Dpc;->COPY:LX/1Dpc;

    invoke-static {v9}, Ldev/fotok/bridge/FoTokNativeJsonActions;->downloadIcon(Landroid/content/Context;)LX/1Gqx;

    move-result-object v3

    new-instance v4, LX/1Gqu;

    const-string v10, "Скачать фото"

    invoke-static {v10}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v4, v10}, LX/1Gqu;-><init>(Ljava/lang/String;)V

    sget-object v5, LX/1Gyz;->PRIMARY:LX/1Gyz;

    new-instance v6, LX/1HGP;

    invoke-direct {v6}, LX/1HGP;-><init>()V

    const/4 v7, 0x0

    new-instance v8, Ldev/fotok/bridge/FoTokPhotoDownloadAction;

    const/4 v10, 0x1

    invoke-direct {v8, v9, p2, v10}, Ldev/fotok/bridge/FoTokPhotoDownloadAction;-><init>(Landroid/content/Context;Ljava/lang/Object;Z)V

    invoke-direct/range {v0 .. v8}, LX/1Gz6;-><init>(Ljava/lang/String;Ljava/lang/Enum;LX/1Gqy;LX/1Gqw;LX/1Gyz;LX/1HGP;ZLkotlin/jvm/functions/Function1;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :done
    return-void
.end method

.method private static downloadIcon(Landroid/content/Context;)LX/1Gqx;
    .registers 4

    const-string v0, "icon_arrow_down_to_line"

    const v1, 0x7f0101c8

    invoke-static {p0, v0, v1}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    new-instance v1, LX/1Gqx;

    invoke-direct {v1, v0}, LX/1Gqx;-><init>(I)V

    return-object v1
.end method
