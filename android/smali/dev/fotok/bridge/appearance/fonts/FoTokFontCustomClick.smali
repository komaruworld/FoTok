.class public final Ldev/fotok/bridge/FoTokFontCustomClick;
.super Ljava/lang/Object;
.source "FoTokFontCustomClick.java"

.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;

.field private final context:Landroid/content/Context;

.field private final path:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->path:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->context:Landroid/content/Context;

    if-nez v0, :get_context

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :get_context
    if-nez v0, :save_path

    goto :done

    :save_path
    :try_start
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.font_path"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->path:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "fotok.font_source"

    const-string v3, "custom"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->path:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->savePath(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "Шрифт применен. Перезапусти TikTok"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    :done
    return-void
.end method


.method public onLongClick(Landroid/view/View;)Z
    .registers 8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->context:Landroid/content/Context;

    if-nez v0, :get_context

    if-eqz p1, :skip

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :get_context
    if-nez v0, :open_menu

    :skip
    const/4 v0, 0x0

    return v0

    :open_menu
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Шрифт"

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "Удалить"

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ldev/fotok/bridge/FoTokFontDeleteClick;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->context:Landroid/content/Context;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokFontCustomClick;->path:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Ldev/fotok/bridge/FoTokFontDeleteClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v2, "Отмена"

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v0, 0x1

    return v0
.end method
