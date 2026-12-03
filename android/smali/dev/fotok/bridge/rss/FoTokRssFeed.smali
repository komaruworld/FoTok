.class public final Ldev/fotok/bridge/FoTokRssFeed;
.super Ljava/lang/Object;
.source "FoTokRssFeed.java"

.field public final description:Ljava/lang/String;

.field public final feedUrl:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final link:Ljava/lang/String;

.field public final publishedAt:J

.field public final title:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokRssFeed;->key:Ljava/lang/String;
    iput-object p2, p0, Ldev/fotok/bridge/FoTokRssFeed;->title:Ljava/lang/String;
    iput-object p3, p0, Ldev/fotok/bridge/FoTokRssFeed;->link:Ljava/lang/String;
    iput-object p4, p0, Ldev/fotok/bridge/FoTokRssFeed;->description:Ljava/lang/String;
    iput-wide p5, p0, Ldev/fotok/bridge/FoTokRssFeed;->publishedAt:J
    iput-object p7, p0, Ldev/fotok/bridge/FoTokRssFeed;->feedUrl:Ljava/lang/String;

    return-void
.end method
