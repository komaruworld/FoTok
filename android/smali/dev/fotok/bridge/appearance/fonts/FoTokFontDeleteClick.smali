.class public final Ldev/fotok/bridge/FoTokFontDeleteClick;
.super Ljava/lang/Object;
.source "FoTokFontDeleteClick.java"

.implements Landroid/content/DialogInterface$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final path:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFontDeleteClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokFontDeleteClick;->path:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFontDeleteClick;->context:Landroid/content/Context;

    if-eqz v0, :done

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFontDeleteClick;->path:Ljava/lang/String;

    if-eqz v1, :done

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :deleted

    const-string v1, "Не удалось удалить шрифт"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :done

    :deleted
    const-string v1, "Шрифт удален"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "fotok"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.font_path"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :refresh

    iget-object v2, p0, Ldev/fotok/bridge/FoTokFontDeleteClick;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :refresh

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFont;->clear(Landroid/content/Context;)V

    :refresh
    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cast_activity

    goto :done

    :cast_activity
    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFontUi;->fontsPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    :done
    return-void
.end method
