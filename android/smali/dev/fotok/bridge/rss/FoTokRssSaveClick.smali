.class public final Ldev/fotok/bridge/FoTokRssSaveClick;
.super Ljava/lang/Object;
.source "FoTokRssSaveClick.java"

.implements Landroid/content/DialogInterface$OnClickListener;

.field private final avatarInput:Landroid/widget/EditText;

.field private final context:Landroid/content/Context;

.field private final displayNameInput:Landroid/widget/EditText;

.field private final mode:I

.field private final uidInput:Landroid/widget/EditText;

.field private final urlsInput:Landroid/widget/EditText;

.field private final usernameInput:Landroid/widget/EditText;

.method public constructor <init>(Landroid/content/Context;ILandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->context:Landroid/content/Context;
    iput p2, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->mode:I
    iput-object p3, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->urlsInput:Landroid/widget/EditText;
    iput-object p4, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->usernameInput:Landroid/widget/EditText;
    iput-object p5, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->displayNameInput:Landroid/widget/EditText;
    iput-object p6, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->uidInput:Landroid/widget/EditText;
    iput-object p7, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->avatarInput:Landroid/widget/EditText;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->context:Landroid/content/Context;

    if-eqz v0, :done

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget v3, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->mode:I

    if-nez v3, :person

    const-string v3, "fotok.rss.urls"

    iget-object v4, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->urlsInput:Landroid/widget/EditText;

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssSaveClick;->readInput(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :apply

    :person
    const-string v3, "fotok.rss.person.username"

    iget-object v4, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->usernameInput:Landroid/widget/EditText;

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssSaveClick;->readInput(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "fotok.rss.person.display_name"

    iget-object v4, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->displayNameInput:Landroid/widget/EditText;

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssSaveClick;->readInput(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "fotok.rss.person.uid"

    iget-object v4, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->uidInput:Landroid/widget/EditText;

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssSaveClick;->readInput(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "fotok.rss.person.avatar_url"

    iget-object v4, p0, Ldev/fotok/bridge/FoTokRssSaveClick;->avatarInput:Landroid/widget/EditText;

    invoke-static {v4}, Ldev/fotok/bridge/FoTokRssSaveClick;->readInput(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :apply
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 RSS \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b"

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :done

    return-void
.end method

.method private static readInput(Landroid/widget/EditText;)Ljava/lang/String;
    .registers 1

    if-nez p0, :has_input

    const-string p0, ""

    return-object p0

    :has_input
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
