.class public final Ldev/fotok/bridge/FoTokFontDownloadClick;
.super Ljava/lang/Object;
.source "FoTokFontDownloadClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final name:Ljava/lang/String;

.field private final url:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFontDownloadClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokFontDownloadClick;->name:Ljava/lang/String;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokFontDownloadClick;->url:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFontDownloadClick;->context:Landroid/content/Context;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFontDownloadClick;->name:Ljava/lang/String;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokFontDownloadClick;->url:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldev/fotok/bridge/FoTokFont;->download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
