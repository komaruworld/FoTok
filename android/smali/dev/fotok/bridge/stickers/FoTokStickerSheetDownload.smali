.class public final Ldev/fotok/bridge/FoTokStickerSheetDownload;
.super Ljava/lang/Object;
.source "FoTokStickerSheetDownload.java"

.field private static unifiedPreview:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copySaveStyle(LX/0CrK;LX/0CrK;)V
    .locals 2

    if-eqz p0, :done

    if-eqz p1, :done

    iget v0, p0, LX/0CrK;->LLLIIIIL:I

    invoke-virtual {p1, v0}, LX/0CrK;->setButtonVariant(I)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :copy_tint

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :copy_tint

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :copy_tint
    invoke-virtual {p0}, Landroid/view/View;->getBackgroundTintList()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Landroid/view/View;->getBackgroundTintMode()Landroid/graphics/PorterDuff$Mode;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :done
    return-void
.end method

.method public static attach(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V
    .locals 2

    const v0, 0x7f0a7204

    const v1, 0x7f0d0373

    invoke-static {p0, p1, v0, v1}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->attach(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;II)V

    return-void
.end method

.method public static attachCommentSheet(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V
    .locals 2

    const v0, 0x7f0a71c1

    const v1, 0x7f0d035f

    invoke-static {p0, p1, v0, v1}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->attach(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;II)V

    return-void
.end method

.method private static attach(Landroid/view/View;Lcom/ss/android/ugc/aweme/base/model/UrlModel;II)V
    .locals 10

    :try_start
    if-eqz p0, :done

    if-eqz p1, :done

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    instance-of v8, v7, LX/0CrK;

    if-eqz v8, :done

    check-cast v7, LX/0CrK;

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-eqz v1, :done

    check-cast v0, Landroid/widget/LinearLayout;

    const-string v1, "fotok_sticker_sheet_download"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    :find_button
    if-ge v3, v4, :create_button

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :next_button

    move-object v2, v5

    goto :configure_button

    :next_button
    add-int/lit8 v3, v3, 0x1

    goto :find_button

    :create_button
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, p3, v0, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :done

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :detached

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :detached
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/view/View;->setId(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :configure_button
    instance-of v0, v2, LX/0CrK;

    if-eqz v0, :done

    check-cast v2, LX/0CrK;

    invoke-static {v7, v2}, Ldev/fotok/bridge/FoTokStickerSheetDownload;->copySaveStyle(LX/0CrK;LX/0CrK;)V

    const-string v0, "Скачать"

    invoke-static {v0}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;

    invoke-direct {v1, v0, p1}, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;-><init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "FoTokStickerDownload"

    const-string v1, "Sticker sheet download button attached"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    const-string v1, "FoTokStickerDownload"

    const-string v2, "Unable to attach sticker sheet download button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method

# The chat sticker detail sheet binds its preview before its buttons, so the
# preview URLs are remembered for the Download button that is added below.
.method public static rememberUnifiedPreview(LX/0RWy;)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :store

    :try_start
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, LX/0RWy;->LIZIZ:Ljava/util/List;

    if-eqz v2, :single_url

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :single_url
    iget-object v2, p0, LX/0RWy;->LIZ:Ljava/lang/String;

    if-eqz v2, :urls_ready

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :urls_ready
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :store

    new-instance v3, Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    invoke-direct {v3}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;-><init>()V

    invoke-virtual {v3, v1}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUrlList(Ljava/util/List;)V

    iget-object v2, p0, LX/0RWy;->LIZJ:Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/ss/android/ugc/aweme/base/model/UrlModel;->setUri(Ljava/lang/String;)V

    move-object v0, v3
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :store

    :store
    sput-object v0, Ldev/fotok/bridge/FoTokStickerSheetDownload;->unifiedPreview:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    return-void
.end method

.method public static currentUnifiedPreview()Lcom/ss/android/ugc/aweme/base/model/UrlModel;
    .locals 1

    sget-object v0, Ldev/fotok/bridge/FoTokStickerSheetDownload;->unifiedPreview:Lcom/ss/android/ugc/aweme/base/model/UrlModel;

    return-object v0
.end method

.method public static attachUnified(Landroid/widget/LinearLayout;)V
    .locals 9

    :try_start
    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-eqz v0, :done

    const-string v1, "fotok_sticker_sheet_download"

    const/4 v2, 0x0

    :find_existing
    if-ge v2, v0, :create_button

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :done

    add-int/lit8 v2, v2, 0x1

    goto :find_existing

    # The first stock button is the neutral one (Share or the star icon).
    :create_button
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, LX/0CrK;

    if-eqz v3, :done

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, LX/0CrK;

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-direct {v4, v3, v5, v6, v7}, LX/0CrK;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, LX/0CrK;->setButtonVariant(I)V

    const-string v5, "Скачать"

    invoke-static {v5}, Ldev/fotok/bridge/FoTokLanguage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v5, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v6}, Ldev/fotok/bridge/FoTokStickerSheetDownloadClick;-><init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/base/model/UrlModel;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    const/4 v6, -0x2

    const/4 v7, 0x0

    instance-of v8, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v8, :layout_ready

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v5}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v7

    invoke-virtual {v5}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v8

    if-le v8, v7, :layout_ready

    move v7, v8

    :layout_ready
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {p0, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v0

    const-string v1, "FoTokStickerDownload"

    const-string v2, "Unable to attach unified sticker sheet download button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
