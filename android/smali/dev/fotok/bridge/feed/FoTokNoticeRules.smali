.class public final Ldev/fotok/bridge/FoTokNoticeRules;
.super Ljava/lang/Object;
.source "FoTokNoticeRules.java"

# static fields

.field private static final ALL:I = 0x800

.field private static final COMMENT:I = 0x80

.field private static final FOLLOW:I = 0x8

.field private static final KEYS:[Ljava/lang/String; = null

.field private static final MENTION:I = 0x10

.field private static final OTHER:I = 0x400

.field private static final POST:I = 0x100

.field private static final PREFIX:Ljava/lang/String; = "fotok.notifications.hide_"

.field private static final PROFILE:I = 0x200

.field private static final REPLY:I = 0x40

.field private static final REPOST_REPLY:I = 0x20

.field private static final TITLES:[Ljava/lang/String;

# direct methods

.method static constructor <clinit>()V
    .registers 12

    const-string v10, "other"

    const-string v11, "all_activity"

    const-string v0, "video_likes"

    const-string v1, "repost_likes"

    const-string v2, "comment_likes"

    const-string v3, "followers"

    const-string v4, "mentions"

    const-string v5, "repost_replies"

    const-string v6, "replies"

    const-string v7, "comments"

    const-string v8, "posts"

    const-string v9, "profile_views"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokNoticeRules;->KEYS:[Ljava/lang/String;

    const-string v8, "\u041f\u0440\u043e\u0447\u0430\u044f \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442\u044c"

    const-string v9, "\u0421\u043a\u0440\u044b\u0442\u044c \u0432\u0441\u044e \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442\u044c"

    const-string v1, "\u041d\u043e\u0432\u044b\u0435 \u043f\u043e\u0434\u043f\u0438\u0441\u0447\u0438\u043a\u0438"

    const-string v2, "\u0423\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u044f \u0438 \u043e\u0442\u043c\u0435\u0442\u043a\u0438"

    const-string v3, "\u041e\u0442\u0432\u0435\u0442\u044b \u043d\u0430 \u0440\u0435\u043f\u043e\u0441\u0442\u044b"

    const-string v4, "\u041e\u0442\u0432\u0435\u0442\u044b \u043d\u0430 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438"

    const-string v5, "\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438 \u043a \u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u044f\u043c"

    const-string v6, "\u041d\u043e\u0432\u044b\u0435 \u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u0438"

    const-string v7, "\u041f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u044b \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokNoticeRules;->TITLES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRows(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 12

    const/4 v0, 0x3

    :goto_1
    sget-object v1, Ldev/fotok/bridge/FoTokNoticeRules;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_3a

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v1, Ldev/fotok/bridge/FoTokNoticeRules;->TITLES:[Ljava/lang/String;

    add-int/lit8 v2, v0, -0x3

    aget-object v4, v1, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fotok.notifications.hide_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ldev/fotok/bridge/FoTokNoticeRules;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const-string v5, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f"

    move-object v3, p0

    move v8, p2

    invoke-static/range {v3 .. v8}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    move-object p0, v3

    goto :goto_1

    :cond_3a
    return-void
.end method

.method static category(Ljava/lang/String;)I
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/16 v5, 0x20

    const/16 v6, 0x10

    const/16 v7, 0x8

    sparse-switch v1, :sswitch_data_1c6

    :cond_1a
    goto/16 :goto_1ac

    :sswitch_1c
    const-string v1, "like_repost"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x13

    goto/16 :goto_1ad

    :sswitch_28
    const-string v1, "repost_comment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v7

    goto/16 :goto_1ad

    :sswitch_33
    const-string v1, "profile_view"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1d

    goto/16 :goto_1ad

    :sswitch_3f
    const-string v1, "comment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xf

    goto/16 :goto_1ad

    :sswitch_4b
    const-string v1, "mention"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x6

    goto/16 :goto_1ad

    :sswitch_56
    const-string v1, "digg_repost"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x11

    goto/16 :goto_1ad

    :sswitch_62
    const-string v1, "video_reply_reply"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xe

    goto/16 :goto_1ad

    :sswitch_6e
    const-string v1, "comment_like"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x16

    goto/16 :goto_1ad

    :sswitch_7a
    const-string v1, "comment_digg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x14

    goto/16 :goto_1ad

    :sswitch_86
    const-string v1, "repost_like"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x12

    goto/16 :goto_1ad

    :sswitch_92
    const-string v1, "repost_digg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v6

    goto/16 :goto_1ad

    :sswitch_9d
    const-string v1, "follow_accept"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x3

    goto/16 :goto_1ad

    :sswitch_a8
    const-string v1, "reply"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xb

    goto/16 :goto_1ad

    :sswitch_b4
    const-string v1, "at_me"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x5

    goto/16 :goto_1ad

    :sswitch_bf
    const-string v1, "comment_repost"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x9

    goto/16 :goto_1ad

    :sswitch_cb
    const-string v1, "video_reply_comment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xd

    goto/16 :goto_1ad

    :sswitch_d7
    const-string v1, "post"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1c

    goto/16 :goto_1ad

    :sswitch_e3
    const-string v1, "live"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x21

    goto/16 :goto_1ad

    :sswitch_ef
    const-string v1, "fans"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v2

    goto/16 :goto_1ad

    :sswitch_fa
    const-string v1, "duet"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1e

    goto/16 :goto_1ad

    :sswitch_106
    const-string v1, "tag"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x7

    goto/16 :goto_1ad

    :sswitch_111
    const-string v1, "at"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v3

    goto/16 :goto_1ad

    :sswitch_11c
    const-string v1, "digg_video"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1a

    goto/16 :goto_1ad

    :sswitch_128
    const-string v1, "follow_new_video"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1b

    goto/16 :goto_1ad

    :sswitch_134
    const-string v1, "like_video"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x19

    goto/16 :goto_1ad

    :sswitch_140
    const-string v1, "stitch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x1f

    goto/16 :goto_1ad

    :sswitch_14c
    const-string v1, "digg_comment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x15

    goto :goto_1ad

    :sswitch_157
    const-string v1, "comment_reply"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xc

    goto :goto_1ad

    :sswitch_162
    const-string v1, "friend"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v5

    goto :goto_1ad

    :sswitch_16c
    const-string v1, "follow"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v0

    goto :goto_1ad

    :sswitch_176
    const-string v1, "new_follower"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move p0, v4

    goto :goto_1ad

    :sswitch_180
    const-string v1, "like_comment"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x17

    goto :goto_1ad

    :sswitch_18b
    const-string v1, "repost_reply"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0xa

    goto :goto_1ad

    :sswitch_196
    const-string v1, "video_like"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x18

    goto :goto_1ad

    :sswitch_1a1
    const-string v1, "recommend_video"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x22

    goto :goto_1ad

    :goto_1ac
    const/4 p0, -0x1

    :goto_1ad
    packed-switch p0, :pswitch_data_254

    return v0

    :pswitch_1b1
    const/16 p0, 0x400

    return p0

    :pswitch_1b4
    const/16 p0, 0x200

    return p0

    :pswitch_1b7
    const/16 p0, 0x100

    return p0

    :pswitch_1ba
    return v2

    :pswitch_1bb
    return v3

    :pswitch_1bc
    return v4

    :pswitch_1bd
    const/16 p0, 0x80

    return p0

    :pswitch_1c0
    const/16 p0, 0x40

    return p0

    :pswitch_1c3
    return v5

    :pswitch_1c4
    return v6

    :pswitch_1c5
    return v7

    :sswitch_data_1c6
    .sparse-switch
        -0x6ff5f4c8 -> :sswitch_1a1
        -0x60721725 -> :sswitch_196
        -0x5fcfbf02 -> :sswitch_18b
        -0x50594249 -> :sswitch_180
        -0x4dea8423 -> :sswitch_176
        -0x4ba2c44f -> :sswitch_16c
        -0x4b79f562 -> :sswitch_162
        -0x42021ef6 -> :sswitch_157
        -0x368353bb -> :sswitch_14c
        -0x352e8f4f -> :sswitch_140
        -0x2e33262d -> :sswitch_134
        -0x1c3f89f2 -> :sswitch_128
        -0x636ec1f -> :sswitch_11c
        0xc33 -> :sswitch_111
        0x1bf9a -> :sswitch_106
        0x2f3900 -> :sswitch_fa
        0x2fd7c0 -> :sswitch_ef
        0x32b0ec -> :sswitch_e3
        0x3498a0 -> :sswitch_d7
        0xbe1146 -> :sswitch_cb
        0x1be4b33 -> :sswitch_bf
        0x58d1524 -> :sswitch_b4
        0x67612ea -> :sswitch_a8
        0x1da21d56 -> :sswitch_9d
        0x262ccb91 -> :sswitch_92
        0x26306f03 -> :sswitch_86
        0x2f64fa05 -> :sswitch_7a
        0x2f689d77 -> :sswitch_6e
        0x3837c391 -> :sswitch_62
        0x385342ad -> :sswitch_56
        0x38a51dea -> :sswitch_4b
        0x38a5ee5f -> :sswitch_3f
        0x48f40b7b -> :sswitch_33
        0x4c8ce773 -> :sswitch_28
        0x60c83afb -> :sswitch_1c
    .end sparse-switch

    :pswitch_data_254
    .packed-switch 0x0
        :pswitch_1c5
        :pswitch_1c5
        :pswitch_1c5
        :pswitch_1c5
        :pswitch_1c4
        :pswitch_1c4
        :pswitch_1c4
        :pswitch_1c4
        :pswitch_1c3
        :pswitch_1c3
        :pswitch_1c3
        :pswitch_1c0
        :pswitch_1c0
        :pswitch_1c0
        :pswitch_1c0
        :pswitch_1bd
        :pswitch_1bc
        :pswitch_1bc
        :pswitch_1bc
        :pswitch_1bc
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1ba
        :pswitch_1ba
        :pswitch_1ba
        :pswitch_1b7
        :pswitch_1b7
        :pswitch_1b4
        :pswitch_1b1
        :pswitch_1b1
        :pswitch_1b1
        :pswitch_1b1
        :pswitch_1b1
    .end packed-switch
.end method

.method public static hideActivity(Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;I)Z
    .registers 6

    and-int/lit16 v0, p1, 0x800

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->diggNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/DiggNotice;

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    return v2

    :cond_c
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->atMe:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/AtMe;

    if-nez v0, :cond_6e

    iget v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->type:I

    const/16 v3, 0x2d

    if-ne v0, v3, :cond_17

    goto :goto_6e

    :cond_17
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->followNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/FollowNotice;

    if-nez v0, :cond_6b

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->followApproveNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/FollowApproveNotice;

    if-nez v0, :cond_6b

    iget v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->type:I

    const/16 v3, 0x21

    if-eq v0, v3, :cond_6b

    iget v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->type:I

    const/16 v3, 0x17

    if-ne v0, v3, :cond_2c

    goto :goto_6b

    :cond_2c
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->commentNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/CommentNotice;

    if-eqz v0, :cond_50

    iget-object p0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->commentNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/CommentNotice;

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/CommentNotice;->forwardId:Ljava/lang/String;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokNoticeRules;->present(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const/16 p0, 0x20

    goto :goto_4f

    :cond_3d
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/CommentNotice;->replyComment:Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-nez v0, :cond_4d

    iget-object p0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/CommentNotice;->parentId:Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokNoticeRules;->present(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4a

    goto :goto_4d

    :cond_4a
    const/16 p0, 0x80

    goto :goto_4f

    :cond_4d
    :goto_4d
    const/16 p0, 0x40

    :goto_4f
    goto :goto_70

    :cond_50
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->postNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/PostNotice;

    if-eqz v0, :cond_57

    const/16 p0, 0x100

    goto :goto_70

    :cond_57
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->checkProfileNotice:Lcom/ss/android/ugc/aweme/notice/repo/list/bean/CheckProfileNotice;

    if-eqz v0, :cond_5e

    const/16 p0, 0x200

    goto :goto_70

    :cond_5e
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/notice/repo/list/bean/BaseNotice;->getAccountType()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokNoticeRules;->category(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_70

    const/16 p0, 0x400

    goto :goto_70

    :cond_6b
    :goto_6b
    const/16 p0, 0x8

    goto :goto_70

    :cond_6e
    :goto_6e
    const/16 p0, 0x10

    :cond_70
    :goto_70
    and-int/2addr p0, p1

    if-eqz p0, :cond_74

    goto :goto_75

    :cond_74
    move v1, v2

    :goto_75
    return v1
.end method

.method public static hidePush(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p0}, Ldev/fotok/bridge/FoTokNoticeRules;->mask(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0, p1, p2, p3}, Ldev/fotok/bridge/FoTokNoticeRules;->hidePushWithMask(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static hidePushWithMask(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    if-nez p3, :cond_9

    const-string p3, ""

    goto :goto_f

    :cond_9
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    :goto_f
    const-string v1, "_associated_"

    invoke-virtual {p3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1b

    invoke-virtual {p3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    :cond_1b
    const-string v1, "im_push"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    return v0

    :cond_24
    invoke-static {p1}, Ldev/fotok/bridge/FoTokNoticeRules;->category(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2e

    invoke-static {p2}, Ldev/fotok/bridge/FoTokNoticeRules;->category(Ljava/lang/String;)I

    move-result p1

    :cond_2e
    const/4 p2, 0x1

    if-nez p1, :cond_9f

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 v1, 0x7

    sparse-switch p1, :sswitch_data_a8

    :cond_39
    goto :goto_8a

    :sswitch_3a
    const-string p1, "mention_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    move p1, p2

    goto :goto_8b

    :sswitch_44
    const-string p1, "follow_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    move p1, v0

    goto :goto_8b

    :sswitch_4e
    const-string p1, "live_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const/4 p1, 0x3

    goto :goto_8b

    :sswitch_58
    const-string p1, "comment_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const/4 p1, 0x6

    goto :goto_8b

    :sswitch_62
    const-string p1, "recommend_video_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const/4 p1, 0x4

    goto :goto_8b

    :sswitch_6c
    const-string p1, "follow_new_video_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const/4 p1, 0x2

    goto :goto_8b

    :sswitch_76
    const-string p1, "other_channel"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const/4 p1, 0x5

    goto :goto_8b

    :sswitch_80
    const-string p1, "digg_push"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    move p1, v1

    goto :goto_8b

    :goto_8a
    const/4 p1, -0x1

    :goto_8b
    packed-switch p1, :pswitch_data_ca

    return v0

    :pswitch_8f
    move p1, v1

    goto :goto_9f

    :pswitch_91
    const/16 p1, 0xe0

    goto :goto_9f

    :pswitch_94
    const/16 p1, 0x400

    goto :goto_9f

    :pswitch_97
    const/16 p1, 0x100

    goto :goto_9f

    :pswitch_9a
    const/16 p1, 0x10

    goto :goto_9f

    :pswitch_9d
    const/16 p1, 0x8

    :cond_9f
    :goto_9f
    and-int/lit16 p3, p0, 0x800

    if-nez p3, :cond_a6

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_a7

    :cond_a6
    move v0, p2

    :cond_a7
    return v0

    :sswitch_data_a8
    .sparse-switch
        -0x7c14d50c -> :sswitch_80
        -0x7bba6d2c -> :sswitch_76
        -0x12937555 -> :sswitch_6c
        0x10839fc1 -> :sswitch_62
        0x2f6a9cfa -> :sswitch_58
        0x3c226a8d -> :sswitch_4e
        0x5f28d2e8 -> :sswitch_44
        0x77c26c4f -> :sswitch_3a
    .end sparse-switch

    :pswitch_data_ca
    .packed-switch 0x0
        :pswitch_9d
        :pswitch_9a
        :pswitch_97
        :pswitch_94
        :pswitch_94
        :pswitch_94
        :pswitch_91
        :pswitch_8f
    .end packed-switch
.end method

.method public static mask(Landroid/content/Context;)I
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "fotok"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "fotok.enabled"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_14

    return v0

    :cond_14
    nop

    move v1, v0

    move v3, v1

    :goto_17
    sget-object v4, Ldev/fotok/bridge/FoTokNoticeRules;->KEYS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v1, v4, :cond_3f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fotok.notifications.hide_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Ldev/fotok/bridge/FoTokNoticeRules;->KEYS:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_3c

    shl-int v4, v2, v1

    or-int/2addr v3, v4

    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_3f
    return v3
.end method

.method private static present(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method
