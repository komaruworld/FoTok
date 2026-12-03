.class final Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;
.super Ljava/lang/Object;
.source "FoTokGifEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokGifEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ColorBox"
.end annotation

.field private blueMax:I

.field private blueMin:I

.field private greenMax:I

.field private greenMin:I

.field private final points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;",
            ">;"
        }
    .end annotation
.end field

.field private redMax:I

.field private redMin:I

.field private weight:J

.method constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;",
            ">;)V"
        }
    .end annotation

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    iput-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->points:Ljava/util/List;

    .line 163
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->updateBounds()V

    .line 164
    return-void
.end method

.method private updateBounds()V
    .registers 7

    .line 237
    const/16 v0, 0xff

    iput v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    iput v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    iput v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    .line 238
    const/4 v0, 0x0

    iput v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    iput v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    iput v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    .line 239
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    .line 240
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;

    .line 241
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->red:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$000(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    .line 242
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->red:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$000(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    .line 243
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->green:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$200(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    .line 244
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->green:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$200(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    .line 245
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->blue:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$300(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    .line 246
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->blue:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$300(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    .line 247
    iget-wide v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I
    invoke-static {v1}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$100(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v1

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    .line 248
    goto :goto_19

    .line 249
    :cond_78
    return-void
.end method

.method public averageColor()I
    .registers 13

    .line 167
    nop

    .line 168
    nop

    .line 169
    nop

    .line 170
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    move-wide v5, v3

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;

    .line 171
    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->red:I
    invoke-static {v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$000(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v8

    int-to-long v8, v8

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I
    invoke-static {v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$100(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v10

    int-to-long v10, v10

    mul-long/2addr v8, v10

    add-long/2addr v1, v8

    .line 172
    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->green:I
    invoke-static {v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$200(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v8

    int-to-long v8, v8

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I
    invoke-static {v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$100(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v10

    int-to-long v10, v10

    mul-long/2addr v8, v10

    add-long/2addr v3, v8

    .line 173
    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->blue:I
    invoke-static {v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$300(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v8

    int-to-long v8, v8

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I
    invoke-static {v7}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$100(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v7

    int-to-long v10, v7

    mul-long/2addr v8, v10

    add-long/2addr v5, v8

    .line 174
    goto :goto_d

    .line 175
    :cond_3e
    iget-wide v7, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    div-long/2addr v1, v7

    long-to-int v0, v1

    .line 176
    iget-wide v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    div-long/2addr v3, v1

    long-to-int v1, v3

    .line 177
    iget-wide v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    div-long/2addr v5, v2

    long-to-int v2, v5

    .line 178
    shl-int/lit8 v0, v0, 0x10

    const/high16 v3, -0x1000000

    or-int/2addr v0, v3

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    or-int/2addr v0, v2

    return v0
.end method

.method public canSplit()Z
    .registers 4

    .line 182
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->points:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1c

    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    if-gt v0, v2, :cond_1b

    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    if-gt v0, v2, :cond_1b

    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    if-le v0, v2, :cond_1c

    :cond_1b
    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    return v1
.end method

.method public score()J
    .registers 8

    .line 187
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    sub-int/2addr v0, v1

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    sub-int/2addr v1, v2

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    iget v3, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 188
    iget-wide v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    int-to-long v3, v0

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    mul-long/2addr v1, v3

    return-wide v1
.end method

.method public split()[Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;
    .registers 13

    .line 192
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    sub-int/2addr v0, v1

    .line 193
    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    sub-int/2addr v1, v2

    .line 194
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    iget v3, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    sub-int/2addr v2, v3

    .line 196
    const/4 v3, 0x1

    if-lt v0, v1, :cond_16

    if-lt v0, v2, :cond_16

    .line 197
    const/4 v0, 0x0

    goto :goto_1b

    .line 198
    :cond_16
    if-lt v1, v2, :cond_1a

    .line 199
    move v0, v3

    goto :goto_1b

    .line 201
    :cond_1a
    const/4 v0, 0x2

    .line 203
    :goto_1b
    if-nez v0, :cond_20

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMin:I

    goto :goto_27

    :cond_20
    if-ne v0, v3, :cond_25

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMin:I

    goto :goto_27

    :cond_25
    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMin:I

    .line 204
    :goto_27
    if-nez v0, :cond_2c

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->redMax:I

    goto :goto_33

    :cond_2c
    if-ne v0, v3, :cond_31

    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->greenMax:I

    goto :goto_33

    :cond_31
    iget v2, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->blueMax:I

    .line 206
    :goto_33
    const/16 v3, 0x100

    new-array v3, v3, [J

    .line 207
    iget-object v4, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->points:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_58

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;

    .line 208
    invoke-virtual {v5, v0}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->channel(I)I

    move-result v6

    aget-wide v7, v3, v6

    # getter for: Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->count:I
    invoke-static {v5}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->access$100(Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;)I

    move-result v5

    int-to-long v9, v5

    add-long/2addr v7, v9

    aput-wide v7, v3, v6

    .line 209
    goto :goto_3d

    .line 210
    :cond_58
    iget-wide v4, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->weight:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    const-wide/16 v6, 0x2

    div-long/2addr v4, v6

    .line 211
    nop

    .line 212
    nop

    .line 213
    const-wide/16 v6, 0x0

    move-wide v7, v6

    move v6, v1

    :goto_66
    if-ge v1, v2, :cond_77

    .line 214
    aget-wide v9, v3, v1

    add-long/2addr v7, v9

    .line 215
    nop

    .line 216
    cmp-long v6, v7, v4

    if-ltz v6, :cond_71

    .line 217
    goto :goto_78

    .line 213
    :cond_71
    add-int/lit8 v6, v1, 0x1

    move v11, v6

    move v6, v1

    move v1, v11

    goto :goto_66

    :cond_77
    move v1, v6

    .line 221
    :goto_78
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 222
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 223
    iget-object v4, p0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;->points:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_88
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;

    .line 224
    invoke-virtual {v5, v0}, Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;->channel(I)I

    move-result v6

    if-gt v6, v1, :cond_9e

    .line 225
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    .line 227
    :cond_9e
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    :goto_a1
    goto :goto_88

    .line 230
    :cond_a2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_be

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_af

    goto :goto_be

    .line 233
    :cond_af
    new-instance v0, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    invoke-direct {v0, v2}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;-><init>(Ljava/util/List;)V

    new-instance v1, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    invoke-direct {v1, v3}, Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;-><init>(Ljava/util/List;)V

    filled-new-array {v0, v1}, [Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;

    move-result-object v0

    return-object v0

    .line 231
    :cond_be
    :goto_be
    const/4 v0, 0x0

    return-object v0
.end method
