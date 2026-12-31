.class public final Ldev/fotok/bridge/FoTokMessageJson;
.super Ljava/lang/Object;
.source "FoTokMessageJson.java"

.field private static volatile lastMessage:Ljava/lang/Object;

.field private static final mediaInfoByMessage:Ljava/util/Map;

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoByMessage:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static author(Lcom/ss/android/ugc/aweme/profile/model/User;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/profile/model/User;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sec_uid"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/profile/model/User;->getSecUid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "username"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/profile/model/User;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "nickname"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/profile/model/User;->getNickname()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static commentContent(Lcom/ss/android/ugc/aweme/comment/model/Comment;)Lorg/json/JSONObject;
    .registers 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getStickerStruct()Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getImageList()Ljava/util/List;

    move-result-object v2

    if-eqz v1, :check_images

    const-string v3, "sticker"

    goto :type_ready

    :check_images
    if-eqz v2, :text_type

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :text_type

    const-string v3, "images"

    goto :type_ready

    :text_type
    const-string v3, "text"

    :type_ready
    const-string v4, "type"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sticker"

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMessageJson;->sticker(Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "images"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->images(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    return-object v0
.end method

.method private static commentToJson(Lcom/ss/android/ugc/aweme/comment/model/Comment;)Ljava/lang/String;
    .registers 9

    if-eqz p0, :failure

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "schema"

    const-string v2, "fotok.comment.v1"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type"

    const-string v2, "comment"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getCid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "video_id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getAwemeId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "text"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "created_at_seconds"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getCreateTime()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "author"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getUser()Lcom/ss/android/ugc/aweme/profile/model/User;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->author(Lcom/ss/android/ugc/aweme/profile/model/User;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "likes"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getDiggCount()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "replies"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getReplyCount()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "reply_total"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getReplyCommentTotal()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "stats"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "liked"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->isUserDigged()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "author_liked"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->isAuthorDigged()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "pinned"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->isAuthorPin()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "status_code"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getStatus()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "viewer_state"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "reply_to"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->replyTo(Lcom/ss/android/ugc/aweme/comment/model/Comment;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "content"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->commentContent(Lcom/ss/android/ugc/aweme/comment/model/Comment;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "data"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokJsonText;->pretty(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception p0

    const-string v0, "FoTokMessageJson"

    const-string v1, "comment JSON failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :failure
    const/4 p0, 0x0

    return-object p0
.end method

.method private static images(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 8

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :done

    :try_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :loop
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :done

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;

    if-eqz v2, :loop

    check-cast v1, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "width"

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getWidth()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "height"

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "source_code"

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getSource()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "origin"

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getOriginUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->urlModel(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "crop"

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/comment/model/CommentImageStruct;->getCropUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v1

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMessageJson;->urlModel(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception p0

    :done
    return-object v0
.end method

.method private static contentPb(Lokio/ByteString;)Ljava/lang/Object;
    .registers 6

    if-eqz p0, :null_value

    :try_start
    invoke-virtual {p0}, Lokio/ByteString;->size()I

    move-result v0

    if-lez v0, :null_value

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "encoding"

    const-string v3, "base64"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "size_bytes"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "data"

    invoke-virtual {p0}, Lokio/ByteString;->toByteArray()[B

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v1

    :catchall
    move-exception p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static decodeTemplate(Lokio/ByteString;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    :try_start
    invoke-virtual {p0}, Lokio/ByteString;->size()I

    move-result v0

    if-lez v0, :null_value

    const-string v0, "X.1I3c"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "ADAPTER"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/squareup/wire/ProtoAdapter;

    invoke-virtual {v0, p0}, Lcom/squareup/wire/ProtoAdapter;->decode(Lokio/ByteString;)Ljava/lang/Object;

    move-result-object p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception p0

    :null_value
    const/4 p0, 0x0

    return-object p0
.end method

.method private static enumInfo(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    if-eqz p0, :null_value

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "name"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "value"

    instance-of v2, p0, Lcom/squareup/wire/WireEnum;

    if-eqz v2, :missing_value

    check-cast p0, Lcom/squareup/wire/WireEnum;

    invoke-interface {p0}, Lcom/squareup/wire/WireEnum;->getValue()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :done

    :missing_value
    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-object v0

    :catchall
    move-exception p0

    return-object v0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static mediaInfo(Lcom/bytedance/im/core/proto/MediaInfo;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "id"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaInfo;->id:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaInfo;->type:LX/1ILZ;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "decrypt_key"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaInfo;->decrypt_key:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "url_info_list"

    iget-object p0, p0, Lcom/bytedance/im/core/proto/MediaInfo;->url_info_list:Ljava/util/List;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->mediaUrlInfoList(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    return-object v0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static mediaInfoFromAttachment(LX/1DcO;)Lorg/json/JSONObject;
    .registers 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "id"

    invoke-virtual {p0}, LX/1DcO;->getResourceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type"

    iget-object v2, p0, LX/1DcO;->mediaType:LX/1ILZ;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "decrypt_key"

    invoke-virtual {p0}, LX/1DcO;->getSecretKey()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "url_info_list"

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    return-object v0
.end method

.method private static mediaInfoFromAttachments(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 10

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :done

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    :try_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :done

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, LX/1DcO;

    if-eqz v5, :next

    check-cast v4, LX/1DcO;

    invoke-virtual {v4}, LX/1DcO;->getResourceId()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :unique_key

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :key_ready

    :unique_key
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "attachment:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :key_ready
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    if-nez v6, :append_variant

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoFromAttachment(LX/1DcO;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :append_variant
    iget-object v5, v4, LX/1DcO;->mediaUrlStruct:Lcom/bytedance/im/core/proto/MediaURLStruct;

    if-eqz v5, :next

    const-string v7, "url_info_list"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :next

    invoke-static {v5}, Ldev/fotok/bridge/FoTokMessageJson;->mediaUrlInfo(Lcom/bytedance/im/core/proto/MediaURLStruct;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :next
    add-int/lit8 v3, v3, 0x1

    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-object v0

    :catchall
    move-exception p0

    return-object v0
.end method

.method private static mediaInfoList(LX/0BVO;)Lorg/json/JSONArray;
    .registers 3

    :try_start
    sget-object v0, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoByMessage:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :fallback

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoProtoList(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0

    :fallback
    invoke-virtual {p0}, LX/0BVO;->getAttachments()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoFromAttachments(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception p0

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static mediaInfoProtoList(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 5

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :done

    :try_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/bytedance/im/core/proto/MediaInfo;

    if-eqz v3, :loop

    check-cast v2, Lcom/bytedance/im/core/proto/MediaInfo;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfo(Lcom/bytedance/im/core/proto/MediaInfo;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-object v0

    :catchall
    move-exception p0

    return-object v0
.end method

.method private static mediaUrlInfo(Lcom/bytedance/im/core/proto/MediaURLStruct;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "display_type"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->display_type:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "url_list"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->url_list:Ljava/util/List;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->jsonArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "video_model"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->video_model:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "width"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->width:Ljava/lang/Integer;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "height"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->height:Ljava/lang/Integer;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "duration"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->duration:Ljava/lang/Long;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "size"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->size:Ljava/lang/Long;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "name"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->name:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "codec"

    iget-object p0, p0, Lcom/bytedance/im/core/proto/MediaURLStruct;->codec:Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    return-object v0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static mediaUrlInfoList(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 5

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :done

    :try_start
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/bytedance/im/core/proto/MediaURLStruct;

    if-eqz v3, :loop

    check-cast v2, Lcom/bytedance/im/core/proto/MediaURLStruct;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->mediaUrlInfo(Lcom/bytedance/im/core/proto/MediaURLStruct;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-object v0

    :catchall
    move-exception p0

    return-object v0
.end method

.method private static publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception p0

    :null_value
    const/4 p0, 0x0

    return-object p0
.end method

.method private static referenceInfo(Lcom/bytedance/im/core/proto/ReferenceInfo;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "referenced_message_id"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->referenced_message_id:Ljava/lang/Long;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sender"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->sender:Ljava/lang/Long;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "ref_message_type"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->ref_message_type:Ljava/lang/Long;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "referenced_message_status"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->referenced_message_status:LX/0CXw;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "referenced_message_scene"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->referenced_message_scene:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "hint"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->hint:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "fallback_text"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->fallback_text:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "root_message_id"

    iget-object v2, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->root_message_id:Ljava/lang/Long;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "root_message_conv_index"

    iget-object p0, p0, Lcom/bytedance/im/core/proto/ReferenceInfo;->root_message_conv_index:Ljava/lang/Long;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    return-object v0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static wireImage(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    if-eqz p0, :null_value

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "image_id"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v1, "id"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "image_id"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "display_name"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "url_list"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    instance-of v5, v2, Ljava/util/List;

    if-eqz v5, :urls_ready

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->jsonArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :urls_ready

    const/4 v5, 0x0

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :urls_ready
    const-string v1, "url"

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "urls"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "resolution"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v1, "width"

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "height"

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "decrypt_key"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "fallback_icon_type"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->enumInfo(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    return-object v0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static wireUser(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v1, "user_id"

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v1, "id"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "nickname"

    const-string v2, "nick_name"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "avatar"

    const-string v2, "avatar_thumb"

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->wireImage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    return-object v0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method public static stickerUrlModel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .registers 2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->templateStickerUrlModel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v0

    if-nez v0, :done

    # Stickers sent from the chat sticker panel are GIF messages with JSON content.
    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->gifStickerUrlModel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v0

    :done
    return-object v0
.end method

.method private static templateStickerUrlModel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .registers 5

    const/4 v0, 0x0

    instance-of v1, p0, LX/0BVO;

    if-eqz v1, :done

    :try_start
    check-cast p0, LX/0BVO;

    invoke-virtual {p0}, LX/0BVO;->getContentPB()Lokio/ByteString;

    move-result-object v1

    if-eqz v1, :done

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMessageJson;->decodeTemplate(Lokio/ByteString;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "sticker_card"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "sticker"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "url_list"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :done

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :done

    const-string v3, "decrypt_key"

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ldev/fotok/bridge/FoTokMessageJson;->withUrlKey(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v0, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;-><init>()V

    invoke-virtual {v0, v2}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUrlList(Ljava/util/List;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-object v0

    :catchall
    const/4 v0, 0x0

    return-object v0
.end method

# Encrypted chat stickers keep their key next to the URLs; TikTok's image
# pipeline expects it appended after "%%secretKey=".
.method private static withUrlKey(Ljava/util/List;Ljava/lang/Object;)Ljava/util/List;
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :plain_urls

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :plain_urls

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :next_url
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "%%secretKey="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :next_url

    :plain_urls
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :done
    return-object v0
.end method

.method private static gifStickerUrlModel(Ljava/lang/Object;)Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .registers 6

    const/4 v0, 0x0

    instance-of v1, p0, LX/0BVO;

    if-eqz v1, :done

    :try_start
    check-cast p0, LX/0BVO;

    const-class v1, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;

    invoke-static {p0, v1}, Lcom/ss/android/ugc/aweme/im/message/content/adapter/BaseContentParserKt;->getOrParseJsonContent(LX/0BVO;Ljava/lang/Class;)Lcom/ss/android/ugc/aweme/im/message/content/BaseContent;

    move-result-object v1

    instance-of v2, v1, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;

    if-eqz v2, :done

    check-cast v1, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->getUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    if-eqz v3, :static_urls

    invoke-virtual {v3}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUrlList()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :static_urls

    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :static_urls
    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->getStaticUrl()Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    move-result-object v3

    if-eqz v3, :urls_ready

    invoke-virtual {v3}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUrlList()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :urls_ready

    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :urls_ready
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :done

    new-instance v0, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;-><init>()V

    invoke-virtual {v0, v2}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUrlList(Ljava/util/List;)V

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/im/message/content/GifContent;->getStickerId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUri(Ljava/lang/String;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-object v0

    :catchall
    const/4 v0, 0x0

    return-object v0
.end method

.method private static stickerPayload(Lokio/ByteString;)Ljava/lang/Object;
    .registers 6

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->decodeTemplate(Lokio/ByteString;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "sticker_card"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :null_value

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start
    const-string v2, "type"

    const-string v3, "sticker"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "sticker"

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "image_id"

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "sticker_id"

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sticker"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->wireImage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "fallback"

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "placeholder"

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->wireImage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "business_type"

    const-string v3, "sticker_biz_type"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "creator"

    const-string v3, "sticker_creator_user_info"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->wireUser(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "scene"

    const-string v3, "sticker_scene"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->enumInfo(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "variant"

    const-string v3, "sticker_variant"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->enumInfo(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "tenor_id"

    const-string v3, "tenor_info"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "tenor_id"

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "blocked_actions"

    const-string v3, "block_actions"

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokMessageJson;->publicFieldValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Ljava/util/List;

    if-eqz v3, :empty_actions

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMessageJson;->jsonArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    goto :actions_ready

    :empty_actions
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :actions_ready
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v1

    :catchall
    move-exception p0

    return-object v1

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static imToJson(LX/0BVO;)Ljava/lang/String;
    .registers 11

    if-eqz p0, :failure

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "schema"

    const-string v2, "fotok.im_message.v1"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type"

    const-string v2, "im_message"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "id"

    invoke-virtual {p0}, LX/0BVO;->getUuid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "server_id"

    invoke-virtual {p0}, LX/0BVO;->getMsgId()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "id"

    invoke-virtual {p0}, LX/0BVO;->getConversationId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "short_id"

    invoke-virtual {p0}, LX/0BVO;->getConversationShortId()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "type_code"

    invoke-virtual {p0}, LX/0BVO;->getConversationType()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "conversation"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "id"

    invoke-virtual {p0}, LX/0BVO;->getSender()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sec_uid"

    invoke-virtual {p0}, LX/0BVO;->getSecSender()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sender"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "created_at_ms"

    invoke-virtual {p0}, LX/0BVO;->getCreatedAt()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "message_type_code"

    invoke-virtual {p0}, LX/0BVO;->getMsgType()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "content"

    invoke-virtual {p0}, LX/0BVO;->getContent()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->jsonValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "content_pb"

    invoke-virtual {p0}, LX/0BVO;->getContentPB()Lokio/ByteString;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->contentPb(Lokio/ByteString;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "payload"

    invoke-virtual {p0}, LX/0BVO;->getContentPB()Lokio/ByteString;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->stickerPayload(Lokio/ByteString;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "local_code"

    invoke-virtual {p0}, LX/0BVO;->getMsgStatus()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "server_code"

    invoke-virtual {p0}, LX/0BVO;->getSvrStatus()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "read_code"

    invoke-virtual {p0}, LX/0BVO;->getReadStatus()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "deleted"

    invoke-virtual {p0}, LX/0BVO;->isDeleted()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "recalled"

    invoke-virtual {p0}, LX/0BVO;->isRecalled()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "sent_by_server"

    invoke-virtual {p0}, LX/0BVO;->isSentByServer()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "success"

    invoke-virtual {p0}, LX/0BVO;->isSuccessStatus()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v3, "status"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "reply_to_message_id"

    invoke-virtual {p0}, LX/0BVO;->getRefMsgId()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "reference_info"

    invoke-virtual {p0}, LX/0BVO;->getReferenceInfo()Lcom/bytedance/im/core/proto/ReferenceInfo;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->referenceInfo(Lcom/bytedance/im/core/proto/ReferenceInfo;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "index"

    invoke-virtual {p0}, LX/0BVO;->getIndex()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v2, p0}, Ldev/fotok/bridge/FoTokTikTokApi;->appendConversationIndex(Lorg/json/JSONObject;LX/0BVO;)V

    const-string v3, "order"

    invoke-virtual {p0}, LX/0BVO;->getOrderIndex()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "previous"

    invoke-virtual {p0}, LX/0BVO;->getPrevIndex()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "indexes"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "scene"

    invoke-virtual {p0}, LX/0BVO;->getScene()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "source"

    invoke-virtual {p0}, LX/0BVO;->getSource()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "app_id"

    invoke-virtual {p0}, LX/0BVO;->getSourceAppId()Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "region"

    invoke-virtual {p0}, LX/0BVO;->getSourceVregion()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "origin"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "remote"

    invoke-virtual {p0}, LX/0BVO;->getExt()Ljava/util/Map;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->jsonObject(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "local"

    invoke-virtual {p0}, LX/0BVO;->getLocalExt()Ljava/util/Map;

    move-result-object v4

    invoke-static {v4}, Ldev/fotok/bridge/FoTokMessageJson;->jsonObject(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "extensions"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "mentions"

    invoke-virtual {p0}, LX/0BVO;->getMentionIds()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->jsonArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "media_info_list"

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoList(LX/0BVO;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "attachments"

    invoke-virtual {p0}, LX/0BVO;->getAttachments()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->jsonArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "data"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokJsonText;->pretty(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object p0

    :catchall
    move-exception p0

    const-string v0, "FoTokMessageJson"

    const-string v1, "IM JSON failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :failure
    const/4 p0, 0x0

    return-object p0
.end method

.method private static jsonArray(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 2

    if-eqz p0, :empty

    :try_start
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    :empty
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static jsonObject(Ljava/util/Map;)Lorg/json/JSONObject;
    .registers 2

    if-eqz p0, :empty

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    :empty
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static jsonValue(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    if-eqz p0, :null_value

    :try_start
    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, p0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v0

    return-object p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static nullable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    if-nez p0, :done

    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :done
    return-object p0
.end method

.method private static nullableString(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    if-eqz p0, :null_value

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static replyTo(Lcom/ss/android/ugc/aweme/comment/model/Comment;)Ljava/lang/Object;
    .registers 7

    :try_start
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getRootCommentId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getReplyToReplyCommentId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getReplyToUserId()Ljava/lang/String;

    move-result-object v2

    if-nez v0, :build

    if-nez v1, :build

    if-nez v2, :build

    goto :null_value

    :build
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "root_comment_id"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "comment_id"

    invoke-static {v1}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "id"

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "username"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getReplyToUserName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "nickname"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/Comment;->getReplyToNickName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "user"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v3

    :catchall
    move-exception p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static sticker(Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)Ljava/lang/Object;
    .registers 6

    if-eqz p0, :null_value

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "name"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "format"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getGiphyFormat()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "type_code"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getStickerType()Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "subtype_code"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getStickerSubType()Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "set_id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getSetId()Ljava/lang/Long;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullableString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "tier_id"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getTierId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "animated"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getAnimatedUrl()Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokMessageJson;->stickerUrl(Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "static"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getStaticUrl()Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->stickerUrl(Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "urls"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static stickerUrl(Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;)Ljava/lang/Object;
    .registers 5

    if-eqz p0, :null_value

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "uri"

    iget-object v2, p0, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->uri:Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "high"

    iget-object v2, p0, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->highResolutionUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->urlModel(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "medium"

    iget-object v2, p0, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->midResolutionUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->urlModel(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "low"

    iget-object p0, p0, Lcom/ss/android/ugc/aweme/comment/model/StickerUrlStruct;->lowResolutionUrl:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->urlModel(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method private static urlModel(Lcom/ss/android/ugc/aweme/base/model/UrlModel;)Ljava/lang/Object;
    .registers 4

    if-eqz p0, :null_value

    :try_start
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "uri"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokMessageJson;->nullable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "urls"

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->getUrlList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->jsonArray(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception p0

    :null_value
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    return-object p0
.end method

.method public static captureMediaInfo(Ljava/lang/Object;Ljava/util/List;)V
    .registers 3

    if-eqz p0, :done

    if-eqz p1, :done

    :try_start
    sget-object v0, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoByMessage:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method public static lastMessageOr(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokMessageJson;->lastMessage:Ljava/lang/Object;

    if-eqz v0, :fallback

    return-object v0

    :fallback
    return-object p0
.end method

.method public static remember(Ljava/lang/Object;)V
    .registers 3

    instance-of v0, p0, LX/0BVO;

    if-eqz v0, :done

    check-cast p0, LX/0BVO;

    invoke-virtual {p0}, LX/0BVO;->getConversationType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :remember_only

    invoke-static {p0}, Ldev/fotok/bridge/FoTokDeletedMessages;->observe(Ljava/lang/Object;)V

    :remember_only
    sput-object p0, Ldev/fotok/bridge/FoTokMessageJson;->lastMessage:Ljava/lang/Object;

    :done
    return-void
.end method

.method static archiveMedia(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoByMessage:Ljava/util/Map;
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method static copyForArchive(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p0, LX/0BVO;
    invoke-virtual {p0}, LX/0BVO;->clone()LX/0BVO;
    move-result-object v0
    if-eqz v0, :done

    sget-object v1, Ldev/fotok/bridge/FoTokMessageJson;->mediaInfoByMessage:Ljava/util/Map;
    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    if-eqz p0, :done
    invoke-interface {v1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :done
    return-object v0
.end method

.method static submitArchive(Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 18

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    check-cast v2, LX/0BVO;
    invoke-virtual {v2}, LX/0BVO;->getConversationId()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2}, LX/0BVO;->getUuid()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v2}, LX/0BVO;->getMsgId()J
    move-result-wide v5
    invoke-virtual {v2}, LX/0BVO;->getVersion()J
    move-result-wide v7
    invoke-virtual {v2}, LX/0BVO;->getMsgType()I
    move-result v9
    invoke-virtual {v2}, LX/0BVO;->isRecalled()Z
    move-result v10
    invoke-virtual {v2}, LX/0BVO;->isDeleted()Z
    move-result v11
    invoke-virtual {v2}, LX/0BVO;->getContent()Ljava/lang/String;
    move-result-object v12
    invoke-virtual {v2}, LX/0BVO;->getContentPB()Lokio/ByteString;
    move-result-object v13
    invoke-virtual {v2}, LX/0BVO;->getAttachments()Ljava/util/List;
    move-result-object v14

    invoke-static/range {v0 .. v14}, Ldev/fotok/bridge/FoTokArchiveTask;->submit(Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;JJIZZLjava/lang/String;Ljava/lang/Object;Ljava/util/List;)V
    return-void
.end method

.method public static toApiJson(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    instance-of v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-eqz v0, :check_message

    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->commentToJson(Lcom/ss/android/ugc/aweme/comment/model/Comment;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :check_message
    instance-of v0, p0, LX/0BVO;

    if-eqz v0, :unsupported

    check-cast p0, LX/0BVO;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokMessageJson;->imToJson(LX/0BVO;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :unsupported
    const/4 p0, 0x0

    return-object p0
.end method
