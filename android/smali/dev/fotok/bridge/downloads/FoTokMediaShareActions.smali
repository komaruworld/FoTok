.class public final Ldev/fotok/bridge/FoTokMediaShareActions;
.super Ljava/lang/Object;
.source "FoTokMediaShareActions.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsActionKey(Ljava/util/List;Ljava/lang/String;)Z
    .registers 5

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :action_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :missing

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LX/0IFn;

    invoke-interface {v1}, LX/0IFn;->key()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :action_loop

    const/4 v0, 0x1

    return v0

    :missing
    const/4 v0, 0x0

    return v0
.end method

.method public static restoreFilteredActions(LX/0IKP;LX/0ICw;)V
    .registers 9

    if-eqz p0, :done

    if-eqz p1, :done

    iget-object v0, p1, LX/0ICw;->LJFF:Ljava/util/List;

    if-eqz v0, :done

    iget-object v1, p0, LX/0IKP;->LJFF:Ljava/util/List;

    if-eqz v1, :done

    const/4 v2, 0x0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :source_loop
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :save_result

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LX/0IFn;

    invoke-interface {v4}, LX/0IFn;->key()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :source_loop

    const-string v6, "fotok_download_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :source_loop

    invoke-static {v1, v5}, Ldev/fotok/bridge/FoTokMediaShareActions;->containsActionKey(Ljava/util/List;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :source_loop

    if-nez v2, :copy_ready

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v1, v2

    :copy_ready
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v6, "FoTokShareActions"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :source_loop

    :save_result
    if-eqz v2, :done

    iput-object v1, p0, LX/0IKP;->LJFF:Ljava/util/List;

    :done
    return-void
.end method
