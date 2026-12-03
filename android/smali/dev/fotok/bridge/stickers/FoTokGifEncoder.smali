.class final Ldev/fotok/bridge/FoTokGifEncoder;
.super Ljava/lang/Object;
.source "FoTokGifEncoder.java"

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/fotok/bridge/FoTokGifEncoder$Palette;,
        Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;,
        Ldev/fotok/bridge/FoTokGifEncoder$ColorPoint;,
        Ldev/fotok/bridge/FoTokGifEncoder$ColorBox;
    }
.end annotation

.field private static final CLEAR_CODE:I = 0x100

.field private static final END_CODE:I = 0x101

.field private static final LITERALS_PER_RESET:I = 0xc8

.field private static final PALETTE_SIZE:I = 0x100

.field private final height:I

.field private final output:Ljava/io/OutputStream;

.field private final width:I

.method constructor <init>(Ljava/io/OutputStream;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    .line 26
    iput p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    .line 27
    iput p3, p0, Ldev/fotok/bridge/FoTokGifEncoder;->height:I

    .line 28
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokGifEncoder;->writeHeader()V

    .line 29
    return-void
.end method

.method static synthetic access$400(I)I
    .registers 1

    .line 14
    invoke-static {p0}, Ldev/fotok/bridge/FoTokGifEncoder;->divideError(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(I)I
    .registers 1

    .line 14
    invoke-static {p0}, Ldev/fotok/bridge/FoTokGifEncoder;->clamp(I)I

    move-result p0

    return p0
.end method

.method private static clamp(I)I
    .registers 2

    .line 119
    const/16 v0, 0xff

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static divideError(I)I
    .registers 1

    .line 123
    if-ltz p0, :cond_5

    add-int/lit8 p0, p0, 0x8

    goto :goto_7

    :cond_5
    add-int/lit8 p0, p0, -0x8

    :goto_7
    div-int/lit8 p0, p0, 0x10

    return p0
.end method

.method private writeGraphicControlExtension(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 55
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v1, 0xf9

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 56
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 57
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 58
    div-int/lit8 p1, p1, 0xa

    const v0, 0xffff

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 59
    iget-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 60
    iget-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 61
    return-void
.end method

.method private writeHeader()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const-string v1, "GIF89a"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 65
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 66
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->height:I

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 67
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v1, 0x70

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 68
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 69
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 71
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v2, 0x21

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 72
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 73
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 74
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const-string v2, "NETSCAPE2.0"

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 75
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 76
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    .line 77
    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 78
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 79
    return-void
.end method

.method private writeImageData([B)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-instance v0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;-><init>()V

    .line 83
    const/16 v1, 0x100

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->write(II)V

    .line 84
    nop

    .line 85
    array-length v3, p1

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_11
    const/16 v7, 0xff

    if-ge v5, v3, :cond_28

    aget-byte v8, p1, v5

    .line 86
    const/16 v9, 0xc8

    if-ne v6, v9, :cond_1f

    .line 87
    invoke-virtual {v0, v1, v2}, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->write(II)V

    .line 88
    move v6, v4

    .line 90
    :cond_1f
    and-int/2addr v7, v8

    invoke-virtual {v0, v7, v2}, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->write(II)V

    .line 91
    add-int/lit8 v6, v6, 0x1

    .line 85
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 93
    :cond_28
    const/16 p1, 0x101

    invoke-virtual {v0, p1, v2}, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->write(II)V

    .line 94
    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->finish()[B

    move-result-object p1

    .line 95
    move v0, v4

    .line 96
    :goto_32
    array-length v1, p1

    if-ge v0, v1, :cond_47

    .line 97
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 98
    iget-object v2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write(I)V

    .line 99
    iget-object v2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {v2, p1, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 100
    add-int/2addr v0, v1

    .line 101
    goto :goto_32

    .line 102
    :cond_47
    iget-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write(I)V

    .line 103
    return-void
.end method

.method private writeLittleEndian(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 107
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    ushr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 108
    return-void
.end method

.method private writePalette([I)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_22

    aget v2, p1, v1

    .line 112
    iget-object v3, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    ushr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write(I)V

    .line 113
    iget-object v3, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    ushr-int/lit8 v4, v2, 0x8

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write(I)V

    .line 114
    iget-object v3, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v3, v2}, Ljava/io/OutputStream;->write(I)V

    .line 111
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 116
    :cond_22
    return-void
.end method

.method public addFrame(Landroid/graphics/Bitmap;I)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder;->height:I

    mul-int/2addr v0, v1

    new-array v2, v0, [I

    .line 33
    iget v4, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    iget v7, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    iget v8, p0, Ldev/fotok/bridge/FoTokGifEncoder;->height:I

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 34
    invoke-static {v2}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->create([I)Ldev/fotok/bridge/FoTokGifEncoder$Palette;

    move-result-object p1

    .line 36
    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokGifEncoder;->writeGraphicControlExtension(I)V

    .line 37
    iget-object p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v0, 0x2c

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 38
    const/4 p2, 0x0

    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 39
    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 40
    iget p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 41
    iget p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->height:I

    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokGifEncoder;->writeLittleEndian(I)V

    .line 42
    iget-object p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v0, 0x87

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 43
    invoke-virtual {p1}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->colors()[I

    move-result-object p2

    invoke-direct {p0, p2}, Ldev/fotok/bridge/FoTokGifEncoder;->writePalette([I)V

    .line 44
    iget-object p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Ljava/io/OutputStream;->write(I)V

    .line 45
    iget p2, p0, Ldev/fotok/bridge/FoTokGifEncoder;->width:I

    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->height:I

    invoke-virtual {p1, v2, p2, v0}, Ldev/fotok/bridge/FoTokGifEncoder$Palette;->map([III)[B

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokGifEncoder;->writeImageData([B)V

    .line 46
    return-void
.end method

.method public finish()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 50
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder;->output:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 51
    return-void
.end method
