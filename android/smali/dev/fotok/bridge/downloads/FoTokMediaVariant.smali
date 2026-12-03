.class final Ldev/fotok/bridge/FoTokMediaVariant;
.super Ljava/lang/Object;
.source "FoTokMediaVariant.java"

.field final bitRate:I

.field final codec:Ljava/lang/String;

.field final details:Ljava/lang/String;

.field final fileBaseName:Ljava/lang/String;

.field final resolution:I

.field final title:Ljava/lang/String;

.field final urls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;IILjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokMediaVariant;->title:Ljava/lang/String;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokMediaVariant;->details:Ljava/lang/String;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokMediaVariant;->urls:Ljava/util/List;

    iput-object p4, p0, Ldev/fotok/bridge/FoTokMediaVariant;->fileBaseName:Ljava/lang/String;

    iput p5, p0, Ldev/fotok/bridge/FoTokMediaVariant;->resolution:I

    iput p6, p0, Ldev/fotok/bridge/FoTokMediaVariant;->bitRate:I

    iput-object p7, p0, Ldev/fotok/bridge/FoTokMediaVariant;->codec:Ljava/lang/String;

    return-void
.end method
