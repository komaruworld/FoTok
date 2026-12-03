.class public final Ldev/fotok/bridge/FoTokRegionTextWatcher;
.super Ljava/lang/Object;
.source "FoTokRegionTextWatcher.java"

.implements Landroid/text/TextWatcher;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    if-nez p1, :cond_7

    const/4 p1, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_b
    iput-object p1, p0, Ldev/fotok/bridge/FoTokRegionTextWatcher;->context:Landroid/content/Context;

    .line 13
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5

    .line 25
    if-nez p1, :cond_5

    const-string p1, "UA"

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 26
    :goto_9
    invoke-static {p1}, Ldev/fotok/bridge/FoTokRegion;->setRegion(Ljava/lang/String;)V

    .line 27
    iget-object v0, p0, Ldev/fotok/bridge/FoTokRegionTextWatcher;->context:Landroid/content/Context;

    if-nez v0, :cond_11

    return-void

    .line 28
    :cond_11
    iget-object v0, p0, Ldev/fotok/bridge/FoTokRegionTextWatcher;->context:Landroid/content/Context;

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 29
    const-string v1, "fotok.region"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 30
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 31
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 17
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 21
    return-void
.end method
