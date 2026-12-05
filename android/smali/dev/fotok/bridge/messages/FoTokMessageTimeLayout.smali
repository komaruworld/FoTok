.class public final Ldev/fotok/bridge/FoTokMessageTimeLayout;
.super Ljava/lang/Object;
.source "FoTokMessageTimeLayout.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static draw(Landroid/view/View;Landroid/graphics/Canvas;Landroid/text/Layout;)V
    .registers 11

    invoke-virtual {p2}, Landroid/text/Layout;->getLineCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p0

    sub-int/2addr v2, p0

    if-lt v0, v1, :cond_c1

    if-lez v2, :cond_c1

    invoke-virtual {p2}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    instance-of p0, p0, Landroid/text/Spanned;

    if-eqz p0, :cond_c1

    invoke-virtual {p2, v0}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result p0

    if-eqz p0, :cond_28

    goto/16 :goto_c1

    :cond_28
    invoke-virtual {p2}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    check-cast p0, Landroid/text/Spanned;

    invoke-virtual {p2, v0}, Landroid/text/Layout;->getLineStart(I)I

    move-result v3

    invoke-virtual {p2, v0}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v4

    if-eq v3, v4, :cond_bd

    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v5

    if-ne v4, v5, :cond_bd

    if-eqz v3, :cond_bd

    add-int/lit8 v5, v3, -0x1

    invoke-interface {p0, v5}, Landroid/text/Spanned;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-eq v5, v6, :cond_4b

    goto :goto_bd

    :cond_4b
    const-class v5, Ldev/fotok/bridge/FoTokMessageTime;

    invoke-interface {p0, v3, v4, v5}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ldev/fotok/bridge/FoTokMessageTime;

    array-length v6, v5

    if-ne v6, v1, :cond_b9

    const/4 v1, 0x0

    aget-object v6, v5, v1

    invoke-interface {p0, v6}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    if-ne v6, v3, :cond_b9

    aget-object v3, v5, v1

    invoke-interface {p0, v3}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result p0

    if-eq p0, v4, :cond_68

    goto :goto_b9

    :cond_68
    int-to-float p0, v2

    invoke-virtual {p2, v0}, Landroid/text/Layout;->getLineRight(I)F

    move-result v3

    sub-float/2addr p0, v3

    const/4 v3, 0x0

    cmpl-float v4, p0, v3

    if-nez v4, :cond_77

    invoke-virtual {p2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_77
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {p2, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    :try_start_83
    iget v6, v4, Landroid/graphics/Rect;->left:I

    iget v7, v4, Landroid/graphics/Rect;->top:I

    iget v4, v4, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1, v6, v7, v4, v0}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-virtual {p2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V
    :try_end_92
    .catchall {:try_start_83 .. :try_end_92} :catchall_b4

    :cond_92
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    nop

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    :try_start_9a
    invoke-virtual {p2}, Landroid/text/Layout;->getHeight()I

    move-result v5

    invoke-virtual {p1, v1, v0, v2, v5}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    move-result v0

    if-eqz v0, :cond_aa

    invoke-virtual {p1, p0, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V
    :try_end_aa
    .catchall {:try_start_9a .. :try_end_aa} :catchall_af

    :cond_aa
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    nop

    return-void

    :catchall_af
    move-exception p0

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw p0

    :catchall_b4
    move-exception p0

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw p0

    :cond_b9
    :goto_b9
    invoke-virtual {p2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_bd
    :goto_bd
    invoke-virtual {p2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_c1
    :goto_c1
    invoke-virtual {p2, p1}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method
