.class public final Ldev/fotok/bridge/FoTokHttpOutputStream;
.super Ljava/io/FilterOutputStream;
.source "FoTokHttpOutputStream.java"

.field private final buffer:Ljava/io/ByteArrayOutputStream;

.field private logged:Z

.field private final parent:Ldev/fotok/bridge/FoTokHttpConnection;

.method public constructor <init>(Ljava/io/OutputStream;Ldev/fotok/bridge/FoTokHttpConnection;)V
    .registers 4

    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p2, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->parent:Ldev/fotok/bridge/FoTokHttpConnection;

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->buffer:Ljava/io/ByteArrayOutputStream;

    return-void
.end method

.method public close()V
    .locals 1

    :try_start
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokHttpOutputStream;->logBufferedRequest()V
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :close_delegate

    :catchall
    move-exception v0

    :close_delegate
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V

    return-void
.end method

.method public logBufferedRequest()V
    .registers 3

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->logged:Z

    if-nez v0, :done

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :done

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->logged:Z

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->parent:Ldev/fotok/bridge/FoTokHttpConnection;

    invoke-virtual {v1, v0}, Ldev/fotok/bridge/FoTokHttpConnection;->logRequestBytes([B)V

    :done
    return-void
.end method

.method public write(I)V
    .registers 3

    invoke-super {p0, p1}, Ljava/io/FilterOutputStream;->write(I)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method public write([BII)V
    .registers 5

    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterOutputStream;->write([BII)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpOutputStream;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return-void
.end method
