.class public final Ldev/fotok/bridge/FoTokAvatarDownload;
.super Ljava/lang/Object;
.source "FoTokAvatarDownload.java"

.field private static final BUTTON_TAG:Ljava/lang/String; = "fotok_avatar_download"

.field private static final TAG:Ljava/lang/String; = "FoTokAvatar"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

# Scan every branch: theme and transition wrappers can precede the avatar layout.
.method private static findCloseIcon(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    const-string v2, "com.bytedance.tux.icon.TuxIconView"

    :icons
    if-ge v1, v0, :groups_start
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :next_icon
    return-object v3

    :next_icon
    add-int/lit8 v1, v1, 0x1
    goto :icons

    :groups_start
    const/4 v1, 0x0

    :groups
    if-ge v1, v0, :none
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroid/view/ViewGroup;
    if-eqz v4, :next_group
    check-cast v3, Landroid/view/ViewGroup;
    invoke-static {v3}, Ldev/fotok/bridge/FoTokAvatarDownload;->findCloseIcon(Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :next_group
    return-object v3

    :next_group
    add-int/lit8 v1, v1, 0x1
    goto :groups

    :none
    const/4 v0, 0x0
    return-object v0
.end method

# Returns the child's top offset inside the ancestor, including system insets.
.method private static topInside(Landroid/view/View;Landroid/view/View;)I
    .registers 6

    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v2, v0, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v0, 0x1

    aget v3, v1, v0

    aget v0, v2, v0

    sub-int/2addr v3, v0

    if-gtz v3, :done

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v3

    :done
    return v3
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 5

    if-eqz p0, :done

    :try_start
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.ss.android.ugc.profile.business.ur.enlarge.EnlargeAvatarActivity"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :target_activity

    const-string v1, "com.ss.android.ugc.profile.business.ur.enlarge.EnlargeAvatarOptActivity"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :done

    :target_activity
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :done

    new-instance v1, Ldev/fotok/bridge/FoTokAvatarAttachRunnable;

    invoke-direct {v1, p0}, Ldev/fotok/bridge/FoTokAvatarAttachRunnable;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-void

    :catchall
    move-exception v0

    const-string v1, "FoTokAvatar"

    const-string v2, "Unable to schedule avatar download button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static attachNow(Landroid/app/Activity;)V
    .registers 16

    if-eqz p0, :done

    :try_start
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    instance-of v0, v3, Landroid/widget/FrameLayout;

    if-eqz v0, :done

    check-cast v3, Landroid/widget/FrameLayout;

    const-string v0, "fotok_avatar_download"

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :done

    invoke-static {v3}, Ldev/fotok/bridge/FoTokAvatarDownload;->findCloseIcon(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :done

    const-string v0, "user_key"

    invoke-virtual {v5, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v4

    if-eqz v4, :done

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v6

    if-gtz v6, :width_ready

    const/16 v0, 0x18

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAvatarDownload;->dp(Landroid/content/Context;I)I

    move-result v6

    :width_ready
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v7

    if-gtz v7, :height_ready

    const/16 v0, 0x18

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAvatarDownload;->dp(Landroid/content/Context;I)I

    move-result v7

    :height_ready
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v8

    if-gtz v8, :margin_ready

    const/16 v0, 0x14

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokAvatarDownload;->dp(Landroid/content/Context;I)I

    move-result v8

    :margin_ready
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const-string v0, "fotok_avatar_download"

    invoke-virtual {v9, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const-string v0, "Скачать аватарку"

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v11, 0x0

    invoke-virtual {v9, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v9, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v9, v11}, Landroid/view/View;->setMinimumWidth(I)V

    invoke-virtual {v9, v11}, Landroid/view/View;->setMinimumHeight(I)V

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v10

    const-string v0, "stat_sys_download_done"

    const-string v1, "drawable"

    const-string v12, "android"

    invoke-virtual {v10, v0, v1, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    if-nez v13, :system_icon_ready

    const-string v0, "stat_sys_download"

    invoke-virtual {v10, v0, v1, v12}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    if-eqz v13, :done

    :system_icon_ready
    invoke-virtual {v10, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :done

    invoke-virtual {v10}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    const/4 v0, -0x1

    invoke-virtual {v10, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v9}, Landroid/view/View;->invalidate()V

    new-instance v11, Ldev/fotok/bridge/FoTokAvatarDownloadClick;

    invoke-direct {v11, p0, v4}, Ldev/fotok/bridge/FoTokAvatarDownloadClick;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-virtual {v9, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/view/View;->setId(I)V

    # Overlay the content frame so the button mirrors the close icon in both
    # the RelativeLayout and the ConstraintLayout avatar screens.
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const v11, 0x800035

    invoke-direct {v10, v6, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokAvatarDownload;->topInside(Landroid/view/View;Landroid/view/View;)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v10, v12, v11, v8, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v10, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v3, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v9}, Landroid/view/View;->bringToFront()V

    const-string v0, "FoTokAvatar"

    const-string v1, "Avatar download button attached"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :done
    return-void

    :catchall
    move-exception v0

    const-string v1, "FoTokAvatar"

    const-string v2, "Unable to attach avatar download button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
