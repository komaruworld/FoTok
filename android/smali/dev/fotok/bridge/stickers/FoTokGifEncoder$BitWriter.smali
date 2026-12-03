.class final Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;
.super Ljava/lang/Object;
.source "FoTokGifEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokGifEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BitWriter"
.end annotation

.field private bitCount:I

.field private buffer:I

.field private final bytes:Ljava/io/ByteArrayOutputStream;

.method constructor <init>()V
    .registers 2

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bytes:Ljava/io/ByteArrayOutputStream;

    .line 131
    return-void
.end method

.method public finish()[B
    .registers 3

    .line 134
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    if-lez v0, :cond_d

    .line 135
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bytes:Ljava/io/ByteArrayOutputStream;

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->buffer:I

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 137
    :cond_d
    iget-object v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bytes:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public write(II)V
    .registers 5

    .line 141
    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->buffer:I

    iget v1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    shl-int/2addr p1, v1

    or-int/2addr p1, v0

    iput p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->buffer:I

    .line 142
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    add-int/2addr p1, p2

    iput p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    .line 143
    :goto_d
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    const/16 p2, 0x8

    if-lt p1, p2, :cond_27

    .line 144
    iget-object p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bytes:Ljava/io/ByteArrayOutputStream;

    iget v0, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->buffer:I

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 145
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->buffer:I

    ushr-int/2addr p1, p2

    iput p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->buffer:I

    .line 146
    iget p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    sub-int/2addr p1, p2

    iput p1, p0, Ldev/fotok/bridge/FoTokGifEncoder$BitWriter;->bitCount:I

    goto :goto_d

    .line 148
    :cond_27
    return-void
.end method
