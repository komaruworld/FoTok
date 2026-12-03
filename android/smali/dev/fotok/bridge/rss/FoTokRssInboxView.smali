.class public final Ldev/fotok/bridge/FoTokRssInboxView;
.super Ljava/lang/Object;
.source "FoTokRssInboxView.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachInboxRow(Ljava/lang/Object;Landroid/view/View;)V
    .registers 13

    if-eqz p1, :done

    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssInboxView;->findTarget(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object p0

    if-eqz p0, :done

    const-string v0, "fotok_rss_inbox_row"

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :done

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :done

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :done

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssPerson;->displayName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRssPrefs;->getPendingUnread(Landroid/content/Context;)I

    move-result v3

    const-string v4, "fotok.rss.synthetic.messages"

    const-string v5, ""

    invoke-static {v1, v4, v5}, Ldev/fotok/bridge/FoTokRssPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Ldev/fotok/bridge/FoTokRssInboxView;->previewText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :build_row
    invoke-static {v1}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    invoke-static {v1, v6}, Ldev/fotok/bridge/FoTokUi;->styleInteractiveRow(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {v5}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v0, 0x10

    invoke-static {v1, v0}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v0

    const/16 v8, 0xa

    invoke-static {v1, v8}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v6, v0, v8, v0, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v5}, Ldev/fotok/bridge/FoTokUi;->getTextPrimaryColor(Z)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v1, v2, v10, v9, v8}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v5}, Ldev/fotok/bridge/FoTokUi;->getTextSecondaryColor(Z)I

    move-result v2

    const/16 v5, 0xd

    invoke-static {v1, v4, v5, v2, v7}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-lez v3, :add_to_root

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, -0x1

    const/16 v3, 0xe

    invoke-static {v1, v0, v3, v2, v8}, Ldev/fotok/bridge/FoTokUi;->text(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0xff

    const/16 v3, 0x2d

    const/16 v4, 0x55

    invoke-static {v2, v3, v4}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result v2

    const/16 v3, 0xc

    invoke-static {v1, v2, v3}, Ldev/fotok/bridge/FoTokUi;->background(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x6

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :add_to_root
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-gtz v0, :measure

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    if-gtz v0, :measure

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    if-eqz v10, :measure

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    if-eqz v10, :measure

    iget v0, v10, Landroid/util/DisplayMetrics;->widthPixels:I

    :measure
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    const/4 v2, 0x0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-virtual {v6, v3, v4}, Landroid/view/View;->measure(II)V

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {v6, v2, v2, v0, v4}, Landroid/view/View;->layout(IIII)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    :log
    const-string v0, "FoTokRss"

    const-string v1, "RSS: inbox view row attached"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method

.method private static entryName(Landroid/view/View;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-lez v1, :done

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v1

    :done
    return-object v0
.end method

.method private static findTarget(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :done

    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxView;->entryName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "k6m"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :children

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0

    :children
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    :loop
    if-ge v1, v2, :done

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Ldev/fotok/bridge/FoTokRssInboxView;->findTarget(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v4

    if-eqz v4, :next

    return-object v4

    :next
    add-int/lit8 v1, v1, 0x1

    goto :loop

    :done
    return-object v0
.end method

.method private static latestTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssInboxView;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :find_line

    return-object v0

    :find_line
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :slice

    goto :parse

    :slice
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :parse
    :try_start
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "title"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldev/fotok/bridge/FoTokRssInboxView;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :description

    return-object v2

    :description
    const-string v2, "description"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v1

    :done
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssInboxView;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static previewText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRssPrefs;->channelDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :done

    invoke-static {p1}, Ldev/fotok/bridge/FoTokRssInboxView;->latestTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRssInboxView;->textOrEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :done

    const-string v0, "FoTok news"

    :done
    return-object v0
.end method

.method private static textOrEmpty(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :empty

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :empty
    const-string p0, ""

    return-object p0
.end method
