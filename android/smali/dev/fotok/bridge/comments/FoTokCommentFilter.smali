.class public final Ldev/fotok/bridge/FoTokCommentFilter;
.super Ljava/lang/Object;
.source "FoTokCommentFilter.java"

.field private static final PREFS_NAME:Ljava/lang/String; = "fotok"

.field private static final PREF_BLOCKED_NICKNAMES:Ljava/lang/String; = "fotok.comment_filter.blocked_nicknames"

.field private static final PREF_BLOCKED_WORDS:Ljava/lang/String; = "fotok.comment_filter.blocked_words"

.field private static final PREF_FILTER_ENABLED:Ljava/lang/String; = "fotok.comment_filter.enabled"

.field private static final PREF_MASTER:Ljava/lang/String; = "fotok.enabled"

.field private static final PREF_MAX_CHARS:Ljava/lang/String; = "fotok.comment_filter.max_chars"

.field private static final PREF_MIN_LIKES:Ljava/lang/String; = "fotok.comment_filter.min_likes"

.field private static final PREF_MIN_REPLIES:Ljava/lang/String; = "fotok.comment_filter.min_replies"

.field private static final PREF_MIN_WORDS:Ljava/lang/String; = "fotok.comment_filter.min_words"

.field private static final PREF_PHOTO:Ljava/lang/String; = "fotok.comment_photo"

.field private static final PREF_STICKER:Ljava/lang/String; = "fotok.comment_sticker"

.field private static final PREF_TIKTOK_YOU:Ljava/lang/String; = "fotok.tiktok_you"

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsBlockedWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 95
    const/4 v0, 0x0

    if-eqz p1, :cond_3c

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_3c

    .line 98
    :cond_e
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 99
    const-string v1, "[,;\\n]"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    move v2, v0

    :goto_1c
    if-ge v2, v1, :cond_3b

    aget-object v3, p1, v2

    .line 100
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 101
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_38

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 102
    const/4 p0, 0x1

    return p0

    .line 99
    :cond_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 105
    :cond_3b
    return v0

    .line 96
    :cond_3c
    :goto_3c
    return v0
.end method

.method private static context()Landroid/content/Context;
    .registers 5

    .line 28
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 29
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 30
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Application;

    .line 31
    if-nez v1, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-virtual {v1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    :goto_1f
    return-object v0

    .line 32
    :catchall_20
    move-exception v1

    .line 33
    return-object v0
.end method

.method public static filterList(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 52
    invoke-static {}, Ldev/fotok/bridge/FoTokCommentFilter;->preferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 53
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->filteringEnabled(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_18

    if-eqz p0, :cond_18

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_18

    .line 56
    :cond_13
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 54
    :cond_18
    :goto_18
    return-object p0
.end method

.method private static filterList(Ljava/util/List;Landroid/content/SharedPreferences;)Ljava/util/List;
    .registers 5

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 61
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 62
    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokCommentFilter;->shouldHide(Ljava/lang/Object;Landroid/content/SharedPreferences;)Z

    move-result v2

    if-nez v2, :cond_23

    .line 63
    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokCommentFilter;->filterReplies(Ljava/lang/Object;Landroid/content/SharedPreferences;)V

    .line 64
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    :cond_23
    goto :goto_d

    .line 67
    :cond_24
    return-object v0
.end method

.method private static filterReplies(Ljava/lang/Object;Landroid/content/SharedPreferences;)V
    .registers 4

    .line 71
    instance-of v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    if-nez v0, :cond_5

    .line 72
    return-void

    .line 74
    :cond_5
    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    .line 75
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->replyComments:Ljava/util/List;

    .line 76
    if-eqz v0, :cond_17

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    .line 77
    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokCommentFilter;->filterList(Ljava/util/List;Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->replyComments:Ljava/util/List;

    .line 79
    :cond_17
    return-void
.end method

.method private static filteringEnabled(Landroid/content/SharedPreferences;)Z
    .registers 4

    .line 43
    const/4 v0, 0x0

    if-eqz p0, :cond_27

    const-string v1, "fotok.enabled"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_27

    .line 46
    :cond_d
    const-string v1, "fotok.comment_filter.enabled"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_25

    .line 47
    const-string v1, "fotok.comment_photo"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_25

    .line 48
    const-string v1, "fotok.comment_sticker"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_25

    const-string v1, "fotok.tiktok_you"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_26

    :cond_25
    move v0, v2

    .line 46
    :cond_26
    return v0

    .line 44
    :cond_27
    :goto_27
    return v0
.end method

.method private static hasItems(Ljava/util/List;)Z
    .registers 1

    .line 82
    if-eqz p0, :cond_a

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static hasBlockedNickname(Lcom/ss/android/ugc/aweme/comment/model/Comment;Landroid/content/SharedPreferences;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :nickname_done

    if-eqz p1, :nickname_done

    :try_start_nickname
    iget-object v1, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->user:Lcom/ss/android/ugc/aweme/profile/model/User;

    if-eqz v1, :nickname_done

    const-string v2, "fotok.comment_filter.blocked_nicknames"

    const-string v3, ""

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Lcom/ss/android/ugc/aweme/profile/model/User;->getNickname()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :nickname_done

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokCommentFilter;->containsBlockedWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :nickname_done

    const/4 v0, 0x1
    :try_end_nickname
    .catchall {:try_start_nickname .. :try_end_nickname} :catchall_nickname

    goto :nickname_done

    :catchall_nickname
    move-exception p0

    :nickname_done
    return v0
.end method

.method private static nonNegativeInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I
    .registers 4

    .line 88
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    return p0

    .line 89
    :catchall_a
    move-exception p0

    .line 90
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static preferences()Landroid/content/SharedPreferences;
    .registers 3

    .line 38
    invoke-static {}, Ldev/fotok/bridge/FoTokCommentFilter;->context()Landroid/content/Context;

    move-result-object v0

    .line 39
    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_f

    :cond_8
    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method public static shouldHide(Ljava/lang/Object;)Z
    .registers 3

    .line 114
    invoke-static {}, Ldev/fotok/bridge/FoTokCommentFilter;->preferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 115
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->filteringEnabled(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokCommentFilter;->shouldHide(Ljava/lang/Object;Landroid/content/SharedPreferences;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static shouldHide(Ljava/lang/Object;Landroid/content/SharedPreferences;)Z
    .registers 9

    .line 119
    instance-of v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 120
    return v1

    .line 122
    :cond_6
    check-cast p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;

    .line 124
    :try_start_8
    const-string v0, "fotok.tiktok_you"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :comment_photo

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->stickerStruct:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    if-eqz v0, :comment_photo

    invoke-virtual {v0}, Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokTikTokYouFilter;->isBlockedStickerId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :comment_photo

    return v2

    :comment_photo
    const-string v0, "fotok.comment_photo"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->imageList:Ljava/util/List;

    .line 125
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->hasItems(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->commentPostItemList:Ljava/util/List;

    .line 126
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->hasItems(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->textImageCommentPostItemList:Ljava/util/List;

    .line 127
    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->hasItems(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 128
    :cond_29
    return v2

    .line 130
    :cond_2a
    const-string v0, "fotok.comment_sticker"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->stickerStruct:Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;

    if-eqz v0, :cond_37

    .line 131
    return v2

    .line 133
    :cond_37
    const-string v0, "fotok.comment_filter.enabled"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_40

    .line 134
    return v1

    .line 137
    :cond_40
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->text:Ljava/lang/String;
    :try_end_42
    .catchall {:try_start_8 .. :try_end_42} :catchall_9b

    const-string v3, ""

    if-nez v0, :cond_48

    move-object v0, v3

    goto :goto_4a

    :cond_48
    :try_start_48
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->text:Ljava/lang/String;

    .line 138
    :goto_4a
    const-string v4, "fotok.comment_filter.blocked_words"

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokCommentFilter;->containsBlockedWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 139
    return v2

    .line 141
    :cond_57
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokCommentFilter;->hasBlockedNickname(Lcom/ss/android/ugc/aweme/comment/model/Comment;Landroid/content/SharedPreferences;)Z

    move-result v3

    if-eqz v3, :cond_nickname_done

    return v2

    :cond_nickname_done
    const-string v3, "fotok.comment_filter.min_words"

    const/4 v4, 0x3

    invoke-static {p1, v3, v4}, Ldev/fotok/bridge/FoTokCommentFilter;->nonNegativeInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v3

    .line 142
    if-lez v3, :cond_67

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentFilter;->wordCount(Ljava/lang/String;)I

    move-result v4

    if-ge v4, v3, :cond_67

    .line 143
    return v2

    .line 145
    :cond_67
    const-string v3, "fotok.comment_filter.max_chars"

    invoke-static {p1, v3, v1}, Ldev/fotok/bridge/FoTokCommentFilter;->nonNegativeInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v3

    .line 146
    if-lez v3, :cond_76

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v3, :cond_76

    .line 147
    return v2

    .line 149
    :cond_76
    const-string v0, "fotok.comment_filter.min_likes"

    invoke-static {p1, v0, v1}, Ldev/fotok/bridge/FoTokCommentFilter;->nonNegativeInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v0

    .line 150
    if-lez v0, :cond_83

    iget v3, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->diggCount:I

    if-ge v3, v0, :cond_83

    .line 151
    return v2

    .line 153
    :cond_83
    const-string v0, "fotok.comment_filter.min_replies"

    invoke-static {p1, v0, v1}, Ldev/fotok/bridge/FoTokCommentFilter;->nonNegativeInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result p1

    .line 154
    iget v0, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->replyCount:I

    int-to-long v3, v0

    iget-wide v5, p0, Lcom/ss/android/ugc/aweme/comment/model/Comment;->replyCommentTotal:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3
    :try_end_92
    .catchall {:try_start_48 .. :try_end_92} :catchall_9b

    .line 155
    if-lez p1, :cond_9a

    int-to-long p0, p1

    cmp-long p0, v3, p0

    if-gez p0, :cond_9a

    move v1, v2

    :cond_9a
    return v1

    .line 156
    :catchall_9b
    move-exception p0

    .line 157
    return v1
.end method

.method private static wordCount(Ljava/lang/String;)I
    .registers 2

    .line 109
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x0

    goto :goto_13

    :cond_c
    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    :goto_13
    return p0
.end method
