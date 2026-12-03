.class final Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MessageIdentity"
.end annotation

.field final accountUid:Ljava/lang/String;

.field final conversationId:Ljava/lang/String;

.field final messageKey:Ljava/lang/String;

.field final serverMessageId:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1966
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1967
    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    .line 1968
    iput-object p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->conversationId:Ljava/lang/String;

    .line 1969
    iput-object p3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->messageKey:Ljava/lang/String;

    .line 1970
    iput-object p4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->serverMessageId:Ljava/lang/String;

    .line 1971
    return-void
.end method

.method static from(Ljava/lang/Object;Ljava/lang/String;)Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;
    .registers 8

    .line 1974
    const/4 v0, 0x0

    if-eqz p0, :cond_57

    if-nez p1, :cond_6

    goto :goto_57

    .line 1977
    :cond_6
    const-string v1, "getConversationType"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->intValue(Ljava/lang/Object;)I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$200(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_14

    .line 1978
    return-object v0

    .line 1980
    :cond_14
    const-string v1, "getConversationId"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1981
    const-string v2, "getMsgId"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->longValue(Ljava/lang/Object;)J
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$400(Ljava/lang/Object;)J

    move-result-wide v2

    .line 1982
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_33

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    goto :goto_35

    :cond_33
    const-string v2, ""

    .line 1983
    :goto_35
    const-string v3, "getUuid"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1984
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->messageKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$500(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1985
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_56

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_50

    goto :goto_56

    .line 1988
    :cond_50
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    invoke-direct {v0, p1, v1, p0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 1986
    :cond_56
    :goto_56
    return-object v0

    .line 1975
    :cond_57
    :goto_57
    return-object v0
.end method

.method cacheKey()Ljava/lang/String;
    .registers 4

    .line 1993
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->conversationId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->messageKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
