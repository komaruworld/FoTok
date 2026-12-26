.class final Ldev/fotok/bridge/FoTokDownloadFolder$Unavailable;
.super Ljava/io/IOException;
.source "FoTokDownloadFolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDownloadFolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Unavailable"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Exception;)V
    .registers 2

    .line 89
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .line 90
    return-void
.end method
