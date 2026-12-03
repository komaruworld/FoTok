.class public final Ldev/fotok/bridge/FoTokNotificationFilter;
.super Ljava/lang/Object;
.source "FoTokNotificationFilter.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static filterMask()I
    .locals 1
    invoke-static {}, Ldev/fotok/bridge/FoTokContentControls;->context()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Ldev/fotok/bridge/FoTokNoticeRules;->mask(Landroid/content/Context;)I
    move-result v0
    return v0
.end method

.method public static filterList(Ljava/util/List;)Ljava/util/List;
    .registers 9

    invoke-static {}, Ldev/fotok/bridge/FoTokNotificationFilter;->filterMask()I

    move-result v0

    if-eqz v0, :return_original

    if-eqz p0, :return_original

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :return_original

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :loop
    if-ge v2, v1, :done

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v0}, Ldev/fotok/bridge/FoTokNotificationFilter;->shouldHideWithMask(Ljava/lang/Object;I)Z

    move-result v5

    if-eqz v5, :allow

    if-nez v3, :next

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :copy_previous
    if-ge v6, v2, :next

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :copy_previous

    :allow
    if-eqz v3, :next

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :next
    add-int/lit8 v2, v2, 0x1

    goto :loop

    :done
    if-eqz v3, :return_original

    return-object v3

    :return_original
    return-object p0
.end method

.method private static isNonEmpty(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :no

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :no

    const/4 v0, 0x1

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method

.method public static shouldHide(Ljava/lang/Object;)Z
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokNotificationFilter;->filterMask()I

    move-result v0

    if-eqz v0, :no

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokNotificationFilter;->shouldHideWithMask(Ljava/lang/Object;I)Z

    move-result v1

    return v1

    :no
    const/4 v0, 0x0

    return v0
.end method

.method private static shouldHideWithMask(Ljava/lang/Object;I)Z
    .registers 5

    instance-of v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;

    if-eqz v0, :no

    check-cast p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokNoticeRules;->hideActivity(Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;I)Z
    move-result v0
    if-nez v0, :yes

    iget-object p0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->diggNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/DiggNotice;

    if-eqz p0, :no

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/DiggNotice;->forwardId:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokNotificationFilter;->isNonEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :check_comment

    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :no

    goto :yes

    :check_comment
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/DiggNotice;->comment:Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-nez v0, :comment

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/DiggNotice;->cid:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokNotificationFilter;->isNonEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :comment

    iget v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/DiggNotice;->diggType:I

    const/16 v1, 0x1f

    if-ne v0, v1, :comment

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :no

    goto :yes

    :comment
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :no

    :yes
    const/4 v0, 0x1

    return v0

    :no
    const/4 v0, 0x0

    return v0
.end method
