.class public final Ldev/fotok/bridge/FoTokCopyUidAction;
.super LX/1MlT;
.source "FoTokCopyUidAction.java"

.method public constructor <init>(Lcom/ss/android/ugc/aweme/im/contacts/api/model/IMUser;)V
    .registers 14

    const/4 v0, 0x0

    if-eqz p1, :uid_ready

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/im/common/model/BaseContact;->getUid()Ljava/lang/String;

    move-result-object v0

    :uid_ready
    sget-object v2, Ldev/fotok/bridge/FoTokCopyUidType;->INSTANCE:Ldev/fotok/bridge/FoTokCopyUidType;

    sget v3, Landroid/R$string;->copy:I

    invoke-static {v2, v3}, Ldev/fotok/bridge/FoTokTikTokApi;->createCopyUidAction(LX/0nOL;I)LX/0nk1;

    move-result-object v2

    new-instance v5, Ldev/fotok/bridge/FoTokCopyUidClick;

    invoke-direct {v5, v0}, Ldev/fotok/bridge/FoTokCopyUidClick;-><init>(Ljava/lang/String;)V

    move-object v3, v2

    move-object v2, p0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3a

    invoke-direct/range {v2 .. v8}, LX/1MlT;-><init>(LX/0nk1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;I)V

    return-void
.end method

.method public static copyUid(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    if-eqz p0, :cond_43

    if-eqz p1, :cond_39

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_39

    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_39

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "TikTok UUID"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UUID скопирован: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_39
    const-string p1, "UUID не найден"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_43
    return-void
.end method

.method public static middleLabelFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "UUID"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :done

    const/4 p0, 0x0

    :done
    return-object p0
.end method

.method public static titleFor(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "UUID"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :done

    move-object p0, p1

    :done
    return-object p0
.end method
