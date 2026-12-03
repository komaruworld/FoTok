.class public final Ldev/fotok/bridge/FoTokSettingsIcon;
.super Ljava/lang/Object;
.source "FoTokSettingsIcon.java"

.field private static final RESOURCE_ID:I = 0x7f01ff00

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static resolve(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 8

    const v0, 0x7f01ff00

    if-ne p1, v0, :resolve_pack_icon

    new-instance p2, Ldev/fotok/bridge/FoTokLogoDrawable;

    invoke-direct {p2}, Ldev/fotok/bridge/FoTokLogoDrawable;-><init>()V

    return-object p2

    :resolve_pack_icon
    if-eqz p0, :return_original
    if-eqz p2, :return_original

    instance-of v0, p2, Landroid/graphics/drawable/Animatable;
    if-nez v0, :return_original
    instance-of v0, p2, Landroid/graphics/drawable/StateListDrawable;
    if-nez v0, :return_original
    instance-of v0, p2, Ldev/fotok/bridge/FoTokSettingsIconDrawable;
    if-nez v0, :return_original
    instance-of v0, p2, Lcom/bytedance/tux/drawable/TuxIconDrawable;
    if-nez v0, :return_original

    :try_start_resolve
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokIconRoles;->forResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :return_original
    move-object v0, v1

    new-instance v1, Ldev/fotok/bridge/FoTokSettingsIconDrawable;

    invoke-direct {v1, p0, v0, p2}, Ldev/fotok/bridge/FoTokSettingsIconDrawable;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    :try_end_resolve
    .catchall {:try_start_resolve .. :try_end_resolve} :resolve_failed

    return-object v1

    :resolve_failed
    move-exception v0

    :return_original
    return-object p2
.end method

.method public static resolve(ILandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 4

    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    invoke-static {v0, p0, p1}, Ldev/fotok/bridge/FoTokSettingsIcon;->resolve(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public static resourceId()I
    .registers 1

    const v0, 0x7f01ff00

    return v0
.end method
