.class public final Ldev/fotok/bridge/FoTokIconPackAsset;
.super Ljava/lang/Object;
.source "FoTokIconPackAsset.java"

.field private static CACHED_PACK:Ljava/lang/String;

.field private static final ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/widget/ImageView;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final ORIGINAL_SCALE_TYPES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/widget/ImageView;",
            "Landroid/widget/ImageView$ScaleType;",
            ">;"
        }
    .end annotation
.end field

.field public static final PACK_DEFAULT:Ljava/lang/String; = "default"

.field public static final PACK_FONT_AWESOME:Ljava/lang/String; = "fontawesome"

.field private static final PACK_KEY:Ljava/lang/String; = "fotok.icon.pack"

.field public static final PACK_MATERIAL:Ljava/lang/String; = "material"

.field public static final PACK_SIMPLE:Ljava/lang/String; = "simple"

.field public static final PACK_SOLAR:Ljava/lang/String; = "solar"

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_SCALE_TYPES:Ljava/util/WeakHashMap;

    const/4 v0, 0x0

    sput-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->CACHED_PACK:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyColor(Landroid/widget/ImageView;Ldev/fotok/bridge/FoTokIconDrawable;)V
    .registers 5

    :try_start_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getImageTintList()Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    invoke-virtual {p1, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->setColor(I)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_17

    return-void

    :cond_16
    goto :goto_18

    :catchall_17
    move-exception v0

    :goto_18
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->nearbyTextColor(Landroid/view/View;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Ldev/fotok/bridge/FoTokIconDrawable;->setColor(I)V

    :cond_25
    return-void
.end method

.method public static applyPack(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->normalizePack(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Ldev/fotok/bridge/FoTokIconPackAsset;->CACHED_PACK:Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.icon.pack"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u044b"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFont;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static applyToTree(Landroid/app/Activity;Landroid/view/View;)V
    .registers 4

    if-eqz p0, :done

    if-eqz p1, :done

    instance-of v0, p0, Ldev/fotok/bridge/FoTokSettingsActivity;

    if-eqz v0, :read_selected_pack

    goto :done

    :read_selected_pack
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedPack(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyToTreeWithPack(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    return-void

    :done
    return-void
.end method

.method private static applyToTreeWithPack(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    .registers 5

    if-eqz p0, :done

    if-eqz p1, :done

    invoke-static {p0, p1, p2}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyToView(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :visit_children

    return-void

    :visit_children
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :child_loop
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :done

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {p0, v1, p2}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyToTreeWithPack(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :child_loop

    :done
    return-void
.end method

.method private static applyToView(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    .registers 6

    instance-of v0, p0, Ldev/fotok/bridge/FoTokSettingsActivity;

    if-eqz v0, :check_image_view

    return-void

    :check_image_view
    instance-of v0, p1, Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    check-cast p1, Landroid/widget/ImageView;

    const-string v0, "default"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->restoreOriginal(Landroid/widget/ImageView;)V

    return-void

    :cond_13
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_68

    instance-of v2, v1, Ldev/fotok/bridge/FoTokSettingsIconDrawable;
    if-nez v2, :cond_68

    # Tux applies the exact resource variant, tint and dimensions inside its own drawable.
    instance-of v2, v1, Lcom/bytedance/tux/drawable/TuxIconDrawable;
    if-nez v2, :cond_68

    instance-of v2, v1, Landroid/graphics/drawable/Animatable;
    if-nez v2, :cond_68

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->slotForView(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_68

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->isStockOnlySlot(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :check_protected_target

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->restoreOriginal(Landroid/widget/ImageView;)V

    return-void

    :check_protected_target

    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->isProtectedTarget(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_68

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokIconRoles;->fits(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2a

    goto :goto_68

    :cond_2a
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of v1, p0, Ldev/fotok/bridge/FoTokIconDrawable;

    if-eqz v1, :cond_3c

    move-object v2, p0

    check-cast v2, Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-virtual {v2, p2, v0}, Ldev/fotok/bridge/FoTokIconDrawable;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    check-cast p0, Ldev/fotok/bridge/FoTokIconDrawable;
    invoke-static {p1, p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyColor(Landroid/widget/ImageView;Ldev/fotok/bridge/FoTokIconDrawable;)V
    return-void

    :cond_3c
    if-nez v1, :cond_54

    sget-object v1, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_54

    sget-object v1, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, p0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_SCALE_TYPES:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_54
    new-instance p0, Ldev/fotok/bridge/FoTokIconDrawable;

    invoke-direct {p0, p2, v0}, Ldev/fotok/bridge/FoTokIconDrawable;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyColor(Landroid/widget/ImageView;Ldev/fotok/bridge/FoTokIconDrawable;)V

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {p1}, Landroid/widget/ImageView;->invalidate()V

    return-void

    :cond_68
    :goto_68
    invoke-static {p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->restoreOriginal(Landroid/widget/ImageView;)V

    return-void
.end method

.method private static prepareForImageAssignment(Landroid/widget/ImageView;)V
    .registers 2

    if-eqz p0, :done

    :try_start
    sget-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_SCALE_TYPES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView$ScaleType;

    if-eqz v0, :clear_original

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :clear_original
    sget-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end
    .catchall {:try_start .. :try_end} :catchall_prepare

    return-void

    :catchall_prepare
    move-exception v0

    :done
    return-void
.end method

.method public static setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    if-nez p0, :assign_drawable

    return-void

    :assign_drawable
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->prepareForImageAssignment(Landroid/widget/ImageView;)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :try_start_apply
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedPack(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p0, v1}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyToView(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    :try_end_apply
    .catchall {:try_start_apply .. :try_end_apply} :catchall_apply

    return-void

    :catchall_apply
    move-exception v0

    return-void
.end method

.method public static setImageResource(Landroid/widget/ImageView;I)V
    .registers 4

    if-nez p0, :assign_resource

    return-void

    :assign_resource
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->prepareForImageAssignment(Landroid/widget/ImageView;)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :try_start_apply
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-static {v0, p1, v1}, Ldev/fotok/bridge/FoTokSettingsIcon;->resolve(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eq p1, v1, :check_label
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void

    :check_label
    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedPack(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p0, v1}, Ldev/fotok/bridge/FoTokIconPackAsset;->applyToView(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V
    :try_end_apply
    .catchall {:try_start_apply .. :try_end_apply} :catchall_apply

    return-void

    :catchall_apply
    move-exception v0

    return-void
.end method

.method private static varargs containsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_12

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_12
    return v1
.end method

.method private static firstTextColor(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/Integer;
    .registers 6

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_46

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne v1, p1, :cond_e

    goto :goto_43

    :cond_e
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_36

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_36

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_36

    invoke-virtual {v2}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v2}, Landroid/widget/TextView;->getDrawableState()[I

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_36
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_43

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Ldev/fotok/bridge/FoTokIconPackAsset;->firstTextColor(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_43

    return-object v1

    :cond_43
    :goto_43
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_46
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isStockOnlySlot(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "bottom_create"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :stock_only

    const-string v0, "video_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :stock_only

    const-string v0, "profile_liked_heart"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :stock_only

    const-string v0, "profile_posts_grid"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :stock_only

    const/4 v0, 0x0

    return v0

    :stock_only
    const/4 v0, 0x1

    return v0
.end method

.method private static isProtectedTarget(Landroid/view/View;)Z
    .registers 13

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-eqz p0, :cond_56

    const/4 v2, 0x4

    if-ge v1, v2, :cond_56

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->resourceEntryName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_29

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_29
    invoke-static {v2}, Ldev/fotok/bridge/FoTokIconPackAsset;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "surfaceview"

    const-string v9, "video-adapted-wrapper"

    const-string v3, "avatar"

    const-string v4, "profile-photo"

    const-string v5, "\u0444\u043e\u0442\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    const-string v6, "thumbnail"

    const-string v7, "cover-image"

    const-string v10, "profile photo"

    const-string v11, "profile picture"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_47

    const/4 p0, 0x1

    return p0

    :cond_47
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_52

    check-cast p0, Landroid/view/View;

    goto :goto_53

    :cond_52
    const/4 p0, 0x0

    :goto_53
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_56
    return v0
.end method

.method private static nearbyTextColor(Landroid/view/View;)Ljava/lang/Integer;
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x0

    :goto_5
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1c

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1c

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->firstTextColor(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_15

    return-object v2

    :cond_15
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5f

    const/16 v1, 0x2d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalizePack(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "material"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :valid

    const-string v0, "simple"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :valid

    const-string v0, "fontawesome"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :valid

    const-string v0, "solar"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :valid

    const-string p0, "default"

    return-object p0

    :valid
    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static resourceEntryName(Landroid/view/View;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    :try_start_2
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_a

    goto :goto_12

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    :goto_12
    return-object v0

    :catchall_13
    move-exception p0

    return-object v0
.end method

.method private static restoreOriginal(Landroid/widget/ImageView;)V
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    sget-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_DRAWABLES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    sget-object v0, Ldev/fotok/bridge/FoTokIconPackAsset;->ORIGINAL_SCALE_TYPES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView$ScaleType;

    if-eqz v0, :cond_21

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    :cond_21
    invoke-virtual {p0}, Landroid/widget/ImageView;->invalidate()V

    return-void
.end method

.method public static selectedName(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->selectedPack(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "material"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "Material Symbols"

    return-object p0

    :cond_f
    const-string v0, "simple"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string p0, "Simple Icons + Material UI"

    return-object p0

    :cond_1a
    const-string v0, "fontawesome"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_solar

    const-string p0, "Font Awesome"

    return-object p0

    :check_solar
    const-string v0, "solar"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :default_name

    const-string p0, "Solar Icons (480 Design)"

    return-object p0

    :default_name
    const-string p0, "\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u044b\u0435 TikTok-\u0438\u043a\u043e\u043d\u043a\u0438"

    return-object p0
.end method

.method public static selectedPack(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    const-string v0, "default"

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    sget-object v1, Ldev/fotok/bridge/FoTokIconPackAsset;->CACHED_PACK:Ljava/lang/String;

    if-eqz v1, :read_preferences

    return-object v1

    :read_preferences
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "fotok.icon.pack"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->normalizePack(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Ldev/fotok/bridge/FoTokIconPackAsset;->CACHED_PACK:Ljava/lang/String;

    return-object p0
.end method

.method private static slotForDescription(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackAsset;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_d

    return-object v1

    :cond_d
    const-string v0, "liked videos"

    const-string v2, "\u043f\u043e\u043d\u0440\u0430\u0432\u0438\u0432\u0448\u0438\u0435\u0441\u044f \u0432\u0438\u0434\u0435\u043e"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p0, "profile_liked_heart"

    return-object p0

    :cond_1e
    const-string v0, "profile views"

    const-string v2, "\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u044b \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const-string p0, "profile_views"

    return-object p0

    :cond_2f
    const-string v0, "profile menu"

    const-string v2, "\u043c\u0435\u043d\u044e \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    const-string v2, "profile_menu"

    if-eqz v0, :cond_40

    return-object v2

    :cond_40
    const-string v0, "\u0437\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u043d\u044b\u0435"

    const-string v3, "\u0437\u0430\u043a\u0440\u0435\u043f\u043b\u0451\u043d\u043d\u044b\u0435"

    const-string v4, "private videos"

    const-string v5, "\u043f\u0440\u0438\u0432\u0430\u0442\u043d\u044b\u0435 \u0432\u0438\u0434\u0435\u043e"

    filled-new-array {v4, v5, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_55

    const-string p0, "profile_private_lock"

    return-object p0

    :cond_55
    const-string v0, "creator tools"

    const-string v3, "\u0438\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b \u0430\u0432\u0442\u043e\u0440\u0430"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_66

    const-string p0, "creator_tools"

    return-object p0

    :cond_66
    const-string v0, "add this video to favorites"

    const-string v3, "\u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u044d\u0442\u043e \u0432\u0438\u0434\u0435\u043e \u0432 \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    const-string v3, "video_bookmark"

    if-eqz v0, :cond_77

    return-object v3

    :cond_77
    const-string v0, "home"

    const-string v4, "\u0433\u043b\u0430\u0432\u043d\u0430\u044f"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_88

    const-string p0, "bottom_home"

    return-object p0

    :cond_88
    const-string v0, "friends"
    const-string v4, "\u0434\u0440\u0443\u0437\u044c\u044f"
    filled-new-array {v0, v4}, [Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :check_discover
    const-string p0, "bottom_friends"
    return-object p0

    :check_discover
    const-string v0, "discover"
    const-string v4, "\u0438\u043d\u0442\u0435\u0440\u0435\u0441\u043d\u043e\u0435"
    filled-new-array {v0, v4}, [Ljava/lang/String;
    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9d

    const-string p0, "bottom_discover"

    return-object p0

    :cond_9d
    const-string v0, "create"

    const-string v4, "\u0441\u043e\u0437\u0434\u0430\u0442\u044c"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ae

    const-string p0, "bottom_create"

    return-object p0

    :cond_ae
    const-string v0, "inbox"

    const-string v4, "\u0432\u0445\u043e\u0434\u044f\u0449\u0438\u0435"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bf

    const-string p0, "bottom_inbox"

    return-object p0

    :cond_bf
    const-string v0, "profile"

    const-string v4, "\u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d0

    const-string p0, "bottom_profile"

    return-object p0

    :cond_d0
    const-string v0, "\u043f\u0440\u044f\u043c\u043e\u0439 \u044d\u0444\u0438\u0440"

    const-string v4, "\u0442\u0440\u0430\u043d\u0441\u043b\u044f\u0446\u0438\u044f"

    const-string v5, "live"

    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e3

    const-string p0, "top_live"

    return-object p0

    :cond_e3
    const-string v0, "search"

    const-string v4, "\u043f\u043e\u0438\u0441\u043a"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f4

    const-string p0, "top_search"

    return-object p0

    :cond_f4
    const-string v0, "\u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u0438"

    const-string v4, "\u0432\u0438\u0434\u0435\u043e"

    const-string v5, "posts"

    const-string v6, "publications"

    const-string v7, "videos"

    filled-new-array {v5, v6, v7, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0

    if-eqz v0, :cond_10b

    const-string p0, "profile_posts_grid"

    return-object p0

    :cond_10b
    const-string v0, "repost"

    const-string v4, "\u0440\u0435\u043f\u043e\u0441\u0442"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11c

    const-string p0, "profile_reposts"

    return-object p0

    :cond_11c
    const-string v0, "\u0438\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    const-string v4, "\u0432 \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    const-string v5, "favorites"

    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12f

    const-string p0, "profile_favorites_bookmark"

    return-object p0

    :cond_12f
    const-string v0, "\u043b\u0430\u0439\u043a"

    const-string v4, "\u043d\u0440\u0430\u0432\u0438\u0442\u0441\u044f"

    const-string v5, "like"

    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_142

    const-string p0, "video_like"

    return-object p0

    :cond_142
    const-string v0, "comment"

    const-string v4, "\u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_153

    const-string p0, "video_comment"

    return-object p0

    :cond_153
    const-string v0, "save video"

    const-string v4, "\u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0432\u0438\u0434\u0435\u043e"

    const-string v5, "bookmark"

    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_164

    return-object v3

    :cond_164
    const-string v0, "share"

    const-string v3, "\u043f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_175

    const-string p0, "video_share"

    return-object p0

    :cond_175
    const-string v0, "menu"

    const-string v3, "\u043c\u0435\u043d\u044e"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_184

    return-object v2

    :cond_184
    const-string v0, "close"

    const-string v2, "\u0437\u0430\u043a\u0440\u044b\u0442\u044c"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_195

    const-string p0, "common_close"

    return-object p0

    :cond_195
    const-string v0, "\u043c\u0435\u0441\u0442\u043e\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    const-string v2, "\u0430\u0434\u0440\u0435\u0441"

    const-string v3, "location"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a8

    const-string p0, "composer_location"

    return-object p0

    :cond_1a8
    const-string v0, "\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c"

    const-string v2, "\u0444\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u0438\u0438"

    const-string v3, "upload"

    const-string v4, "photos"

    filled-new-array {v3, v4, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1bd

    const-string p0, "composer_upload"

    return-object p0

    :cond_1bd
    const-string v0, "add person"

    const-string v2, "\u0434\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0447\u0435\u043b\u043e\u0432\u0435\u043a\u0430"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1ce

    const-string p0, "composer_person_add"

    return-object p0

    :cond_1ce
    const-string v0, "balance"

    const-string v2, "\u0431\u0430\u043b\u0430\u043d\u0441"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokIconPackAsset;->startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1df

    const-string p0, "balance_wallet"

    return-object p0

    :cond_1df
    return-object v1
.end method

.method private static slotForView(Landroid/view/View;)Ljava/lang/String;
    .registers 5

    nop

    const/4 v0, 0x0

    :view_loop
    const-string v1, ""

    if-eqz p0, :done

    const/4 v2, 0x4

    if-ge v0, v2, :done

    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :resolve_description

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :resolve_description
    invoke-static {v1}, Ldev/fotok/bridge/FoTokIconPackAsset;->slotForDescription(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :visit_parent

    return-object v1

    :visit_parent
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :clear_view

    check-cast p0, Landroid/view/View;

    goto :next_view

    :clear_view
    const/4 p0, 0x0

    :next_view
    add-int/lit8 v0, v0, 0x1

    goto :view_loop

    :done
    return-object v1
.end method

.method private static varargs startsWithAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 8

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_45

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_43

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_43

    :cond_40
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_43
    :goto_43
    const/4 p0, 0x1

    return p0

    :cond_45
    return v1
.end method
