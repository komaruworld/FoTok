.class public final Ldev/fotok/bridge/FoTokSystemFontClick;
.super Ljava/lang/Object;
.source "FoTokSystemFontClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final path:Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSystemFontClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSystemFontClick;->path:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSystemFontClick;->context:Landroid/content/Context;

    if-nez v0, :get_ctx

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :get_ctx
    if-nez v0, :save

    return-void

    :save
    :try_start
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.font_path"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokSystemFontClick;->path:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "fotok.font_source"

    const-string v3, "system"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokSystemFontClick;->path:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->savePath(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "\u0428\u0440\u0438\u0444\u0442 \u0438\u0437\u043c\u0435\u043d\u0435\u043d. \u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 TikTok"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    :done
    return-void
.end method
