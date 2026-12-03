.class public final Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;
.super Ljava/lang/Object;
.source "FoTokRssFakeMsgProtocol.java"

.implements Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/protocol/FakeMsgProtocol;

.field public final LL:I

.field public final LLILLJJLI:I

.field public final LLILLL:LX/0mlj;

.field public final LLILZ:LX/0nwF;

.field public final LLILZIL:LX/0nwC;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1c85

    iput v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LL:I

    const/4 v0, 0x4

    iput v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILLJJLI:I

    new-instance v0, LX/0mlj;

    invoke-direct {v0}, LX/0mlj;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILLL:LX/0mlj;

    new-instance v0, LX/0nwF;

    invoke-direct {v0}, LX/0nwF;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILZ:LX/0nwF;

    new-instance v0, LX/0nwC;

    invoke-direct {v0}, LX/0nwC;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILZIL:LX/0nwC;

    return-void
.end method

.method public j90()I
    .registers 2

    iget v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILLJJLI:I

    return v0
.end method

.method public TG1()I
    .registers 2

    iget v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LL:I

    return v0
.end method

.method public vc1()LX/0o9f;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public Cp1()LX/0o9X;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILLL:LX/0mlj;

    return-object v0
.end method

.method public fu2()LX/0nyO;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILZIL:LX/0nwC;

    return-object v0
.end method

.method public xD()LX/0nzJ;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public Ad0()LX/0o9d;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssFakeMsgProtocol;->LLILZ:LX/0nwF;

    return-object v0
.end method

.method public static buildMessage(Landroid/content/Context;Ljava/lang/String;Ldev/fotok/bridge/FoTokRssFeed;)LX/0BVO;
    .locals 13

    if-eqz p0, :fail
    if-eqz p1, :fail
    if-eqz p2, :fail

    :try_start
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->uid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    new-instance v2, LX/1IIz;

    const-string v3, ""

    invoke-direct {v2, v0, v1, v3}, LX/1IIz;-><init>(JLjava/lang/String;)V

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, LX/1IIz;->msgType(I)LX/1IIz;

    iget-object v3, p2, Ldev/fotok/bridge/FoTokRssFeed;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, LX/1IIz;->scene(Ljava/lang/String;)LX/1IIz;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokRssConversationBridge;->messageBody(Ldev/fotok/bridge/FoTokRssFeed;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    iget-object v5, p2, Ldev/fotok/bridge/FoTokRssFeed;->link:Ljava/lang/String;

    invoke-static {v5}, Ldev/fotok/bridge/FoTokRssConversationBridge;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :build_text_content

    move-object v9, v5

    invoke-virtual {v3, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :build_text_content

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v6

    sget-object v7, LX/0nfo;->EXTERNAL_LINK:LX/0nfo;

    invoke-virtual {v7}, LX/0nfo;->getValue()I

    move-result v7

    const/4 v8, 0x0

    sget-object v10, LX/0nmE;->PASS:LX/0nmE;

    invoke-virtual {v10}, LX/0nmE;->getStatus()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v4, Lcom/bytedance/ies/im/core/api/model/RichTextInfo;

    invoke-direct/range {v4 .. v12}, Lcom/bytedance/ies/im/core/api/model/RichTextInfo;-><init>(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v4, v7

    :build_text_content
    new-instance v6, Lcom/ss/android/ugc/aweme/im/message/content/TextContent;

    const/4 v7, 0x0

    invoke-direct {v6, v3, v4, v7, v7}, Lcom/ss/android/ugc/aweme/im/message/content/TextContent;-><init>(Ljava/lang/String;Ljava/util/List;Lcom/ss/android/ugc/aweme/im/message/content/FeatureAttachmentContent;Lcom/ss/android/ugc/aweme/im/message/content/BaseHeader;)V

    invoke-static {v6, v7}, LX/0BYf;->LJ(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, LX/1IIz;->content(Ljava/lang/String;)LX/1IIz;

    iget-wide v5, p2, Ldev/fotok/bridge/FoTokRssFeed;->publishedAt:J

    invoke-virtual {v2, v5, v6}, LX/1IIz;->createdAt(J)LX/1IIz;

    invoke-virtual {v2}, LX/1IIz;->build()LX/0BVO;

    move-result-object v2

    invoke-virtual {v2, p1}, LX/0BVO;->setConversationId(Ljava/lang/String;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->messageAvatarUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPerson;->displayName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    new-instance v6, LX/1IOx;

    invoke-direct {v6, v3, v4, v5}, LX/1IOx;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, LX/0BVO;->setSenderInfo(LX/1IOx;)V

    const-string v3, "s:message_index_is_local"

    const-string v5, "1"

    invoke-virtual {v2, v3, v5}, LX/0BVO;->addLocalExt(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "fotok:rss_key"

    iget-object v5, p2, Ldev/fotok/bridge/FoTokRssFeed;->key:Ljava/lang/String;

    invoke-virtual {v2, v3, v5}, LX/0BVO;->addLocalExt(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fotok-rss-"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Ldev/fotok/bridge/FoTokRssFeed;->key:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, LX/0BVO;->setUuid(Ljava/lang/String;)V

    const/4 p1, 0x5

    invoke-virtual {v2, p1}, LX/0BVO;->setMsgStatus(I)V

    const/4 p1, 0x0

    invoke-virtual {v2, p1}, LX/0BVO;->setSvrStatus(I)V

    const-wide/16 v5, -0x1

    invoke-static {v2, v5, v6}, Ldev/fotok/bridge/FoTokTikTokApi;->setLocalMessageIndex(LX/0BVO;J)V

    return-object v2
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v0

    :fail
    const/4 v0, 0x0

    return-object v0
.end method
