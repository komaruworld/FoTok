.class public final LX/0IDD;
.super Ljava/lang/Object;

# direct methods
.method public final LJJ()V
    .registers 16
    const-string v0, "panel_download_bar"
    const-string v6, "long_press_download"
    new-instance v2, LX/0IIu;
    iget-object v3, p0, LX/0IDD;->LIZLLL:Landroid/app/Activity;
    iget-object v4, p0, LX/0IDD;->LIZIZ:Lcom/ss/android/ugc/aweme/feed/model/Aweme;
    iget-object v5, p0, LX/0IDD;->LJIIIIZZ:Ljava/lang/String;
    iget-object v7, p0, LX/0IDD;->LJIIIZ:Ljava/lang/String;
    const/16 v8, 0x20
    invoke-direct/range {v2 .. v8}, LX/0IIu;-><init>(Landroid/app/Activity;Lcom/ss/android/ugc/aweme/feed/model/Aweme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    move-object v3, v2
    :cond_d3
    iget-object v0, p0, LX/0IDD;->LJFF:LX/0ICw;

    invoke-virtual {v0, v3}, LX/0ICw;->LIZJ(LX/0IFn;)V

    return-void
.end method

.method public final LJJJJLL()V
    .registers 2

    move-object/from16 v0, p0

    invoke-virtual {v0}, LX/0IDD;->LJJ()V

    if-eqz v0, :done

    invoke-virtual {v0}, LX/0IDD;->LJJ()V

    :done
    return-void
.end method
