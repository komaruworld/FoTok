.class final Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation

.field static final COLUMNS:[Ljava/lang/String;

.field final accountUid:Ljava/lang/String;

.field final byteCount:J

.field final capturedAtMs:J

.field final clientMessageId:Ljava/lang/String;

.field final conversationId:Ljava/lang/String;

.field final deleted:Z

.field final localRelativePath:Ljava/lang/String;

.field final mediaKind:Ljava/lang/String;

.field final messageKey:Ljava/lang/String;

.field final messageType:I

.field final mimeType:Ljava/lang/String;

.field final payloadJson:Ljava/lang/String;

.field final preview:Ljava/lang/String;

.field final recalled:Z

.field final recalledAtMs:J

.field final remoteUrl:Ljava/lang/String;

.field final senderUid:Ljava/lang/String;

.field final sentAtMs:J

.field final serverMessageId:Ljava/lang/String;

.field final urls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.method static constructor <clinit>()V
    .registers 18

    .line 1999
    const-string v16, "mime_type"

    const-string v17, "byte_count"

    const-string v1, "account_uid"

    const-string v2, "conversation_id"

    const-string v3, "message_key"

    const-string v4, "server_message_id"

    const-string v5, "client_message_id"

    const-string v6, "sender_uid"

    const-string v7, "message_type"

    const-string v8, "sent_at_ms"

    const-string v9, "captured_at_ms"

    const-string v10, "recalled_at_ms"

    const-string v11, "payload_json"

    const-string v12, "preview"

    const-string v13, "media_kind"

    const-string v14, "remote_url"

    const-string v15, "local_relative_path"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->COLUMNS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;JZZ)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IJJJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JZZ)V"
        }
    .end annotation

    .line 2060
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2061
    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    .line 2062
    iput-object p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    .line 2063
    iput-object p3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    .line 2064
    iput-object p4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    .line 2065
    iput-object p5, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->clientMessageId:Ljava/lang/String;

    .line 2066
    iput-object p6, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->senderUid:Ljava/lang/String;

    .line 2067
    iput p7, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageType:I

    .line 2068
    iput-wide p8, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->sentAtMs:J

    .line 2069
    iput-wide p10, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->capturedAtMs:J

    .line 2070
    iput-wide p12, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalledAtMs:J

    .line 2071
    iput-object p14, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    .line 2072
    iput-object p15, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->preview:Ljava/lang/String;

    .line 2073
    move-object/from16 p1, p16

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    .line 2074
    move-object/from16 p1, p17

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    .line 2075
    move-object/from16 p1, p18

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    .line 2076
    move-object/from16 p1, p19

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    .line 2077
    move-object/from16 p1, p20

    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mimeType:Ljava/lang/String;

    .line 2078
    move-wide/from16 p1, p21

    iput-wide p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->byteCount:J

    .line 2079
    move/from16 p1, p23

    iput-boolean p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalled:Z

    .line 2080
    move/from16 p1, p24

    iput-boolean p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->deleted:Z

    .line 2081
    return-void
.end method

.method static from(Ljava/lang/Object;Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 30

    .line 2084
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "getUuid"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 2085
    const-string v2, "getSender"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->longValue(Ljava/lang/Object;)J
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$400(Ljava/lang/Object;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    .line 2086
    const-string v2, "getMsgType"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->intValue(Ljava/lang/Object;)I
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$200(Ljava/lang/Object;)I

    move-result v10

    .line 2087
    const-string v2, "getCreatedAt"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->longValue(Ljava/lang/Object;)J
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$400(Ljava/lang/Object;)J

    move-result-wide v11

    .line 2088
    const-string v2, "isRecalled"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->booleanValue(Ljava/lang/Object;)Z
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$600(Ljava/lang/Object;)Z

    move-result v26

    .line 2089
    const-string v2, "isDeleted"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->booleanValue(Ljava/lang/Object;)Z
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$600(Ljava/lang/Object;)Z

    move-result v27

    .line 2090
    const-string v2, "getContent"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 2091
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->parseObject(Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {v2}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$700(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 2092
    const-string v4, "getContentPB"

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v0, v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 2093
    invoke-static {v0}, Ldev/fotok/bridge/FoTokMessageJson;->toApiJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2094
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->parseObject(Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {v0}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$700(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 2095
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->mediaKindForMessageType(I)Ljava/lang/String;
    invoke-static {v10}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$800(I)Ljava/lang/String;

    move-result-object v6

    .line 2096
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_6e

    .line 2097
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->detectMediaKind(Lorg/json/JSONObject;Lorg/json/JSONObject;I)Ljava/lang/String;
    invoke-static {v3, v5, v10}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$900(Lorg/json/JSONObject;Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object v6

    .line 2099
    :cond_6e
    const-string v7, "sticker"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7b

    .line 2100
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->wireStickerUrls(Ljava/lang/Object;)Ljava/util/List;
    invoke-static {v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1000(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    goto :goto_7f

    :cond_7b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v13

    .line 2101
    :goto_7f
    nop

    .line 2102
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v14, 0x0

    if-eqz v7, :cond_99

    .line 2103
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_92

    .line 2104
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->binaryStickerUrl(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1100(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_9b

    :cond_92
    invoke-interface {v13, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_9b

    .line 2102
    :cond_99
    const-string v7, ""

    .line 2106
    :goto_9b
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrls(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/util/List;
    invoke-static {v3, v5, v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1200(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    .line 2107
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_a3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_b6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v14, v16

    check-cast v14, Ljava/lang/String;

    .line 2108
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V
    invoke-static {v15, v14}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1300(Ljava/util/List;Ljava/lang/String;)V

    .line 2109
    const/4 v14, 0x0

    goto :goto_a3

    .line 2110
    :cond_b6
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V
    invoke-static {v2, v15}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1400(Ljava/lang/String;Ljava/util/List;)V

    .line 2111
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->collectUrlsFromText(Ljava/lang/String;Ljava/util/List;)V
    invoke-static {v0, v15}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1400(Ljava/lang/String;Ljava/util/List;)V

    .line 2113
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c3

    .line 2114
    goto :goto_d4

    .line 2115
    :cond_c3
    const-string v0, "video"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d0

    .line 2116
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->preferredVideoRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;
    invoke-static {v3, v5, v4, v15}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1500(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    goto :goto_d4

    .line 2118
    :cond_d0
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->preferredRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    invoke-static {v3, v5, v6, v15}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1600(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    .line 2120
    :goto_d4
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->prioritizeUrl(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    invoke-static {v15, v7}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1700(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 2121
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->preview(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v3, v6, v10}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1800(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v18

    .line 2122
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 2124
    :try_start_e0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 2125
    const-string v3, "schema"

    const-string v4, "fotok.deleted_message.snapshot.v1"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2126
    const-string v3, "captured_at_ms"

    invoke-virtual {v2, v3, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 2127
    const-string v3, "message"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2128
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 2129
    const-string v4, "kind"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_106

    sget-object v5, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_107

    :cond_106
    move-object v5, v6

    :goto_107
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2130
    const-string v4, "urls"

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2131
    const-string v4, "local_cached"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 2132
    const-string v4, "media"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2133
    new-instance v3, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v4, v1, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->accountUid:Ljava/lang/String;

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->conversationId:Ljava/lang/String;

    move-object/from16 v19, v6

    iget-object v6, v1, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->messageKey:Ljava/lang/String;

    iget-object v1, v1, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;->serverMessageId:Ljava/lang/String;

    .line 2144
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v15, 0x0

    const/16 v22, 0x0

    move-object/from16 v21, v0

    move-object/from16 v20, v7

    move-object v7, v1

    invoke-direct/range {v3 .. v27}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;JZZ)V
    :try_end_13f
    .catch Lorg/json/JSONException; {:try_start_e0 .. :try_end_13f} :catch_140

    .line 2133
    return-object v3

    .line 2154
    :catch_140
    move-exception v0

    .line 2155
    const/4 v0, 0x0

    return-object v0
.end method

.method static fromCursor(Landroid/database/Cursor;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 32

    .line 2160
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 2161
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 2162
    const/4 v2, 0x2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2163
    const/4 v2, 0x3

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2164
    const/4 v2, 0x4

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 2165
    const/4 v2, 0x5

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 2166
    const/4 v2, 0x6

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 2167
    const/4 v2, 0x7

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 2168
    const/16 v2, 0x8

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 2169
    const/16 v2, 0x9

    invoke-interface {v0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_3b

    const-wide/16 v17, 0x0

    goto :goto_3f

    :cond_3b
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    .line 2170
    :goto_3f
    const/16 v2, 0xa

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2171
    const/16 v14, 0xb

    invoke-interface {v0, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 2172
    const/16 v1, 0xc

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2173
    const/16 v15, 0xd

    invoke-interface {v0, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 2174
    move-object/from16 v16, v3

    const/16 v3, 0xe

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 2175
    move-object/from16 v22, v3

    const/16 v3, 0xf

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 2176
    move-object/from16 v23, v3

    const/16 v3, 0x10

    invoke-interface {v0, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v24

    if-eqz v24, :cond_74

    const-wide/16 v24, 0x0

    goto :goto_78

    :cond_74
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v24

    .line 2177
    :goto_78
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2178
    new-instance v26, Lorg/json/JSONObject;

    invoke-direct/range {v26 .. v26}, Lorg/json/JSONObject;-><init>()V

    .line 2180
    move-object/from16 v27, v4

    :try_start_84
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2181
    const-string v4, "message"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 2182
    if-eqz v4, :cond_93

    .line 2183
    move-object/from16 v26, v4

    .line 2185
    :cond_93
    const-string v4, "media"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2186
    if-nez v0, :cond_9d

    const/4 v0, 0x0

    goto :goto_a3

    :cond_9d
    const-string v4, "urls"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_a3
    .catchall {:try_start_84 .. :try_end_a3} :catchall_c9

    .line 2187
    :goto_a3
    if-eqz v0, :cond_c4

    .line 2188
    const/4 v4, 0x0

    :goto_a6
    move-object/from16 v19, v2

    :try_start_a8
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v4, v2, :cond_c6

    .line 2189
    const-string v2, ""

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2190
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v28

    if-lez v28, :cond_bd

    .line 2191
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_bd
    .catchall {:try_start_a8 .. :try_end_bd} :catchall_c2

    .line 2188
    :cond_bd
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v19

    goto :goto_a6

    .line 2195
    :catchall_c2
    move-exception v0

    goto :goto_cc

    .line 2187
    :cond_c4
    move-object/from16 v19, v2

    .line 2197
    :cond_c6
    move-object/from16 v0, v26

    goto :goto_ce

    .line 2195
    :catchall_c9
    move-exception v0

    move-object/from16 v19, v2

    :goto_cc
    move-object/from16 v0, v26

    .line 2198
    :goto_ce
    nop

    .line 2199
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->mediaKindForMessageType(I)Ljava/lang/String;
    invoke-static {v9}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$800(I)Ljava/lang/String;

    move-result-object v2

    .line 2200
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_da

    .line 2201
    goto :goto_db

    .line 2200
    :cond_da
    move-object v2, v1

    .line 2203
    :goto_db
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ee

    .line 2204
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->preview(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v4, v2, v9}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1800(Lorg/json/JSONObject;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    .line 2206
    :cond_ee
    const-string v4, "video"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_121

    .line 2207
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const/4 v15, 0x0

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->preferredVideoRemoteUrl(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;
    invoke-static {v4, v0, v15, v3}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1500(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/Object;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 2209
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_107

    move-object v0, v15

    .line 2210
    :cond_107
    const-string v4, "sticker"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_119

    .line 2211
    nop

    .line 2212
    nop

    .line 2213
    move-object/from16 v21, v15

    move-object/from16 v22, v21

    const-wide/16 v23, 0x0

    move-object v15, v0

    goto :goto_127

    .line 2210
    :cond_119
    move-object v15, v0

    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-wide/from16 v23, v24

    goto :goto_127

    .line 2206
    :cond_121
    move-object/from16 v21, v22

    move-object/from16 v22, v23

    move-wide/from16 v23, v24

    .line 2216
    :goto_127
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->prioritizeUrl(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    invoke-static {v3, v15}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1700(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    .line 2217
    move-object/from16 v3, v16

    move-object/from16 v16, v19

    move-object/from16 v19, v15

    move-wide/from16 v29, v17

    move-object/from16 v18, v2

    move-object/from16 v17, v14

    move-wide/from16 v14, v29

    new-instance v2, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v4, v27

    invoke-direct/range {v2 .. v26}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;JZZ)V

    return-object v2
.end method

.method cacheKey()Ljava/lang/String;
    .registers 4

    .line 2259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method canOpen()Z
    .registers 2

    .line 2281
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_18

    :cond_c
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    .line 2282
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 2281
    :goto_1b
    return v0
.end method

.method identity()Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;
    .registers 6

    .line 2263
    new-instance v0, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Ldev/fotok/bridge/FoTokDeletedMessages$MessageIdentity;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method shouldCacheMedia(Landroid/content/Context;)Z
    .registers 6

    .line 2267
    iget-object v0, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 2268
    return v1

    .line 2270
    :cond_a
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    invoke-static {p1}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1900(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 2271
    const-string v0, "sticker"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_20

    .line 2272
    const-string v0, "fotok.deleted.cache_stickers"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    .line 2274
    :cond_20
    const-string v0, "voice"

    iget-object v3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 2275
    const-string v0, "fotok.deleted.cache_voice"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    .line 2277
    :cond_31
    return v1
.end method

.method toValues()Landroid/content/ContentValues;
    .registers 4

    .line 2241
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2242
    const-string v1, "account_uid"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2243
    const-string v1, "conversation_id"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2244
    const-string v1, "message_key"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2245
    const-string v1, "server_message_id"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2246
    const-string v1, "client_message_id"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->clientMessageId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2247
    const-string v1, "sender_uid"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->senderUid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2248
    iget v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "message_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2249
    iget-wide v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->sentAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "sent_at_ms"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 2250
    iget-wide v1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->capturedAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "captured_at_ms"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 2251
    const-string v1, "payload_json"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2252
    const-string v1, "preview"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->preview:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2253
    const-string v1, "media_kind"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2254
    const-string v1, "remote_url"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2255
    return-object v0
.end method

.method withCachedMedia(Ljava/lang/String;Ljava/lang/String;J)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 31

    .line 2286
    move-object/from16 v0, p0

    new-instance v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v2, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v3, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object v4, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    iget-object v5, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    iget-object v6, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->clientMessageId:Ljava/lang/String;

    iget-object v7, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->senderUid:Ljava/lang/String;

    iget v8, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageType:I

    iget-wide v9, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->sentAtMs:J

    iget-wide v11, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->capturedAtMs:J

    iget-wide v13, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalledAtMs:J

    iget-object v15, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    move-object/from16 v16, v1

    iget-object v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->preview:Ljava/lang/String;

    move-object/from16 v17, v1

    iget-object v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    move-object/from16 v18, v1

    iget-object v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    move-object/from16 v19, v1

    iget-object v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    move-object/from16 v20, v1

    iget-boolean v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalled:Z

    move/from16 v24, v1

    iget-boolean v1, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->deleted:Z

    move-object/from16 v21, p2

    move-wide/from16 v22, p3

    move/from16 v25, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, p1

    invoke-direct/range {v1 .. v25}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;JZZ)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method withRemoteMedia(Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;)Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;
    .registers 34

    .line 2310
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "media"

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2311
    iget-object v4, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V
    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1300(Ljava/util/List;Ljava/lang/String;)V

    .line 2312
    iget-object v4, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2313
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V
    invoke-static {v3, v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1300(Ljava/util/List;Ljava/lang/String;)V

    .line 2314
    goto :goto_16

    .line 2315
    :cond_26
    iget-object v4, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2316
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->addUniqueUrl(Ljava/util/List;Ljava/lang/String;)V
    invoke-static {v3, v5}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$1300(Ljava/util/List;Ljava/lang/String;)V

    .line 2317
    goto :goto_2c

    .line 2318
    :cond_3c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_43

    .line 2319
    return-object v1

    .line 2322
    :cond_43
    iget-object v4, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    if-eqz v4, :cond_54

    iget-object v4, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_54

    .line 2323
    iget-object v0, v0, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    move-object/from16 v20, v0

    goto :goto_58

    .line 2324
    :cond_54
    iget-object v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    move-object/from16 v20, v0

    .line 2325
    :goto_58
    iget-object v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->urls:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 2326
    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static/range {v20 .. v20}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v4, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->remoteUrl:Ljava/lang/String;

    # invokes: Ldev/fotok/bridge/FoTokDeletedMessages;->stringValue(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v4}, Ldev/fotok/bridge/FoTokDeletedMessages;->access$300(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 2327
    return-object v1

    .line 2329
    :cond_71
    iget-object v4, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    .line 2331
    :try_start_73
    new-instance v0, Lorg/json/JSONObject;

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->payloadJson:Ljava/lang/String;

    invoke-direct {v0, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2332
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 2333
    if-nez v5, :cond_88

    .line 2334
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 2335
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2337
    :cond_88
    const-string v2, "kind"

    iget-object v6, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    invoke-virtual {v5, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2338
    const-string v2, "urls"

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2339
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_9d
    .catch Lorg/json/JSONException; {:try_start_73 .. :try_end_9d} :catch_a0

    .line 2342
    move-object/from16 v17, v4

    goto :goto_a3

    .line 2340
    :catch_a0
    move-exception v0

    move-object/from16 v17, v4

    .line 2343
    :goto_a3
    move-object/from16 v21, v3

    new-instance v3, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;

    iget-object v4, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->accountUid:Ljava/lang/String;

    iget-object v5, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->conversationId:Ljava/lang/String;

    iget-object v6, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageKey:Ljava/lang/String;

    iget-object v7, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->serverMessageId:Ljava/lang/String;

    iget-object v8, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->clientMessageId:Ljava/lang/String;

    iget-object v9, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->senderUid:Ljava/lang/String;

    iget v10, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->messageType:I

    iget-wide v11, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->sentAtMs:J

    iget-wide v13, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->capturedAtMs:J

    move-object/from16 p1, v3

    iget-wide v2, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalledAtMs:J

    iget-object v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->preview:Ljava/lang/String;

    iget-object v15, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mediaKind:Ljava/lang/String;

    move-object/from16 v18, v0

    iget-object v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->localRelativePath:Ljava/lang/String;

    move-object/from16 v22, v0

    iget-object v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->mimeType:Ljava/lang/String;

    move-wide/from16 v23, v2

    iget-wide v2, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->byteCount:J

    move-object/from16 v16, v0

    iget-boolean v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->recalled:Z

    move/from16 v26, v0

    iget-boolean v0, v1, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;->deleted:Z

    move/from16 v27, v0

    move-object/from16 v19, v15

    move-wide/from16 v28, v2

    move-object/from16 v3, p1

    move-wide/from16 v30, v23

    move-object/from16 v23, v16

    move-wide/from16 v24, v28

    move-wide/from16 v15, v30

    invoke-direct/range {v3 .. v27}, Ldev/fotok/bridge/FoTokDeletedMessages$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;JZZ)V

    return-object v3
.end method
