.class public final Ldev/fotok/bridge/FoTokSettingsAction;
.super Ljava/lang/Object;
.source "FoTokSettingsAction.java"

.implements Lkotlin/jvm/functions/Function2;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V

    sget-object p1, Lkotlin/Unit;->LIZ:Lkotlin/Unit;

    return-object p1
.end method
