.class final Ldev/fotok/bridge/FoTokFolderPicker;
.super Ljava/lang/Object;
.source "FoTokFolderPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field private static final PICK_MEDIA:I = 0x10df

.field private static final PICK_STICKERS:I = 0x10e0


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final key:Ljava/lang/String;

.field private final request:I

.field private final title:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/app/Activity;I)V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    .line 25
    iput p2, p0, Ldev/fotok/bridge/FoTokFolderPicker;->request:I

    .line 26
    const/16 p1, 0x10df

    if-ne p2, p1, :cond_e

    const-string v0, "fotok.download.media_folder"

    goto :goto_10

    :cond_e
    const-string v0, "fotok.download.sticker_folder"

    :goto_10
    iput-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->key:Ljava/lang/String;

    .line 27
    if-ne p2, p1, :cond_17

    const-string p1, "\u0424\u043e\u0442\u043e \u0438 \u0432\u0438\u0434\u0435\u043e"

    goto :goto_19

    :cond_17
    const-string p1, "\u0421\u0442\u0438\u043a\u0435\u0440\u044b \u0438 \u0444\u043e\u0442\u043e \u0438\u0437 \u043a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0435\u0432"

    :goto_19
    iput-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->title:Ljava/lang/String;

    .line 28
    return-void
.end method

.method static synthetic access$000(Ldev/fotok/bridge/FoTokFolderPicker;)Landroid/app/Activity;
    .registers 1

    .line 14
    iget-object p0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Ldev/fotok/bridge/FoTokFolderPicker;)Ljava/lang/String;
    .registers 1

    .line 14
    iget-object p0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->key:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Ldev/fotok/bridge/FoTokFolderPicker;)V
    .registers 1

    .line 14
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokFolderPicker;->refresh()V

    return-void
.end method

.method static onResult(Landroid/app/Activity;IILandroid/content/Intent;)V
    .registers 5

    .line 70
    const/16 v0, 0x10df

    if-eq p1, v0, :cond_8

    const/16 v0, 0x10e0

    if-ne p1, v0, :cond_b

    :cond_8
    const/4 v0, -0x1

    if-eq p2, v0, :cond_c

    .line 71
    :cond_b
    return-void

    .line 73
    :cond_c
    nop

    .line 74
    if-eqz p3, :cond_2b

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_2b

    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I

    move-result p2

    const/4 v0, 0x3

    and-int/2addr p2, v0

    if-eq p2, v0, :cond_1e

    goto :goto_2b

    .line 78
    :cond_1e
    new-instance p2, Ldev/fotok/bridge/FoTokFolderPicker;

    invoke-direct {p2, p0, p1}, Ldev/fotok/bridge/FoTokFolderPicker;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p2, p0}, Ldev/fotok/bridge/FoTokFolderPicker;->validate(Landroid/net/Uri;)V

    .line 79
    return-void

    .line 75
    :cond_2b
    :goto_2b
    invoke-static {p0}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V

    .line 76
    return-void
.end method

.method private refresh()V
    .registers 3

    .line 112
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 113
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokSectionUi;->downloadsPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 115
    :cond_1b
    return-void
.end method

.method static row(Landroid/app/Activity;ZZ)Landroid/view/View;
    .registers 5

    .line 31
    new-instance v0, Ldev/fotok/bridge/FoTokFolderPicker;

    if-eqz p1, :cond_7

    const/16 p1, 0x10e0

    goto :goto_9

    :cond_7
    const/16 p1, 0x10df

    :goto_9
    invoke-direct {v0, p0, p1}, Ldev/fotok/bridge/FoTokFolderPicker;-><init>(Landroid/app/Activity;I)V

    .line 32
    iget-object p1, v0, Ldev/fotok/bridge/FoTokFolderPicker;->key:Ljava/lang/String;

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokDownloadFolder;->summary(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 33
    iget-object v1, v0, Ldev/fotok/bridge/FoTokFolderPicker;->title:Ljava/lang/String;

    invoke-static {p0, v1, p1, v0, p2}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private validate(Landroid/net/Uri;)V
    .registers 4

    .line 82
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ldev/fotok/bridge/FoTokFolderPicker$1;

    invoke-direct {v1, p0, p1}, Ldev/fotok/bridge/FoTokFolderPicker$1;-><init>(Ldev/fotok/bridge/FoTokFolderPicker;Landroid/net/Uri;)V

    const-string p1, "FoTokFolderPicker"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 108
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 109
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 51
    const/4 p1, 0x1

    if-ne p2, p1, :cond_f

    .line 52
    iget-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    iget-object p2, p0, Ldev/fotok/bridge/FoTokFolderPicker;->key:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0, v0}, Ldev/fotok/bridge/FoTokDownloadFolder;->replace(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    .line 53
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokFolderPicker;->refresh()V

    .line 54
    return-void

    .line 56
    :cond_f
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 57
    const/16 p2, 0x43

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 58
    iget-object p2, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->key:Ljava/lang/String;

    invoke-static {p2, v0}, Ldev/fotok/bridge/FoTokDownloadFolder;->selected(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 59
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_30

    if-eqz p2, :cond_30

    .line 60
    const-string v0, "android.provider.extra.INITIAL_URI"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 63
    :cond_30
    :try_start_30
    iget-object p2, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    iget v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->request:I

    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_37
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_37} :catch_38

    .line 66
    goto :goto_3e

    .line 64
    :catch_38
    move-exception p1

    .line 65
    iget-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokDownloadFolder;->showError(Landroid/content/Context;)V

    .line 67
    :goto_3e
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 38
    iget-object p1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    .line 39
    const-string v0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    invoke-static {p1, v0}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    .line 40
    const-string v1, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    .line 42
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokFolderPicker;->title:Ljava/lang/String;

    .line 43
    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 44
    invoke-virtual {v0, p1, p0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFolderPicker;->activity:Landroid/app/Activity;

    .line 45
    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 46
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 47
    return-void
.end method
