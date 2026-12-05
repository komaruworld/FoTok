.class public final Ldev/fotok/bridge/FoTokAccent;
.super Ljava/lang/Object;
.source "FoTokAccent.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static saveColor(Landroid/content/Context;I)V
    .registers 6

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.accent.color"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.accent.scope"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :apply

    const-string v3, "likes"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    :apply
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method public static saveScope(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    if-eqz p0, :done

    if-eqz p1, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.accent.scope"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.accent.color"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :apply

    const v3, 0xffff2d55

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    :apply
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method public static clear(Landroid/content/Context;)V
    .registers 4

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fotok.accent.color"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fotok.accent.scope"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fotok.accent.likes"
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "fotok.accent.inbox"
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "fotok.accent.follow"
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method public static color(Landroid/content/Context;)I
    .registers 4

    if-eqz p0, :zero

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fotok.accent.color"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    :zero
    const/4 p0, 0x0

    return p0
.end method

.method public static scope(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :default_scope

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fotok.accent.scope"

    const-string v1, "likes"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :done

    :default_scope
    const-string p0, "likes"

    :done
    return-object p0
.end method

.method public static isColor(Landroid/content/Context;I)Z
    .registers 3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result p0

    if-eqz p0, :no

    if-ne p0, p1, :no

    const/4 p0, 0x1

    return p0

    :no
    const/4 p0, 0x0

    return p0
.end method

.method public static isScope(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    if-eqz p1, :no

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :no
    const/4 p0, 0x0

    return p0
.end method

.method public static parseColor(Ljava/lang/String;)I
    .registers 5

    if-eqz p0, :bad

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :bad

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :parse

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :parse
    :try_start
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    return p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v0

    :bad
    const/4 p0, 0x0

    return p0
.end method

.method public static colorHex(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result p0

    if-nez p0, :has_color

    const-string p0, "#FF2D55"

    return-object p0

    :has_color
    const v0, 0xffffff

    and-int/2addr p0, v0

    const-string v0, "#%06X"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static labelIfColor(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccent;->isColor(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :plain

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2713 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :plain
    return-object p2
.end method

.method public static labelIfScope(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokAccent;->isScope(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :plain

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2713 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :plain
    return-object p2
.end method

.method public static resolveInterface(Landroid/content/Context;)I
    .registers 2

    const/4 p0, 0x0

    return p0
.end method

.method public static elementColor(Landroid/content/Context;)I
    .locals 2
    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :manual
    if-eqz p0, :manual

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDynamicColors;->pageColor(Landroid/content/Context;)I
    move-result v0
    if-eqz v0, :system_mode
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I
    move-result v0
    const/16 v1, 0x80
    if-lt v0, v1, :dark
    const/4 v0, 0x0
    goto :accent
    :dark
    const/4 v0, 0x1
    goto :accent
    :system_mode
    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z
    move-result v0
    :accent
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokPaletteStyles;->indicatorColor(Landroid/content/res/Resources;Z)I
    move-result v0
    return v0

    :manual
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

.method public static resolveLikes(Landroid/content/Context;)I
    .locals 3

    if-eqz p0, :none
    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "fotok.accent.likes"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->elementColor(Landroid/content/Context;)I

    move-result p0

    return p0

    :none
    const/4 v0, 0x0
    return v0
.end method

.method public static resolveActions(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "actions"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "likes_comments"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method

.method public static resolveComments(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "comments"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method

.method public static resolveNavigation(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "navigation"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method

.method public static resolveProfile(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "profile"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method

.method public static resolveMessages(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "messages"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method

.method public static resolveLive(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "live"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method

.method public static resolveCreation(Landroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->color(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :none

    invoke-static {p0}, Ldev/fotok/bridge/FoTokAccent;->scope(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    const-string v2, "creation"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :selected

    :none
    const/4 v0, 0x0

    :selected
    return v0
.end method
