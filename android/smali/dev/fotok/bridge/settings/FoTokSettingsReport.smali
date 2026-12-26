.class public final Ldev/fotok/bridge/FoTokSettingsReport;
.super Ljava/lang/Object;
.source "FoTokSettingsReport.java"

# static fields

.field private static final AB_PREFIX:Ljava/lang/String; = "fotok.ab."

.field private static final FLAG:Ljava/util/regex/Pattern; = null

.field private static final MAX_FLAGS:I = 0x96

.field private static final TEXT_LIMIT:I = 0x400

# instance fields

.field private final context:Landroid/content/Context;

.field private final output:Ljava/lang/StringBuilder;

.field private final settings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation
.end field

# direct methods

.method static constructor <clinit>()V
    .registers 1

    const-string v0, "[a-zA-Z0-9_.-]{1,128}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ldev/fotok/bridge/FoTokSettingsReport;->FLAG:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string p2, "fotok"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    return-void
.end method

.method private appearance()V
    .registers 8

    const-string v0, "appearance"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "icon.pack"

    const-string v1, "default"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "font_source"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "appearance.wallpaper_colors"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "appearance.wallpaper_style"

    const-string v3, "system"

    invoke-direct {p0, v0, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "accent.color"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->number(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_28

    goto :goto_38

    :cond_28
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v5, v6, v2

    const-string v5, "#%08X"

    invoke-static {v1, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_38
    if-eqz v3, :cond_3c

    move v3, v4

    goto :goto_3d

    :cond_3c
    move v3, v2

    :goto_3d
    invoke-direct {p0, v0, v1, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string v0, "accent.scope"

    const-string v1, "likes"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "accent.likes"

    invoke-direct {p0, v0, v4}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "accent.inbox"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "accent.follow"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    return-void
.end method

.method public static append(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ldev/fotok/bridge/FoTokSettingsReport;

    invoke-direct {v0, p0, p1}, Ldev/fotok/bridge/FoTokSettingsReport;-><init>(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    invoke-direct {v0, p2}, Ldev/fotok/bridge/FoTokSettingsReport;->device(Ljava/lang/String;)V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->general()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->experiments()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->feed()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->comments()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->privacy()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->appearance()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->downloads()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->notifications()V

    invoke-direct {v0}, Ldev/fotok/bridge/FoTokSettingsReport;->diagnostics()V

    return-void
.end method

.method private appendFlags(Ljava/lang/String;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string v1, "\n  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1c

    iget-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string v0, " {}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1c
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    add-int/lit8 v1, p2, 0x1

    const/16 v2, 0x96

    if-lt p2, v2, :cond_3f

    iget-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string p2, "\n    # truncated"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_3f
    iget-object p2, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string v2, "\n    "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ldev/fotok/bridge/FoTokSettingsReport;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move p2, v1

    goto :goto_25

    :cond_61
    return-void
.end method

.method private varargs choice(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->number(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_d

    array-length v2, p2

    if-ge v1, v2, :cond_d

    aget-object p2, p2, v1

    goto :goto_f

    :cond_d
    const-string p2, "?"

    :goto_f
    if-eqz v1, :cond_12

    const/4 v0, 0x1

    :cond_12
    invoke-direct {p0, p1, p2, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void
.end method

.method private comments()V
    .registers 9

    const-string v0, "comments"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "comment_filter.enabled"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "comment_filter.min_words"

    const/4 v2, 0x3

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "comment_filter.max_chars"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "comment_filter.min_likes"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "comment_filter.min_replies"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "comment_filter.blocked_words"

    const-string v2, ""

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "comment_filter.blocked_nicknames"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "comment_photo"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "comment_sticker"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v6, "date"

    const-string v7, "custom"

    const-string v2, "TikTok"

    const-string v3, "largest"

    const-string v4, "two_parts"

    const-string v5, "all_parts"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "comment_time.mode"

    invoke-direct {p0, v2, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->choice(Ljava/lang/String;[Ljava/lang/String;)V

    const-string v0, "comment_time.template"

    const-string v2, "{d} {h} {m} {s}"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "comment_time.previous_year_date"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "autostreak"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "autostreak.sticker_id"

    const-string v3, "44538806787"

    invoke-direct {p0, v0, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "composer.hide_sticker_suggestions"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "messages.inline_time"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.voice_comments"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "messages.show_all_bubbles"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    return-void
.end method

.method private configured(Ljava/lang/String;)V
    .registers 4

    const-string v0, ""

    invoke-direct {p0, p1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "custom"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    :cond_12
    return-void
.end method

.method private customFlags()V
    .registers 8

    const-string v0, "custom_flags"

    const-string v1, "ab.custom.boolean"

    const-string v2, ""

    invoke-direct {p0, v1, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    return-void

    :cond_11
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    :try_start_16
    new-instance v3, Ljava/io/StringReader;

    invoke-direct {v3, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/Properties;->load(Ljava/io/Reader;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1e} :catch_67
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_1e} :catch_67

    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2b
    :goto_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_63

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ldev/fotok/bridge/FoTokSettingsReport;->FLAG:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_2b

    const-string v6, "true"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5b

    const-string v6, "false"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2b

    :cond_5b
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    :cond_63
    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->appendFlags(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    :catch_67
    const-string v1, "invalid"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void
.end method

.method private device(Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsReport;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_13} :catch_14

    goto :goto_16

    :catch_14
    const-string v1, "unknown"

    :goto_16
    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string v3, "# "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokSettingsReport;->context:Landroid/content/Context;

    const-string v4, "\u041f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0442\u0435\u043a\u0441\u0442 \u0444\u0438\u043b\u044c\u0442\u0440\u043e\u0432."

    invoke-static {v3, v4}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "device"

    invoke-direct {p0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "model"

    invoke-direct {p0, v3, v2, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string v2, "android"

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-direct {p0, v2, v3, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "sdk"

    invoke-direct {p0, v3, v2, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    sget-object v2, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v2, v2, v0

    const-string v3, "abi"

    invoke-direct {p0, v3, v2, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string v2, "app"

    invoke-direct {p0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v2, "tiktok"

    invoke-direct {p0, v2, v1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string v1, "fotok"

    invoke-direct {p0, v1, p1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string p1, "region"

    const-string v0, "UA"

    invoke-direct {p0, p1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private diagnostics()V
    .registers 10

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->context:Landroid/content/Context;

    const-string v1, "fotok_updates"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    const-string v1, "channel"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "beta"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "mode"

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "auto"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "notify"

    if-nez v7, :cond_34

    const-string v7, "manual"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    goto :goto_34

    :cond_32
    move-object v6, v8

    goto :goto_36

    :cond_34
    :goto_34
    check-cast v6, Ljava/lang/String;

    :goto_36
    const-string v7, "ota"

    invoke-direct {p0, v7}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    if-eqz v3, :cond_3e

    goto :goto_40

    :cond_3e
    const-string v4, "stable"

    :goto_40
    invoke-direct {p0, v1, v4, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    xor-int/2addr v1, v3

    invoke-direct {p0, v5, v6, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v4, "unmetered"

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p0, v4, v1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string v0, "diagnostics"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "rss.enabled"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "rss.urls"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->configured(Ljava/lang/String;)V

    const-string v0, "http_log.enabled"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "json_menu.enabled"

    invoke-direct {p0, v0, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "view_inspector"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    const-string v1, "fotok.fake_streak.days"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b5

    const-string v0, "fake_streak.days"

    const/16 v1, 0x168

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "fake_streak.level"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "fake_streak.delay"

    const/16 v1, 0x2710

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "fake_streak.direct"

    invoke-direct {p0, v0, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "fake_streak.preload"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "fake_streak.open"

    invoke-direct {p0, v0, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "fake_streak.fake_level"

    invoke-direct {p0, v0, v3}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "fake_streak.effect_font"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    :cond_b5
    return-void
.end method

.method private downloads()V
    .registers 5

    const-string v0, "downloads"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "download.ask_quality"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "watermark.remove"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "sticker.static_format"

    const-string v2, "png"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sticker.download_format"

    const-string v2, "gif"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "sticker.animated_format"

    invoke-direct {p0, v3, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-direct {p0, v3, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    const-string v0, "download.media_folder"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->configured(Ljava/lang/String;)V

    const-string v0, "download.sticker_folder"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->configured(Ljava/lang/String;)V

    return-void
.end method

.method private experiments()V
    .registers 7

    const-string v0, "experiments"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "quick.new_profile"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.profile_banner"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.new_theme"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.camera2"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.upload_quality"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.default_booleans"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iget-object v2, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_34
    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_76

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_34

    const-string v5, "fotok.ab."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_34

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    const/16 v3, 0x9

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ldev/fotok/bridge/FoTokSettingsReport;->FLAG:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_34

    :cond_76
    const-string v1, "ab_flags"

    invoke-direct {p0, v1, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->appendFlags(Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokSettingsReport;->customFlags()V

    return-void
.end method

.method private feed()V
    .registers 6

    const-string v0, "feed"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "ads"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "tiktok_you"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "search.hide_popular_queries"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "ai_button"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "photo"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "video"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "stream"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.auto_translate"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.fyp_auto_scroll"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.video_3x_speed"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "playback.hold_slide_2x_lock"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "quick.background_play"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "playback.clear_display_lock"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "feed.show_date"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "dd.MM.yyyy HH:mm"

    const-string v3, "relative"

    const-string v4, "dd.MM.yyyy"

    filled-new-array {v4, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "feed.date_format"

    invoke-direct {p0, v3, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->choice(Ljava/lang/String;[Ljava/lang/String;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    const-string v3, "fotok.playback.remembered_speed"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Ljava/lang/Float;

    if-eqz v3, :cond_7c

    move-object v3, v0

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const/high16 v4, 0x3f800000

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_76

    goto :goto_77

    :cond_76
    move v1, v2

    :goto_77
    const-string v3, "playback.speed"

    invoke-direct {p0, v3, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    :cond_7c
    const-string v0, "hide_count.views"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "hide_count.likes"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "hide_count.comments"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "hide_count.replies"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "hide_count.reposts"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "hide_count.saves"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    return-void
.end method

.method private field(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ldev/fotok/bridge/FoTokSettingsReport;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-direct {p0, p1, v0, p2}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void
.end method

.method private general()V
    .registers 4

    const-string v0, "general"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "enabled"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "ui.language"

    const-string v2, "auto"

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->field(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "links.open_external_directly"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "links.clean_share"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "display.system_brightness"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    return-void
.end method

.method private integer(Ljava/lang/String;I)V
    .registers 5

    invoke-direct {p0, p1, p2}, Ldev/fotok/bridge/FoTokSettingsReport;->number(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eq v0, p2, :cond_c

    const/4 p2, 0x1

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    :goto_d
    invoke-direct {p0, p1, v1, p2}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void
.end method

.method private notifications()V
    .registers 3

    const-string v0, "notifications"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "notifications.hide_video_likes"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_repost_likes"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_comment_likes"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_followers"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_mentions"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_repost_replies"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_replies"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_comments"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_posts"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_profile_views"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_other"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "notifications.hide_all_activity"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    return-void
.end method

.method private number(Ljava/lang/String;I)I
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fotok."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1f

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_1f
    return p2
.end method

.method private privacy()V
    .registers 3

    const-string v0, "privacy"

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokSettingsReport;->section(Ljava/lang/String;)V

    const-string v0, "privacy.hide_activity_status"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "privacy.hide_read_receipts"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "privacy.hide_typing"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "privacy.hide_story_views"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "privacy.hide_profile_views"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "deleted.enabled"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "deleted.retention_days"

    const/16 v1, 0x1e

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->integer(Ljava/lang/String;I)V

    const-string v0, "deleted.cache_stickers"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    const-string v0, "deleted.cache_voice"

    invoke-direct {p0, v0, v1}, Ldev/fotok/bridge/FoTokSettingsReport;->toggle(Ljava/lang/String;Z)V

    return-void
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x400

    if-le v0, v1, :cond_2b

    const/16 v0, 0x3ff

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_15

    move v1, v0

    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2b
    invoke-static {p0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0085"

    const-string v1, "\\u0085"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u2028"

    const-string v1, "\\u2028"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u2029"

    const-string v1, "\\u2029"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private row(Ljava/lang/String;Ljava/lang/Object;Z)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string v1, "\n  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    instance-of p1, p2, Ljava/lang/String;

    if-eqz p1, :cond_1f

    iget-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ldev/fotok/bridge/FoTokSettingsReport;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_24

    :cond_1f
    iget-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_24
    if-eqz p3, :cond_2d

    iget-object p1, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string p2, "  # changed"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2d
    return-void
.end method

.method private section(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->output:Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fotok."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1b

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_1b
    return-object p2
.end method

.method private toggle(Ljava/lang/String;Z)V
    .registers 6

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fotok."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_26

    const-string v1, "ads"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSettingsReport;->settings:Ljava/util/Map;

    const-string v1, "fotok.hide_ads"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_26
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_31

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_32

    :cond_31
    move v0, p2

    :goto_32
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eq v0, p2, :cond_3a

    const/4 p2, 0x1

    goto :goto_3b

    :cond_3a
    const/4 p2, 0x0

    :goto_3b
    invoke-direct {p0, p1, v1, p2}, Ldev/fotok/bridge/FoTokSettingsReport;->row(Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void
.end method
