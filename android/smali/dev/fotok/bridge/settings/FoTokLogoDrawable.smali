.class public final Ldev/fotok/bridge/FoTokLogoDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "FoTokLogoDrawable.java"

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.method public constructor <init>()V
    .registers 8

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokLogoDrawable;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const v1, 0x43928106

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const v1, 0x43928106

    const/4 v2, 0x0

    const v3, 0x43c76560

    const v4, 0x38e96237

    const v5, 0x43e94979

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x43fcc000

    const v2, -0x4779f894

    const v3, 0x4404f937

    const v4, 0x41fa76fd

    const v5, 0x4404f937

    const v6, 0x42885d56

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x4404f937

    const v2, 0x42d21d2f

    const v3, 0x43fce20c

    const v4, 0x43085d71

    const v5, 0x43e94979

    const v6, 0x43085d71

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x438f3cee

    const v2, 0x43085d71

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x4382a3f8

    const v2, 0x43085d71

    const v3, 0x4328e666

    const v4, 0x431481cb

    const v5, 0x430ec5a2

    const v6, 0x43796106

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x430ce7ae

    const v2, 0x43824b23

    const v3, 0x430bf8d5

    const v4, 0x4388d4dd

    const v5, 0x430bf8d5

    const v6, 0x438ee70a

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x432e7fbe

    const v2, 0x4382c2b0

    const v3, 0x4353d2f2

    const v4, 0x437a5021

    const v5, 0x437bf333

    const v6, 0x437a5021

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x4404f937

    const v2, 0x437a5021

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x440f2000

    const v2, 0x437a5021

    const v3, 0x4414b073

    const v4, 0x43849efa

    const v5, 0x4414b073

    const v6, 0x439a9efa

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x4414b073

    const v2, 0x43b09efa

    const v3, 0x440e4e14

    const v4, 0x43b7ffbe

    const v5, 0x4404f937

    const v6, 0x43b7ffbe

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x43ba29ba

    const v2, 0x43b7ffbe

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x43ba29ba

    const v2, 0x44338ff0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x43ba29ba

    const v2, 0x443a6f0a

    const v3, 0x43ae4000

    const v4, 0x443ecf7d

    const v5, 0x439f19fc

    const v6, 0x443ecf7d

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x438ff419

    const v2, 0x443ecf7d

    const v3, 0x43840a5e

    const v4, 0x443a4f7d

    const v5, 0x43840a5e

    const v6, 0x44338ff0

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x43840a5e

    const v2, 0x44184f7d

    const v3, 0x438392f2

    const v4, 0x43c6024e

    const v5, 0x438392f2

    const v6, 0x43c6024e

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x438392f2

    const v2, 0x43b7ffbe

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x435ff47b

    const v2, 0x43b7ffbe

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x43270873

    const v2, 0x43b8774c

    const v3, 0x42eb276d

    const v4, 0x43d29e35

    const v5, 0x42eb276d

    const v6, 0x43ed3cac

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x42eb276d

    const v2, 0x4406f6b8

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const v1, 0x42eb276d

    const v2, 0x44116f7d

    const v3, 0x42c4fff3

    const v4, 0x44178ad1

    const v5, 0x426ee2b7

    const v6, 0x44178ad1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v1, 0x41a78b0f

    const v2, 0x44178ad1

    const v3, -0x48938c05

    const v4, 0x440f2f7d

    const/4 v5, 0x0

    const v6, 0x4406f6b8

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/4 v1, 0x0

    const v2, 0x438df7f0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v1, 0x0

    const v2, 0x42c9befa

    const v3, 0x43074e56

    const/4 v4, 0x0

    const v5, 0x43928106

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokLogoDrawable;->path:Landroid/graphics/Path;

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 11

    if-eqz p1, :done

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :done

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v4, :done

    int-to-float v3, v3

    int-to-float v4, v4

    const v5, 0x4414c000

    div-float v5, v3, v5

    const v6, 0x443f0000

    div-float v6, v4, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget v6, v2, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    const v7, 0x4414c000

    mul-float v7, v7, v5

    sub-float v7, v3, v7

    const/high16 v8, 0x40000000

    div-float v7, v7, v8

    add-float v6, v6, v7

    iget v7, v2, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    const v8, 0x443f0000

    mul-float v8, v8, v5

    sub-float v8, v4, v8

    const/high16 v4, 0x40000000

    div-float v8, v8, v4

    add-float v7, v7, v8

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v5, v5}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLogoDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokLogoDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :done
    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    const/16 v0, 0x18

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    const/16 v0, 0x18

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLogoDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokLogoDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
