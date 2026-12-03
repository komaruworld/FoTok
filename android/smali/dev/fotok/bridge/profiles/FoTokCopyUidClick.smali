.class public final Ldev/fotok/bridge/FoTokCopyUidClick;
.super Ljava/lang/Object;
.source "FoTokCopyUidClick.java"

.implements Lkotlin/jvm/functions/Function2;

.field private final uid:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCopyUidClick;->uid:Ljava/lang/String;

    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    instance-of p1, p2, Landroid/content/Context;

    if-eqz p1, :done

    check-cast p2, Landroid/content/Context;

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCopyUidClick;->uid:Ljava/lang/String;

    invoke-static {p2, p1}, Ldev/fotok/bridge/FoTokCopyUidAction;->copyUid(Landroid/content/Context;Ljava/lang/String;)V

    :done
    sget-object p1, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object p1
.end method
