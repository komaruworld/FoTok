.class public final Ldev/fotok/bridge/FoTokPaletteStyleClick;
.super Ljava/lang/Object;
.source "FoTokPaletteStyleClick.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field public static final KEY:Ljava/lang/String; = "fotok.appearance.wallpaper_style"

.field private static final LABELS:[Ljava/lang/String;

.field private static final STYLES:[Ljava/lang/String;

.field private static final TITLE:Ljava/lang/String; = "\u0421\u0442\u0438\u043b\u044c Material You"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final dark:Z

.field private final row:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 16
    const-string v8, "fidelity"

    const-string v9, "content"

    const-string v0, "system"

    const-string v1, "tonal_spot"

    const-string v2, "fruit_salad"

    const-string v3, "monochrome"

    const-string v4, "neutral"

    const-string v5, "vibrant"

    const-string v6, "expressive"

    const-string v7, "rainbow"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    .line 20
    const-string v9, "Fidelity"

    const-string v10, "Content"

    const-string v1, "\u041a\u0430\u043a \u0432 Android"

    const-string v2, "Tonal Spot"

    const-string v3, "Fruit Salad"

    const-string v4, "Monochrome"

    const-string v5, "Neutral"

    const-string v6, "Vibrant"

    const-string v7, "Expressive"

    const-string v8, "Rainbow"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->LABELS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Z)V
    .registers 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    .line 31
    iput-boolean p2, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->dark:Z

    .line 32
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->row:Landroid/widget/FrameLayout;

    .line 33
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->updateRow()V

    .line 34
    return-void
.end method

.method public static createRow(Landroid/app/Activity;Z)Landroid/view/View;
    .registers 3

    .line 37
    new-instance v0, Ldev/fotok/bridge/FoTokPaletteStyleClick;

    invoke-direct {v0, p0, p1}, Ldev/fotok/bridge/FoTokPaletteStyleClick;-><init>(Landroid/app/Activity;Z)V

    iget-object p0, v0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->row:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private label(I)Ljava/lang/String;
    .registers 4

    .line 64
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    sget-object v1, Ldev/fotok/bridge/FoTokPaletteStyleClick;->LABELS:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-static {v0, p1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 45
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static selected(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 41
    sget-object v0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->selectedIndex(Landroid/content/Context;)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method private static selectedIndex(Landroid/content/Context;)I
    .registers 4

    .line 51
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "fotok.appearance.wallpaper_style"

    sget-object v2, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_f} :catch_25

    .line 54
    nop

    .line 55
    move v1, v0

    :goto_11
    sget-object v2, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_24

    .line 56
    sget-object v2, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 57
    return v1

    .line 55
    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 60
    :cond_24
    return v0

    .line 52
    :catch_25
    move-exception p0

    .line 53
    return v0
.end method

.method private updateRow()V
    .registers 6

    .line 68
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    const-string v1, "%1$s \u00b7 \u041f\u0440\u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u043e\u043c Material You"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 69
    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->selectedIndex(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->label(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 70
    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->row:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 71
    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->row:Landroid/widget/FrameLayout;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    const-string v3, "\u0421\u0442\u0438\u043b\u044c Material You"

    iget-boolean v4, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->dark:Z

    invoke-static {v2, v3, v0, p0, v4}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 72
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 87
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 88
    if-ltz p2, :cond_2c

    sget-object p1, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    array-length p1, p1

    if-ge p2, p1, :cond_2c

    iget-object p1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->selectedIndex(Landroid/content/Context;)I

    move-result p1

    if-eq p2, p1, :cond_2c

    .line 89
    iget-object p1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->STYLES:[Ljava/lang/String;

    aget-object p2, v0, p2

    const-string v0, "fotok.appearance.wallpaper_style"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 90
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->updateRow()V

    .line 92
    :cond_2c
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 76
    sget-object p1, Ldev/fotok/bridge/FoTokPaletteStyleClick;->LABELS:[Ljava/lang/String;

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 77
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->label(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    .line 78
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    .line 79
    const-string v2, "\u0421\u0442\u0438\u043b\u044c Material You"

    invoke-static {v1, v2}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    .line 80
    invoke-static {v1}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->selectedIndex(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, p1, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyleClick;->activity:Landroid/app/Activity;

    .line 81
    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 82
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 83
    return-void
.end method
