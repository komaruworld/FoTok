.class public final Ldev/fotok/bridge/FoTokHttpConnection;
.super Ljava/net/HttpURLConnection;
.source "FoTokHttpConnection.java"

.field private final delegate:Ljava/net/HttpURLConnection;

.field private requestLogged:Z

.field private requestBodyStream:Ldev/fotok/bridge/FoTokHttpOutputStream;

.field private responseLogged:Z

.field private final uuid:Ljava/lang/String;

.method public constructor <init>(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/net/HttpURLConnection;-><init>(Ljava/net/URL;)V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokHttpConnection;->uuid:Ljava/lang/String;

    return-void
.end method

.method private logPendingRequest()V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->requestBodyStream:Ldev/fotok/bridge/FoTokHttpOutputStream;

    if-eqz v0, :log_headers

    invoke-virtual {v0}, Ldev/fotok/bridge/FoTokHttpOutputStream;->logBufferedRequest()V

    :log_headers
    const-string v0, ""

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokHttpConnection;->logRequest(Ljava/lang/String;)V

    return-void
.end method

.method public enableFixCancelRequestReport()V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    if-eqz v0, :done

    :try_start
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "enableFixCancelRequestReport"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method public addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public connect()V
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokHttpConnection;->logPendingRequest()V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    return-void
.end method

.method public disconnect()V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void
.end method

.method public getContentEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getContentLength()I
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    return v0
.end method

.method public getContentLengthLong()J
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getErrorStream()Ljava/io/InputStream;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokHttpConnection;->logResponse()V

    return-object v0
.end method

.method public getHeaderField(I)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeaderFieldKey(I)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderFieldKey(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHeaderFields()Ljava/util/Map;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokHttpConnection;->logPendingRequest()V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokHttpConnection;->logResponse()V

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    new-instance v1, Ldev/fotok/bridge/FoTokHttpOutputStream;

    invoke-direct {v1, v0, p0}, Ldev/fotok/bridge/FoTokHttpOutputStream;-><init>(Ljava/io/OutputStream;Ldev/fotok/bridge/FoTokHttpConnection;)V

    iput-object v1, p0, Ldev/fotok/bridge/FoTokHttpConnection;->requestBodyStream:Ldev/fotok/bridge/FoTokHttpOutputStream;

    return-object v1
.end method

.method public getReadTimeout()I
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getReadTimeout()I

    move-result v0

    return v0
.end method

.method public getRequestMethod()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRequestProperties()Ljava/util/Map;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestProperties()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestProperty(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResponseCode()I
    .registers 2

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokHttpConnection;->logPendingRequest()V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokHttpConnection;->logResponse()V

    return v0
.end method

.method public getResponseMessage()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public logRequest(Ljava/lang/String;)V
    .registers 3

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->requestLogged:Z

    if-nez v0, :done

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->requestLogged:Z

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->uuid:Ljava/lang/String;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-static {v0, v1, p1}, Ldev/fotok/bridge/FoTokHttpLogger;->logRequest(Ljava/lang/String;Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    :done
    return-void
.end method

.method public logRequestBytes([B)V
    .registers 3

    if-eqz p1, :done

    array-length v0, p1

    if-lez v0, :done

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->uuid:Ljava/lang/String;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-static {v0, v1, p1}, Ldev/fotok/bridge/FoTokHttpLogger;->logRequestBytes(Ljava/lang/String;Ljava/net/HttpURLConnection;[B)V

    :done
    return-void
.end method

.method public logResponse()V
    .registers 3

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->responseLogged:Z

    if-nez v0, :done

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->responseLogged:Z

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->uuid:Ljava/lang/String;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokHttpLogger;->logResponse(Ljava/lang/String;Ljava/net/HttpURLConnection;)V

    :done
    return-void
.end method

.method public setConnectTimeout(I)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    return-void
.end method

.method public setDoInput(Z)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    return-void
.end method

.method public setDoOutput(Z)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    return-void
.end method

.method public setInstanceFollowRedirects(Z)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    return-void
.end method

.method public setRequestPriority(I)V
    .registers 7

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    if-eqz v0, :done

    :try_start
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setRequestPriority"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method public setRequestFlag(I)V
    .registers 7

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    if-eqz v0, :done

    :try_start
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setRequestFlag"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    goto :done

    :catchall
    move-exception v0

    :done
    return-void
.end method

.method public setReadTimeout(I)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-void
.end method

.method public setRequestMethod(Ljava/lang/String;)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    return-void
.end method

.method public setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setUseCaches(Z)V
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    return-void
.end method

.method public usingProxy()Z
    .registers 2

    iget-object v0, p0, Ldev/fotok/bridge/FoTokHttpConnection;->delegate:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->usingProxy()Z

    move-result v0

    return v0
.end method
