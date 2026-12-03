.class final Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;
.super Ljava/lang/Object;
.source "FoTokDeletedMessages.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokDeletedMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadedMedia"
.end annotation

.field final byteCount:J

.field final mimeType:Ljava/lang/String;

.field final relativePath:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5

    .line 2656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2657
    iput-object p1, p0, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->relativePath:Ljava/lang/String;

    .line 2658
    iput-object p2, p0, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->mimeType:Ljava/lang/String;

    .line 2659
    iput-wide p3, p0, Ldev/fotok/bridge/FoTokDeletedMessages$DownloadedMedia;->byteCount:J

    .line 2660
    return-void
.end method
