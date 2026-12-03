.class public final Ldev/fotok/bridge/FoTokMediaLongPressAction;
.super LX/0yRb;
.source "FoTokMediaLongPressAction.java"

.field private final audio:Z

.method public constructor <init>(LX/17BT;LX/17Bg;Z)V
    .registers 4

    invoke-direct {p0, p1, p2}, LX/0yRb;-><init>(LX/17BT;LX/17Bg;)V

    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokMediaLongPressAction;->audio:Z

    return-void
.end method

.method public LIZIZ(Landroid/view/View;)V
    .registers 4

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, LX/0yRb;->LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;

    iget-boolean v2, p0, Ldev/fotok/bridge/FoTokMediaLongPressAction;->audio:Z

    if-eqz v2, :video

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->downloadAudio(Landroid/content/Context;Ljava/lang/Object;)V

    return-void

    :video
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMediaDownloader;->showVideo(Landroid/content/Context;Ljava/lang/Object;)V

    :done
    return-void
.end method
