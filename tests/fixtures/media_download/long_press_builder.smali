.class public final LX/17TG;
.super Ljava/lang/Object;

.method public final LIZJ(LX/17Bg;)Ljava/util/List;
    .registers 30

    move-object/from16 v1, p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v1, LX/17TG;->LLJJIJI:Ljava/lang/String;

    if-eqz v4, :early_return

    const-string v3, "panel_download_bar"

    new-instance v9, LX/17Bb;

    new-instance v7, LX/17Bi;

    const v4, 0x7f0101c6

    invoke-direct {v7, v4, v12, v11, v6}, LX/17Bi;-><init>(IILjava/lang/String;I)V

    new-instance v4, LX/0oe4;

    invoke-direct {v4, v1, v2}, LX/0oe4;-><init>(LX/17TG;LX/17Bg;)V

    invoke-direct {v9, v7, v4}, LX/17Bb;-><init>(LX/17Bi;LX/0yRb;)V

    goto/16 :goto_2d0

    :goto_2d0
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :early_return
    return-object v0
.end method
