.class public final Ldev/fotok/bridge/FoTokDynamicColors;
.super Ljava/lang/Object;

.field public static volatile resources:Landroid/content/res/Resources;

.method public static init(Landroid/content/Context;)V
    .locals 3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1f
    if-lt v0, v1, :done
    invoke-static {p0}, Ldev/fotok/bridge/FoTokWallpaperTheme;->register(Landroid/content/Context;)V
    :done
    return-void
.end method

.method public static pageColor(Landroid/content/Context;)I
    .locals 4
    # Read the page background directly from this TikTok theme, including forced-dark contexts.
    new-instance v1, Landroid/util/TypedValue;
    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    const v2, __FOTOK_PAGE_ATTR__
    const/4 v3, 0x1
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result v0
    if-eqz v0, :missing
    iget v0, v1, Landroid/util/TypedValue;->type:I
    const/16 v2, 0x1c
    if-lt v0, v2, :missing
    const/16 v2, 0x1f
    if-gt v0, v2, :missing
    iget v0, v1, Landroid/util/TypedValue;->data:I
    return v0
    :missing
    const/4 v0, 0x0
    return v0
.end method

.method public static wallpaperPageColor(Z)I
    .locals 2
    const v0, __FOTOK_PAGE_ATTR__
    const/high16 v1, -0x1000000
    invoke-static {v0, p0, v1}, Ldev/fotok/bridge/FoTokDynamicColors;->color(IZI)I
    move-result v0
    return v0
.end method

.method public static resolve(ILjava/lang/Integer;Landroid/content/Context;)Ljava/lang/Integer;
    .locals 4
    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :original
    if-eqz p1, :original
    const/4 v3, 0x1
    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokDynamicColors;->tone(IZ)I
    move-result v1
    if-eqz v1, :original
    invoke-static {p2}, Ldev/fotok/bridge/FoTokDynamicColors;->pageColor(Landroid/content/Context;)I
    move-result v0
    if-eqz v0, :original
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I
    move-result v0
    const/16 v2, 0x80
    if-ge v0, v2, :light
    const/4 v3, 0x0
    :light
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-static {p0, v3, v1}, Ldev/fotok/bridge/FoTokDynamicColors;->color(IZI)I
    move-result v1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    :original
    return-object p1
.end method

.method public static color(IZI)I
    .locals 2
    sget-object v0, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;
    if-eqz v0, :original
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDynamicColors;->tone(IZ)I
    move-result v1
    if-eqz v1, :original
    :try_start
    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I
    move-result v0
    :try_end
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start .. :try_end} :missing
    const v1, 0xffffff
    and-int/2addr v0, v1
    const v1, -0x1000000
    and-int/2addr p2, v1
    or-int/2addr p2, v0
    :original
    return p2
    :missing
    move-exception v0
    return p2
.end method

.method public static compose(IZJ)J
    .locals 2
    const/16 v0, 0x20
    ushr-long v0, p2, v0
    long-to-int v0, v0
    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokDynamicColors;->color(IZI)I
    move-result v0
    int-to-long v0, v0
    const/16 p0, 0x20
    shl-long/2addr v0, p0
    return-wide v0
.end method

.method private static tone(IZ)I
    .locals 1
    sparse-switch p0, :tones
    const/4 v0, 0x0
    return v0
    # WALLPAPER_CASES
    :tones
    .sparse-switch
    # WALLPAPER_ENTRIES
    .end sparse-switch
.end method
