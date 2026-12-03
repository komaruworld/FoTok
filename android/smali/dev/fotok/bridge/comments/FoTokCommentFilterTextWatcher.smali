.class public final Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;
.super Ljava/lang/Object;
.source "FoTokCommentFilterTextWatcher.java"

.implements Landroid/text/TextWatcher;

.field private final context:Landroid/content/Context;

.field private final key:Ljava/lang/String;

.field private final numeric:Z

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 4

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    if-nez p1, :cond_7

    const/4 p1, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_b
    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->context:Landroid/content/Context;

    .line 15
    iput-object p2, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->key:Ljava/lang/String;

    .line 16
    iput-boolean p3, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->numeric:Z

    .line 17
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5

    .line 27
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->context:Landroid/content/Context;

    if-eqz v0, :cond_41

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->key:Ljava/lang/String;

    if-nez v0, :cond_9

    goto :goto_41

    .line 30
    :cond_9
    if-nez p1, :cond_e

    const-string p1, ""

    goto :goto_16

    :cond_e
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 31
    :goto_16
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->context:Landroid/content/Context;

    .line 32
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 33
    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->numeric:Z

    if-eqz v1, :cond_38

    .line 34
    nop

    .line 36
    :try_start_28
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_31

    .line 39
    goto :goto_32

    .line 37
    :catchall_31
    move-exception p1

    .line 40
    :goto_32
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->key:Ljava/lang/String;

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 41
    goto :goto_3d

    .line 42
    :cond_38
    iget-object v1, p0, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;->key:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 44
    :goto_3d
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 45
    return-void

    .line 28
    :cond_41
    :goto_41
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 20
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 23
    return-void
.end method
