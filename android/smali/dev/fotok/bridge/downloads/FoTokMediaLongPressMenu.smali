.class public final Ldev/fotok/bridge/FoTokMediaLongPressMenu;
.super Ljava/lang/Object;
.source "FoTokMediaLongPressMenu.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendActions(Ljava/util/List;LX/17BT;LX/17Bg;Lcom/ss/android/ugc/aweme/feed/model/Aweme;)V
    .registers 9

    if-eqz p0, :done

    if-eqz p1, :done

    if-eqz p2, :done

    if-eqz p3, :done

    invoke-virtual {p3}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getVideo()Lcom/ss/android/ugc/aweme/feed/model/Video;

    move-result-object v0

    if-eqz v0, :done

    new-instance v0, LX/17Bi;

    const-string v1, "icon_arrow_down_to_line"

    const v2, 0x7f0101c8

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x0

    const-string v3, "fotok_download_video"

    invoke-static {p3}, Ldev/fotok/bridge/FoTokMediaDownloader;->isPhotoPost(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :video_label

    const-string v4, "Скачать фото"

    goto :label_ready

    :video_label
    const-string v4, "Скачать видео"

    :label_ready
    invoke-static {v4}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, LX/17Bi;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ldev/fotok/bridge/FoTokMediaLongPressAction;

    const/4 v4, 0x0

    invoke-direct {v3, p1, p2, v4}, Ldev/fotok/bridge/FoTokMediaLongPressAction;-><init>(LX/17BT;LX/17Bg;Z)V

    new-instance v4, LX/17Bb;

    invoke-direct {v4, v0, v3}, LX/17Bb;-><init>(LX/17Bi;LX/0yRb;)V

    const/4 v0, 0x0

    invoke-interface {p0, v0, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    new-instance v0, LX/17Bi;

    const-string v1, "icon_mic_music"

    const v2, 0x7f010945

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x0

    const-string v3, "fotok_download_audio"

    const-string v4, "Скачать звук"

    invoke-static {v4}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, LX/17Bi;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ldev/fotok/bridge/FoTokMediaLongPressAction;

    const/4 v4, 0x1

    invoke-direct {v3, p1, p2, v4}, Ldev/fotok/bridge/FoTokMediaLongPressAction;-><init>(LX/17BT;LX/17Bg;Z)V

    new-instance v4, LX/17Bb;

    invoke-direct {v4, v0, v3}, LX/17Bb;-><init>(LX/17Bi;LX/0yRb;)V

    const/4 v0, 0x1

    invoke-interface {p0, v0, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :done
    return-void
.end method
