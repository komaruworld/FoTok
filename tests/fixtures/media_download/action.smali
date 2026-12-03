.class public final LX/0IIu;
.super Ljava/lang/Object;

.field public final LLJJIJI:Lcom/ss/android/ugc/aweme/feed/model/Aweme;
.field public final LLJJJIL:Ljava/lang/Integer;

# direct methods
.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public final LJII()I
    .registers 2
    iget-object v0, p0, LX/0IIu;->LLJJJIL:Ljava/lang/Integer;
    if-eqz v0, :cond_9
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
    :cond_9
    const v0, 0x7f0101c9
    return v0
.end method

.method public final LJIIIIZZ()I
    .registers 2
    const v0, 0x7f0101c8
    return v0
.end method

.method public final LJIILJJIL(Landroid/content/Context;Lcom/ss/android/ugc/aweme/share/base/model/BaseSharePackage;)V
    .registers 3
    return-void
.end method

.method public final LJIJI(Landroid/widget/TextView;)V
    .registers 2
    invoke-static {p0, p1}, LX/0IVk;->LJ(LX/0IFn;Landroid/widget/TextView;)V
    return-void
.end method

.method public final enable()Z
    .registers 2
    const/4 v0, 0x1
    return v0
.end method

.method public final key()Ljava/lang/String;
    .registers 2
    const-string v0, "save"
    return-object v0
.end method
