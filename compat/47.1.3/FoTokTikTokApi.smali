.class public final Ldev/fotok/bridge/FoTokTikTokApi;
.super Ljava/lang/Object;
.source "FoTokTikTokApi.java"

.method public static appendConversationIndex(Lorg/json/JSONObject;LX/0BVO;)V
    .locals 3

    invoke-virtual {p1}, LX/0BVO;->getIndexInConversationV2()J
    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0

    const-string v2, "conversation_v2"
    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method public static setPreviewConversationIndex(LX/0BVO;J)V
    .locals 0

    invoke-virtual {p0, p1, p2}, LX/0BVO;->setIndexInConversationV2(J)V

    return-void
.end method

.method public static setLocalMessageIndex(LX/0BVO;J)V
    .locals 0

    invoke-virtual {p0, p1, p2}, LX/0BVO;->setIndexInConversationV2(J)V

    return-void
.end method

.method public static insertLocalRssMessage(Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/FakeMsgOperatorService;Ljava/lang/String;LX/0nzZ;Ljava/lang/String;LX/0o9i;Ljava/lang/Long;)LX/0o9g;
    .locals 1

    invoke-interface/range {p0 .. p5}, Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/FakeMsgOperatorService;->LIZLLL(Ljava/lang/String;LX/0nzZ;Ljava/lang/String;LX/0o9i;Ljava/lang/Long;)LX/0o9g;
    move-result-object v0

    return-object v0
.end method

.method public static createRssSession(LX/0BaM;LX/0BcR;LX/0BcX;JLX/0Bce;Ljava/lang/String;Ljava/lang/CharSequence;LX/0Bcb;LX/0BcP;)LX/0BcL;
    .locals 43

    move-object/from16 v1, p0
    move-object/from16 v2, p1
    move-object/from16 v3, p2
    move-wide/from16 v4, p3
    move-object/from16 v6, p5
    move-object/from16 v7, p6
    move-object/from16 v8, p7
    move-object/from16 v9, p8

    move-object/from16 v42, p9

    const-string v10, ""

    const/16 v11, 0x0

    const/16 v12, 0x0

    const/16 v13, 0x0

    const/16 v14, 0x0

    const/16 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, ""

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v38

    const/16 v39, 0x0

    const/16 v40, 0x0

    new-instance v0, LX/0BcL;

    const/16 v41, 0x0

    invoke-direct/range {v0 .. v42}, LX/0BcL;-><init>(LX/0BaM;LX/0BcR;LX/0BcX;JLX/0Bce;Ljava/lang/String;Ljava/lang/CharSequence;LX/0Bcb;Ljava/lang/String;LX/0BcG;Ljava/lang/CharSequence;ZLX/0IUc;Ljava/lang/String;LX/0O28;LX/0BcH;Lcom/ss/android/ugc/aweme/im/message/content/SystemContent;Lcom/ss/android/ugc/aweme/im/chatlist/api/adapter/vo/rightview/VOLightInteractionEntryConf;LX/0O2E;LX/0Bch;LX/0Cc2;Ljava/lang/String;Lcom/ss/android/ugc/aweme/im/chatlist/api/adapter/vo/rightview/VORightOperationType;ZZZLX/0CbH;ZZZLjava/lang/String;Ljava/lang/CharSequence;ZZLX/0Cc3;Lcom/ss/android/ugc/aweme/im/common/model/RelationshipCelebrationTarget;Ljava/util/List;Ljava/lang/CharSequence;Lcom/ss/android/ugc/aweme/social/thought/api/model/ThoughtInfo;LX/0Cc4;LX/0BcP;)V

    return-object v0
.end method

.method public static getStreakService()Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;
    .locals 1

    sget-object v0, Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;->LJJLJLI:LX/0Bhz;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LX/0Bhz;->LIZ()Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;
    move-result-object v0

    return-object v0
.end method

.method public static loadStreak(Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;Ljava/lang/String;Z)Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;
    .locals 1

    invoke-interface {p0, p1, p2}, Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;->I(Ljava/lang/String;Z)Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;
    move-result-object v0

    return-object v0
.end method

.method public static getStreakStatus(Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;)LX/0IXR;
    .locals 1

    invoke-interface {p0, p1}, Lcom/ss/android/ugc/aweme/im/streak/api/IStreakService;->F(Lcom/ss/android/ugc/aweme/im/streak/api/StreakData;)LX/0IXR;
    move-result-object v0

    return-object v0
.end method

.method public static sendStreakSticker(Ljava/lang/String;LX/0BcF;)V
    .locals 1

    invoke-static {}, LX/1Hpg;->LIZ()LX/1DR1;
    move-result-object v0

    invoke-interface {v0, p0}, LX/1DR1;->LIZIZ(Ljava/lang/String;)LX/1DR1;
    invoke-interface {v0, p1}, LX/1DR1;->LIZLLL(LX/0BcF;)LX/1DR1;
    invoke-interface {v0}, LX/1DR1;->LIZ()V

    return-void
.end method

.method public static getFragmentManager(Landroid/content/Context;Z)Landroidx/fragment/app/FragmentManager;
    .locals 1

    invoke-static {p0, p1}, LX/0KHF;->LJJI(Landroid/content/Context;Z)Landroidx/fragment/app/FragmentManager;
    move-result-object v0

    return-object v0
.end method

.method public static createCopyUidAction(LX/0nOL;I)LX/0nk1;
    .locals 9

    new-instance v0, LX/0nk1;

    move-object v1, p0
    move v2, p1

    const-string v3, "icon_doc_on_doc"
    const v4, 0x7f01068c
    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokResources;->rawIcon(Ljava/lang/String;I)I
    move-result v3

    const-string v4, "UUID"
    const/4 v5, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    const/16 v8, 0x7e8

    invoke-direct/range {v0 .. v8}, LX/0nk1;-><init>(LX/0nOL;IILjava/lang/String;Lkotlin/jvm/functions/Function0;ZLX/0nju;I)V

    return-object v0
.end method

.method public static copySticker(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;IILcom/ss/android/ugc/aweme/im/message/template/component/MixStudioComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/PreviewHintComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseRequestComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseResponseComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/AttachmentComponent;I)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;
    .locals 1

    invoke-static/range {p0 .. p10}, Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;->LIZIZ(Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;Lcom/ss/android/ugc/aweme/im/message/template/component/ImageComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/StickerCardFallbackInfoComponent;IILcom/ss/android/ugc/aweme/im/message/template/component/MixStudioComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/PreviewHintComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseRequestComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/BaseResponseComponent;Lcom/ss/android/ugc/aweme/im/message/template/component/AttachmentComponent;I)Lcom/ss/android/ugc/aweme/im/message/template/card/StickerTemplate;

    move-result-object v0

    return-object v0
.end method
