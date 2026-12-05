.class public final Ldev/fotok/bridge/FoTokPaletteTable;
.super Ljava/lang/Object;


# static fields
.field private static final FIRST_PALETTE_ID:I = 0x106001d

.field private static final MAP_SIZE:I = 0xc

.field private static final PACKAGE:I = 0x200

.field private static final PALETTE_SIZE:I = 0x41

.field private static final STYLE_ID:I = 0x12

.field private static final TABLE:I = 0x2

.field private static final TYPE:I = 0x201

.field private static final TYPE_INT_COLOR_ARGB8:I = 0x1c

.field private static final TYPE_REFERENCE:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static chunkEnd(Ljava/nio/ByteBuffer;III)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sub-int/2addr p2, p1

    const/16 v0, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p2, v0, :cond_9

    move v0, v1

    goto :goto_a

    :cond_9
    move v0, v2

    :goto_a
    invoke-static {v0}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v0

    add-int/lit8 v3, p1, 0x4

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    if-lt v0, p3, :cond_20

    if-lt p0, v0, :cond_20

    if-gt p0, p2, :cond_20

    goto :goto_21

    :cond_20
    move v1, v2

    :goto_21
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/2addr p1, p0

    return p1
.end method

.method private static require(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Malformed FoTok wallpaper resource table"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static specializePackage(Ljava/nio/ByteBuffer;II[I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v0

    const/16 v1, 0x11c

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_e

    move v1, v2

    goto :goto_f

    :cond_e
    move v1, v3

    :goto_f
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/2addr p1, v0

    :goto_13
    if-ge p1, p2, :cond_42

    const/16 v0, 0x8

    invoke-static {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokPaletteTable;->chunkEnd(Ljava/nio/ByteBuffer;III)I

    move-result v0

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v1

    const/16 v4, 0x201

    if-ne v1, v4, :cond_40

    add-int/lit8 v1, p1, 0x2

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v1

    const/16 v4, 0x14

    if-lt v1, v4, :cond_2f

    move v1, v2

    goto :goto_30

    :cond_2f
    move v1, v3

    :goto_30
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/lit8 v1, p1, 0x8

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    const/16 v4, 0x12

    if-ne v1, v4, :cond_40

    invoke-static {p0, p1, v0, p3}, Ldev/fotok/bridge/FoTokPaletteTable;->specializeStyles(Ljava/nio/ByteBuffer;II[I)V

    :cond_40
    move p1, v0

    goto :goto_13

    :cond_42
    return-void
.end method

.method private static specializeStyles(Ljava/nio/ByteBuffer;II[I)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v0, p2

    add-int/lit8 v1, p1, 0x2

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v1

    add-int/lit8 v2, p1, 0xc

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    add-int/lit8 v3, p1, 0x10

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    add-int/lit8 v4, p1, 0x9

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_2e

    if-lt v3, v1, :cond_2e

    sub-int v4, v0, p1

    if-gt v3, v4, :cond_2e

    if-ltz v2, :cond_2e

    sub-int v4, v3, v1

    div-int/lit8 v4, v4, 0x4

    if-gt v2, v4, :cond_2e

    move v4, v6

    goto :goto_2f

    :cond_2e
    move v4, v5

    :goto_2f
    invoke-static {v4}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/2addr v3, p1

    move v7, v3

    move v4, v5

    :goto_35
    if-ge v4, v2, :cond_bd

    add-int v8, p1, v1

    mul-int/lit8 v9, v4, 0x4

    add-int/2addr v8, v9

    invoke-virtual {p0, v8}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v8

    const/4 v9, -0x1

    if-ne v8, v9, :cond_45

    goto/16 :goto_b9

    :cond_45
    sub-int v9, v7, v3

    const/16 v10, 0x10

    if-ne v8, v9, :cond_51

    sub-int v8, v0, v7

    if-lt v8, v10, :cond_51

    move v8, v6

    goto :goto_52

    :cond_51
    move v8, v5

    :goto_52
    invoke-static {v8}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    invoke-static {p0, v7}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v8

    add-int/lit8 v9, v7, 0xc

    invoke-virtual {p0, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    add-int/lit8 v11, v7, 0x2

    invoke-static {p0, v11}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v11

    and-int/2addr v11, v6

    if-eqz v11, :cond_77

    if-lt v8, v10, :cond_77

    sub-int v10, v0, v7

    if-gt v8, v10, :cond_77

    if-ltz v9, :cond_77

    sub-int/2addr v10, v8

    div-int/lit8 v10, v10, 0xc

    if-gt v9, v10, :cond_77

    move v10, v6

    goto :goto_78

    :cond_77
    move v10, v5

    :goto_78
    invoke-static {v10}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/2addr v7, v8

    move v8, v5

    :goto_7d
    if-ge v8, v9, :cond_b9

    add-int/lit8 v10, v7, 0x4

    invoke-static {p0, v10}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v10

    const/16 v11, 0x8

    if-ne v10, v11, :cond_8b

    move v10, v6

    goto :goto_8c

    :cond_8b
    move v10, v5

    :goto_8c
    invoke-static {v10}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    add-int/lit8 v10, v7, 0x8

    invoke-virtual {p0, v10}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    const v12, 0x106001d

    sub-int/2addr v11, v12

    add-int/lit8 v12, v7, 0x7

    invoke-virtual {p0, v12}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v13

    if-ne v13, v6, :cond_b4

    if-ltz v11, :cond_b4

    const/16 v13, 0x41

    if-ge v11, v13, :cond_b4

    const/16 v13, 0x1c

    invoke-virtual {p0, v12, v13}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    aget v11, p3, v11

    const/high16 v12, -0x1000000

    or-int/2addr v11, v12

    invoke-virtual {p0, v10, v11}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :cond_b4
    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v7, v7, 0xc

    goto :goto_7d

    :cond_b9
    :goto_b9
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_35

    :cond_bd
    if-ne v7, v0, :cond_c0

    move v5, v6

    :cond_c0
    invoke-static {v5}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    return-void
.end method

.method private static u16(Ljava/nio/ByteBuffer;I)I
    .registers 2

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result p0

    return p0
.end method

.method public static write(Ljava/io/InputStream;Ljava/io/OutputStream;[I)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_10

    array-length v0, p2

    const/16 v1, 0x41

    if-ne v0, v1, :cond_8

    goto :goto_10

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Expected 65 Material You colors"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_10
    :goto_10
    if-nez p2, :cond_14

    const/4 v0, 0x0

    goto :goto_19

    :cond_14
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_19
    if-nez v0, :cond_1d

    move-object v1, p1

    goto :goto_1e

    :cond_1d
    move-object v1, v0

    :goto_1e
    const/16 v2, 0x2000

    new-array v2, v2, [B

    :goto_22
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_2e

    invoke-virtual {v1, v2, v5, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_22

    :cond_2e
    if-nez v0, :cond_31

    return-void

    :cond_31
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    array-length v1, p0

    const/16 v2, 0xc

    invoke-static {v0, v5, v1, v2}, Ldev/fotok/bridge/FoTokPaletteTable;->chunkEnd(Ljava/nio/ByteBuffer;III)I

    move-result v1

    array-length v2, p0

    const/4 v3, 0x2

    if-ne v1, v2, :cond_51

    invoke-static {v0, v5}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v1

    if-ne v1, v3, :cond_51

    const/4 v5, 0x1

    :cond_51
    invoke-static {v5}, Ldev/fotok/bridge/FoTokPaletteTable;->require(Z)V

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v1

    :goto_58
    array-length v2, p0

    if-ge v1, v2, :cond_6f

    array-length v2, p0

    const/16 v3, 0x8

    invoke-static {v0, v1, v2, v3}, Ldev/fotok/bridge/FoTokPaletteTable;->chunkEnd(Ljava/nio/ByteBuffer;III)I

    move-result v2

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokPaletteTable;->u16(Ljava/nio/ByteBuffer;I)I

    move-result v3

    const/16 v4, 0x200

    if-ne v3, v4, :cond_6d

    invoke-static {v0, v1, v2, p2}, Ldev/fotok/bridge/FoTokPaletteTable;->specializePackage(Ljava/nio/ByteBuffer;II[I)V

    :cond_6d
    move v1, v2

    goto :goto_58

    :cond_6f
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
