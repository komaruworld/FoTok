.class public final Ldev/fotok/bridge/FoTokResources;
.super Ljava/lang/Object;
.source "FoTokResources.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInnerPushString(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    invoke-static {p0, p1, v0}, Ldev/fotok/bridge/FoTokResources;->getStringOrFallback(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getStringOrFallback(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;
    .registers 4

    :try_start
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start .. :try_end} :missing_resource

    return-object v0

    :missing_resource
    return-object p2
.end method

# Raw icon IDs shift in every TikTok release, so icons are resolved by name.
.method public static rawIcon(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 5

    if-eqz p0, :fallback

    if-eqz p1, :fallback

    :try_start
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "raw"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :fallback

    if-eqz v0, :fallback

    return v0

    :fallback
    return p2
.end method

.method public static rawIcon(Ljava/lang/String;I)I
    .registers 3

    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0, p1}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method
