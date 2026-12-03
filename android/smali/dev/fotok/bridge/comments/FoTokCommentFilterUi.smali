.class public final Ldev/fotok/bridge/FoTokCommentFilterUi;
.super Ljava/lang/Object;
.source "FoTokCommentFilterUi.java"

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V
    .registers 3

    .line 143
    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    return-void
.end method

.method private static addInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 14

    .line 182
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 183
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 184
    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 185
    const/16 v4, 0xa

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 186
    invoke-virtual {v0, v3, v5, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 188
    invoke-static {p7}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v3

    invoke-static {p0, p2, v2, v3, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    nop

    .line 190
    invoke-static {p7}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p2

    const/16 v2, 0xd

    const/4 v3, 0x0

    invoke-static {p0, p3, v2, p2, v3}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    .line 191
    const/4 p3, 0x4

    invoke-static {p0, p3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p3

    const/16 v2, 0x8

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p2, v3, p3, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 195
    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 196
    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 197
    if-eqz p6, :cond_4e

    const/4 v1, 0x2

    :cond_4e
    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 198
    invoke-virtual {p2, p5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 199
    invoke-static {p7}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 200
    invoke-static {p7}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 201
    nop

    .line 202
    invoke-static {p7}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result p3

    invoke-static {p0, p3, v2}, Ldev/fotok/bridge/FoTokUi;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    .line 203
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 204
    nop

    .line 205
    const/16 p3, 0xc

    invoke-static {p0, p3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p5

    .line 206
    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p7

    .line 207
    invoke-static {p0, p3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p3

    .line 208
    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 204
    invoke-virtual {p2, p5, p7, p3, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 209
    new-instance p3, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;

    invoke-direct {p3, p0, p4, p6}, Ldev/fotok/bridge/FoTokCommentFilterTextWatcher;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 210
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p0, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    return-void
.end method

.method private static addNumberInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 15

    .line 154
    nop

    .line 155
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 156
    invoke-interface {v0, p4, p5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p5

    invoke-static {v1, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 157
    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v7, p6

    invoke-static/range {v0 .. v7}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 158
    return-void
.end method

.method private static addTextInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 16

    .line 167
    nop

    .line 168
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 169
    const-string v1, ""

    invoke-interface {v0, p4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 170
    if-nez v0, :cond_12

    move-object v7, v1

    goto :goto_13

    :cond_12
    move-object v7, v0

    :goto_13
    const/4 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v9, p5

    invoke-static/range {v2 .. v9}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 171
    return-void
.end method

.method private static card(Landroid/content/Context;ZLjava/lang/String;)Landroid/widget/LinearLayout;
    .registers 6

    .line 132
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-static {p0, v0, p1}, Ldev/fotok/bridge/FoTokUi;->styleCard(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    .line 134
    nop

    .line 135
    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p1

    const/4 v1, 0x1

    const/16 v2, 0xc

    invoke-static {p0, p2, v2, p1, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    .line 136
    const/16 p2, 0x10

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p2

    .line 137
    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p2, v1, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 138
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    return-object v0
.end method

.method public static commentFilterPage(Landroid/app/Activity;)Landroid/view/View;
    .registers 12

    .line 20
    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v5

    .line 21
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 22
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 23
    invoke-static {v5}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 24
    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->toolbar(Landroid/app/Activity;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 26
    new-instance v8, Landroid/widget/ScrollView;

    invoke-direct {v8, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 27
    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 28
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 29
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 30
    const/16 v10, 0x10

    invoke-static {p0, v10}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v0

    .line 31
    invoke-virtual {v9, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 33
    const-string v0, "\u041f\u0420\u0410\u0412\u0418\u041b\u0410"

    invoke-static {p0, v5, v0}, Ldev/fotok/bridge/FoTokCommentFilterUi;->card(Landroid/content/Context;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 34
    nop

    .line 35
    const-string v1, "\u0424\u0438\u043b\u044c\u0442\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438"

    const-string v2, "\u0422\u043e\u043b\u044c\u043a\u043e \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u043d\u0438\u0436\u0435; \u0444\u043e\u0442\u043e \u0438 \u0441\u0442\u0438\u043a\u0435\u0440\u044b \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e"

    const-string v3, "fotok.comment_filter.enabled"

    const/4 v4, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    .line 34
    invoke-virtual {v6, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 42
    invoke-static {v0, v6, v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    .line 43
    const-string v4, "fotok.comment_filter.min_words"

    move-object v1, v6

    move v6, v5

    const/4 v5, 0x3

    const-string v2, "\u041c\u0438\u043d\u0438\u043c\u0443\u043c \u0441\u043b\u043e\u0432"

    const-string v3, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u043a\u043e\u0440\u043e\u0442\u043a\u0438\u0435 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438; 0 \u2014 \u043d\u0435 \u0443\u0447\u0438\u0442\u044b\u0432\u0430\u0442\u044c"

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addNumberInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 51
    move v5, v6

    invoke-static {v0, v1, v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    .line 52
    const-string v4, "fotok.comment_filter.max_chars"

    const/4 v5, 0x0

    const-string v2, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"

    const-string v3, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0434\u043b\u0438\u043d\u043d\u044b\u0435; 0 \u2014 \u0431\u0435\u0437 \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u044f"

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addNumberInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 60
    move v5, v6

    invoke-static {v0, v1, v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    .line 61
    const-string v4, "fotok.comment_filter.min_likes"

    const/4 v5, 0x0

    const-string v2, "\u041c\u0438\u043d\u0438\u043c\u0443\u043c \u043b\u0430\u0439\u043a\u043e\u0432"

    const-string v3, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438 \u0441 \u043c\u0435\u043d\u044c\u0448\u0438\u043c \u0447\u0438\u0441\u043b\u043e\u043c; 0 \u2014 \u043d\u0435 \u0443\u0447\u0438\u0442\u044b\u0432\u0430\u0442\u044c"

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addNumberInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 69
    move v5, v6

    invoke-static {v0, v1, v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    .line 70
    const-string v4, "fotok.comment_filter.min_replies"

    const/4 v5, 0x0

    const-string v2, "\u041c\u0438\u043d\u0438\u043c\u0443\u043c \u043e\u0442\u0432\u0435\u0442\u043e\u0432"

    const-string v3, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0438 \u0441 \u043c\u0435\u043d\u044c\u0448\u0438\u043c \u0447\u0438\u0441\u043b\u043e\u043c; 0 \u2014 \u043d\u0435 \u0443\u0447\u0438\u0442\u044b\u0432\u0430\u0442\u044c"

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addNumberInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 78
    move v5, v6

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    invoke-static {v0, v9, v10}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 81
    const-string p0, "\u0421\u041b\u041e\u0412\u0410"

    invoke-static {v0, v5, p0}, Ldev/fotok/bridge/FoTokCommentFilterUi;->card(Landroid/content/Context;ZLjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 82
    const-string v3, "\u0420\u0430\u0437\u0434\u0435\u043b\u044f\u0439 \u0437\u0430\u043f\u044f\u0442\u043e\u0439 \u0438\u043b\u0438 \u0442\u043e\u0447\u043a\u043e\u0439 \u0441 \u0437\u0430\u043f\u044f\u0442\u043e\u0439; \u043f\u0443\u0441\u0442\u043e \u2014 \u043d\u0435 \u0443\u0447\u0438\u0442\u044b\u0432\u0430\u0442\u044c"

    const-string v4, "fotok.comment_filter.blocked_words"

    const-string v2, "\u0417\u0430\u043f\u0440\u0435\u0449\u0451\u043d\u043d\u044b\u0435 \u0441\u043b\u043e\u0432\u0430"

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addTextInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {v0, v1, v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;Z)V

    const-string v2, "\u0417\u0430\u043f\u0440\u0435\u0449\u0451\u043d\u043d\u044b\u0435 \u0441\u043b\u043e\u0432\u0430 \u0432 \u043d\u0438\u043a\u0430\u0445"

    const-string v3, "\u041d\u0438\u043a; \u0440\u0430\u0437\u0434\u0435\u043b\u044f\u0439 \u0437\u0430\u043f\u044f\u0442\u043e\u0439, \u0442\u043e\u0447\u043a\u043e\u0439 \u0441 \u0437\u0430\u043f\u044f\u0442\u043e\u0439 \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u043d\u043e\u0441\u043e\u043c \u0441\u0442\u0440\u043e\u043a\u0438"

    const-string v4, "fotok.comment_filter.blocked_nicknames"

    invoke-static/range {v0 .. v5}, Ldev/fotok/bridge/FoTokCommentFilterUi;->addTextInput(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 89
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    invoke-static {v0, v9, v10}, Ldev/fotok/bridge/FoTokUi;->addGap(Landroid/content/Context;Landroid/widget/LinearLayout;I)V

    .line 113
    nop

    .line 118
    invoke-static {v5}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result p0

    .line 114
    const-string v1, "\u0418\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u043e\u0433\u043e \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u044f \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u0432"

    const/16 v2, 0xc

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, p0, v3}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p0

    .line 120
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 121
    invoke-virtual {v9, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 124
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    return-object v7
.end method

.method private static toolbar(Landroid/app/Activity;Z)Landroid/view/View;
    .registers 9

    .line 218
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 219
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 220
    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 221
    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->statusBarHeight(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 223
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 226
    const/16 v5, 0x38

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 227
    const/4 v5, 0x4

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v5, v3, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    nop

    .line 230
    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    const-string v5, "\u2039"

    const/16 v6, 0x24

    invoke-static {p0, v5, v6, v4, v3}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    .line 231
    const/16 v5, 0x30

    invoke-static {p0, v5}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 232
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumWidth(I)V

    .line 233
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 234
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 235
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 236
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 237
    invoke-static {p0, v4}, Ldev/fotok/bridge/FoTokUi;->applySelectableForeground(Landroid/content/Context;Landroid/view/View;)V

    .line 238
    new-instance v5, Ldev/fotok/bridge/FoTokActivityFinishClick;

    invoke-direct {v5, p0}, Ldev/fotok/bridge/FoTokActivityFinishClick;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 241
    nop

    .line 246
    invoke-static {p1}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v4

    .line 242
    const-string v5, "\u0424\u0438\u043b\u044c\u0442\u0440\u0430\u0446\u0438\u044f \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u0432"

    const/16 v6, 0x14

    invoke-static {p0, v5, v6, v4, v1}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 248
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokUi;->toolbarDivider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    return-object v0
.end method
