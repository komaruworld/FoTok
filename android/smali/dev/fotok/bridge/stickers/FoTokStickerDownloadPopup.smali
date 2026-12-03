.class public final Ldev/fotok/bridge/FoTokStickerDownloadPopup;
.super Ljava/lang/Object;
.source "FoTokStickerDownloadPopup.java"

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static wrap(Landroid/view/View;Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)Landroid/view/View;
    .locals 12

    :try_start
    if-eqz p0, :done

    if-eqz p1, :done

    if-eqz p2, :done

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Lcom/bytedance/tux/input/TuxTextView;

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct {v2, p1, v3, v4, v3}, Lcom/bytedance/tux/input/TuxTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const-string v4, "Скачать стикер"

    invoke-static {p1, v4}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, 0x7f0603ce

    invoke-virtual {v2, v4}, Lcom/bytedance/tux/input/TuxTextView;->setTextColorRes(I)V

    const/16 v4, 0x66

    invoke-virtual {v2, v4}, Lcom/bytedance/tux/input/TuxTextView;->setTuxFont(I)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    if-eqz v4, :default_layout

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    goto :have_layout

    :default_layout
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    :have_layout
    const/4 v4, 0x0

    iput v4, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    new-instance v6, Lcom/bytedance/tux/drawable/TuxIconDrawable;

    const-string v4, "icon_arrow_down_to_line"

    const v7, 0x7f0101c8

    invoke-static {p1, v4, v7}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    invoke-direct {v6, p1, v4}, Lcom/bytedance/tux/drawable/TuxIconDrawable;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x41600000    # 14.0f

    mul-float v8, v8, v7

    const/high16 v9, 0x3f000000    # 0.5f

    add-float v8, v8, v9

    float-to-int v8, v8

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v5, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iput v8, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v2, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x41a00000    # 20.0f

    mul-float v8, v8, v7

    const/high16 v9, 0x3f000000    # 0.5f

    add-float v8, v8, v9

    float-to-int v8, v8

    invoke-virtual {v6, v8}, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LJII(I)V

    invoke-virtual {v6, v8}, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LJ(I)V

    const v9, 0x7f0603ce

    invoke-virtual {v6, v9, p1}, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LJI(ILandroid/content/Context;)V

    invoke-virtual {v6}, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LIZJ()I

    move-result v9

    invoke-virtual {v6}, Lcom/bytedance/tux/drawable/TuxIconDrawable;->LIZIZ()I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v6, v11, v11, v9, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v9

    const/4 v10, 0x1

    if-ne v9, v10, :left_to_right

    invoke-virtual {v2, v3, v3, v6, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :have_icon

    :left_to_right
    invoke-virtual {v2, v6, v3, v3, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :have_icon
    const/high16 v8, 0x41000000    # 8.0f

    mul-float v8, v8, v7

    const/high16 v9, 0x3f000000    # 0.5f

    add-float v8, v8, v9

    float-to-int v8, v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    new-instance v9, Ldev/fotok/bridge/FoTokStickerDownloadClick;

    invoke-direct {v9, p1, p2}, Ldev/fotok/bridge/FoTokStickerDownloadClick;-><init>(Landroid/content/Context;Lcom/ss/android/ugc/aweme/comment/model/CommentStickerStruct;)V

    invoke-virtual {v2, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "FoTokStickerDownload"

    const-string v2, "Sticker quick popup download action prepared"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    return-object v0

    :catch
    move-exception v0

    const-string v1, "FoTokStickerDownload"

    const-string v2, "Unable to wrap sticker popup"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-object p0
.end method
