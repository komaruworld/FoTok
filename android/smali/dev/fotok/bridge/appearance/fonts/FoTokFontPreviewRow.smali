.class public final Ldev/fotok/bridge/FoTokFontPreviewRow;
.super Ljava/lang/Object;
.source "FoTokFontPreviewRow.java"

.method public static create(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :try_start
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch

    :catch
    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :dark

    const/16 v1, 0xf4

    invoke-static {v1, v1, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result v1

    goto :set_color

    :dark
    const/16 v1, 0x18

    invoke-static {v1, v1, v1}, Ldev/fotok/bridge/FoTokUi;->rgb(III)I

    move-result v1

    :set_color
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0x10

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0x10

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v3, 0x38

    invoke-static {p0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    return-object v0
.end method
