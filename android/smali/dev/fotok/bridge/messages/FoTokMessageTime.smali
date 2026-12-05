.class public final Ldev/fotok/bridge/FoTokMessageTime;
.super Landroid/text/style/CharacterStyle;

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/text/style/CharacterStyle;-><init>()V
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 1
    invoke-virtual {p1}, Landroid/graphics/Paint;->getAlpha()I
    move-result v0
    mul-int/lit8 v0, v0, 0x3
    div-int/lit8 v0, v0, 0x4
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public static append(Landroid/text/SpannableString;J)Landroid/text/SpannableString;
    .locals 6
    const-wide/16 v0, 0x0
    cmp-long v0, p1, v0
    if-lez v0, :original
    invoke-virtual {p0}, Landroid/text/SpannableString;->length()I
    move-result v2
    if-eqz v2, :original
    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :original
    const-string v1, "fotok"
    const/4 v3, 0x0
    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "fotok.messages.inline_time"
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v1, :original
    const-string v1, "fotok.enabled"
    const/4 v3, 0x1
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :original

    new-instance v0, Landroid/text/SpannableStringBuilder;
    invoke-direct {v0, p0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V
    const-string v1, "\n"
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    add-int/lit8 v2, v2, 0x1
    const-string v1, "HH:mm"
    invoke-static {v1, p1, p2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I
    move-result v3
    const/16 v4, 0x21
    new-instance v1, Landroid/text/style/RelativeSizeSpan;
    const v5, 0x3f29999a
    invoke-direct {v1, v5}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    new-instance v1, Ldev/fotok/bridge/FoTokMessageTime;
    invoke-direct {v1}, Ldev/fotok/bridge/FoTokMessageTime;-><init>()V
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    new-instance v1, Landroid/text/style/AlignmentSpan$Standard;
    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;
    invoke-direct {v1, v5}, Landroid/text/style/AlignmentSpan$Standard;-><init>(Landroid/text/Layout$Alignment;)V
    const/16 v4, 0x33
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    new-instance p0, Landroid/text/SpannableString;
    invoke-direct {p0, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
    :original
    return-object p0
.end method
