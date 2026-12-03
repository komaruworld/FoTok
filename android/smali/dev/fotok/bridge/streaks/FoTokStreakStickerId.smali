.class public final Ldev/fotok/bridge/FoTokStreakStickerId;
.super Ljava/lang/Object;
.source "FoTokStreakStickerId.java"

.implements Landroid/text/TextWatcher;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :context_available

    const/4 p1, 0x0

    goto :store_context

    :context_available
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :store_context
    iput-object p1, p0, Ldev/fotok/bridge/FoTokStreakStickerId;->context:Landroid/content/Context;

    return-void
.end method

.method public static displayValue(Landroid/content/SharedPreferences;)Ljava/lang/String;
    .registers 8

    const-string v0, "44538806787"

    if-eqz p0, :use_default

    :try_start
    const-string v1, "fotok.autostreak.sticker_id"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :use_default

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :use_default
    :try_end
    .catchall {:try_start .. :try_end} :invalid_value

    return-object v1

    :invalid_value
    move-exception v1

    :use_default
    return-object v0
.end method

.method public static resolve(Landroid/content/SharedPreferences;)J
    .registers 3

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokStreakStickerId;->displayValue(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end
    .catchall {:try_start .. :try_end} :use_default

    return-wide v0

    :use_default
    move-exception v0

    const-wide v0, 0xa5eb84203L

    return-wide v0
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokStreakStickerId;->context:Landroid/content/Context;

    if-eqz v0, :done

    if-nez p1, :read_value

    const-string p1, ""

    goto :open_preferences

    :read_value
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :open_preferences
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "fotok.autostreak.sticker_id"

    if-eqz v1, :save_value

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    goto :apply

    :save_value
    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :apply
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
