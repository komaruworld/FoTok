.class public final Ldev/fotok/bridge/FoTokCreditsClick;
.super Ljava/lang/Object;
.source "FoTokCreditsClick.java"

.implements Landroid/view/View$OnClickListener;

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCreditsClick;->context:Landroid/content/Context;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 9

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCreditsClick;->context:Landroid/content/Context;

    if-nez v0, :context_ready

    if-eqz p1, :done

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :context_ready
    if-eqz v0, :done

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x8

    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokUi;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v4, "SimpleTikTokMod"

    const-string v5, "Спасибо за помощь с разработкой, исходный код, массовое скачивание офлайн-видео и сохранение стикеров."

    new-instance v6, Ldev/fotok/bridge/FoTokUrlClick;

    const-string p1, "https://t.me/SimpleTikTokMod"

    invoke-direct {v6, v0, p1}, Ldev/fotok/bridge/FoTokUrlClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v4, v5, v6, v1}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "icysymmetra / tiktok-patches-for-morphe"

    const-string v5, "Спасибо за исходные патчи: отключение обнаружения захвата экрана, фиксацию 2× удержанием и сдвигом, запоминание скорости воспроизведения и прямое открытие внешних ссылок."

    new-instance v6, Ldev/fotok/bridge/FoTokUrlClick;

    const-string p1, "https://github.com/icysymmetra/tiktok-patches-for-morphe"

    invoke-direct {v6, v0, p1}, Ldev/fotok/bridge/FoTokUrlClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v4, v5, v6, v1}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "TikTok You"

    const-string v5, "Спасибо за идеи «АвтоОгонька» и выбора качества видео."

    new-instance v6, Ldev/fotok/bridge/FoTokUrlClick;

    const-string p1, "https://t.me/tikyoutok"

    invoke-direct {v6, v0, p1}, Ldev/fotok/bridge/FoTokUrlClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v4, v5, v6, v1}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "Po1ntov"

    const-string v5, "Спасибо за логотип FoTok."

    new-instance v6, Ldev/fotok/bridge/FoTokUrlClick;

    const-string p1, "https://t.me/po1ntov"

    invoke-direct {v6, v0, p1}, Ldev/fotok/bridge/FoTokUrlClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v4, v5, v6, v1}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "moloo4ni"

    const-string v5, "Спасибо за иконку FoTok для GitLab."

    new-instance v6, Ldev/fotok/bridge/FoTokUrlClick;

    const-string p1, "https://t.me/moloo4ni"

    invoke-direct {v6, v0, p1}, Ldev/fotok/bridge/FoTokUrlClick;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0, v4, v5, v6, v1}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "Благодарности"

    invoke-static {v0, v5}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v5, "Закрыть"

    invoke-static {v0, v5}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :done
    return-void
.end method
