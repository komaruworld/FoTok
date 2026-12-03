.class public final LX/0ICi;
.super Ljava/lang/Object;

# Register layouts and calls from the 48.0.4 notification builder.
.method public static LIZIZ(LX/0ICi;LX/1Pps;Lcom/ss/android/ugc/aweme/im/message/content/ShareLiveContent;Ljava/util/List;)LX/1ODM;
    .registers 163

    const v3, 0x7f11440b

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ss/android/ugc/aweme/innerpush/api/model/InnerPushUITemplate;->setRightBtnText(Ljava/lang/String;)V

    return-object v151
.end method

.method public static LIZLLL(LX/1Pps;Lcom/ss/android/ugc/aweme/innerpush/api/model/InnerPushUITemplate;Landroid/content/Context;)V
    .registers 19

    const v0, 0x7f11440b

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-void
.end method
