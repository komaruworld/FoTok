.class public final Ldev/fotok/bridge/FoTokSettingsCellState;
.super Ljava/lang/Object;
.source "FoTokSettingsCellState.java"

.implements LX/06mi;
.implements LX/1Mn9;

.field private key:Ljava/lang/String;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "fotok_settings"

    iput-object v0, p0, Ldev/fotok/bridge/FoTokSettingsCellState;->key:Ljava/lang/String;

    return-void
.end method

.method public LIZ()Ljava/lang/Integer;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public LIZIZ()Ljava/lang/String;
    .registers 1

    const-string p0, "FoTok"

    return-object p0
.end method

.method public LIZLLL()LX/05yG;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public LJ()LX/05yG;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getAction()Lkotlin/jvm/functions/Function2;
    .registers 2

    new-instance v0, Ldev/fotok/bridge/FoTokSettingsAction;

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsAction;-><init>()V

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Ldev/fotok/bridge/FoTokSettingsCellState;->key:Ljava/lang/String;

    return-object p0
.end method

.method public setKey(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_4

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsCellState;->key:Ljava/lang/String;

    :cond_4
    return-void
.end method
