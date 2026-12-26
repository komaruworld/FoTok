.class public final Ldev/fotok/bridge/FoTokFeedDate;
.super Ljava/lang/Object;
.source "FoTokFeedDate.java"
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

# static fields

.field private static final DATE:I = 0x0

.field private static final DATE_TIME:I = 0x1

.field private static final ENABLED:Ljava/lang/String; = "fotok.feed.show_date"

.field private static final FORMAT:Ljava/lang/String; = "fotok.feed.date_format"

.field private static final FORMAT_TITLE:Ljava/lang/String; = "\u0424\u043e\u0440\u043c\u0430\u0442 \u0434\u0430\u0442\u044b \u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u0438"

.field private static final RELATIVE:I = 0x2

# instance fields

.field private final activity:Landroid/app/Activity;

# direct methods

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    return-void
.end method

.method public static addRows(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .registers 10

    invoke-static {p0, p2}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "fotok.feed.show_date"

    const/4 v5, 0x1

    const-string v2, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0434\u0430\u0442\u0443 \u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u0438"

    const-string v3, "\u0420\u044f\u0434\u043e\u043c \u0441 \u0430\u0432\u0442\u043e\u0440\u043e\u043c \u0432 \u0440\u0435\u043a\u043e\u043c\u0435\u043d\u0434\u0430\u0446\u0438\u044f\u0445"

    move-object v1, p0

    move v6, p2

    invoke-static/range {v1 .. v6}, Ldev/fotok/bridge/FoTokUi;->toggleRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v1, v6}, Ldev/fotok/bridge/FoTokUi;->divider(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {}, Ldev/fotok/bridge/FoTokFeedDate;->examples()[Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Ldev/fotok/bridge/FoTokFeedDate;->selected(Landroid/content/Context;)I

    move-result p2

    aget-object p0, p0, p2

    new-instance p2, Ldev/fotok/bridge/FoTokFeedDate;

    invoke-direct {p2, v1}, Ldev/fotok/bridge/FoTokFeedDate;-><init>(Landroid/app/Activity;)V

    const-string v0, "\u0424\u043e\u0440\u043c\u0430\u0442 \u0434\u0430\u0442\u044b \u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u0438"

    invoke-static {v1, v0, p0, p2, v6}, Ldev/fotok/bridge/FoTokUi;->actionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static examples()[Ljava/lang/String;
    .registers 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x1ee62800

    sub-long v2, v0, v2

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v1, v4}, Ldev/fotok/bridge/FoTokFeedDate;->format(JJI)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {v2, v3, v0, v1, v5}, Ldev/fotok/bridge/FoTokFeedDate;->format(JJI)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v2, v3, v0, v1, v6}, Ldev/fotok/bridge/FoTokFeedDate;->format(JJI)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v4, v5, v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static format(JJI)Ljava/lang/String;
    .registers 11

    const/4 v0, 0x2

    if-ne p4, v0, :cond_23

    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x18

    if-lt p4, v0, :cond_15

    const-wide/16 v0, 0x0

    sub-long/2addr p2, p0

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokFeedDate;->relative(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15
    const-wide/32 v4, 0xea60

    move-wide v0, p0

    move-wide v2, p2

    invoke-static/range {v0 .. v5}, Landroid/text/format/DateUtils;->getRelativeTimeSpanString(JJJ)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23
    move-wide v0, p0

    const/4 p0, 0x1

    if-ne p4, p0, :cond_2a

    const-string p0, "dd.MM.yyyy HH:mm"

    goto :goto_2c

    :cond_2a
    const-string p0, "dd.MM.yyyy"

    :goto_2c
    new-instance p1, Ljava/text/SimpleDateFormat;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, p0, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p0, Ljava/util/Date;

    invoke-direct {p0, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static label(Ljava/lang/String;Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Ljava/lang/String;
    .registers 7

    const-string v0, "homepage_hot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_64

    if-eqz p1, :cond_64

    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->isAd()Z

    move-result p0

    if-nez p0, :cond_64

    invoke-static {p1}, Lcom/ss/android/ugc/aweme/feed/model/AwemeExtKt;->isDelete(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result p0

    if-nez p0, :cond_64

    invoke-static {p1}, Lcom/ss/android/ugc/aweme/feed/model/AwemeExtKt;->isScheduleVideo(Lcom/ss/android/ugc/aweme/feed/model/Aweme;)Z

    move-result p0

    if-eqz p0, :cond_1e

    goto :goto_64

    :cond_1e
    invoke-static {}, Ldev/fotok/bridge/FoTokLanguage;->context()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_64

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedDate;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.feed.show_date"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_32

    goto :goto_64

    :cond_32
    invoke-virtual {p1}, Lcom/ss/android/ugc/aweme/feed/model/Aweme;->getCreateTime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_64

    const-wide v3, 0x20c49ba5e353f7L

    cmp-long p1, v1, v3

    if-lez p1, :cond_46

    goto :goto_64

    :cond_46
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u00b7 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedDate;->selected(Landroid/content/Context;)I

    move-result p0

    invoke-static {v1, v2, v3, v4, p0}, Ldev/fotok/bridge/FoTokFeedDate;->format(JJI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_64
    :goto_64
    return-object v0
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static relative(J)Ljava/lang/String;
    .registers 6

    const-wide/32 v0, 0x5265c00

    cmp-long v2, p0, v0

    if-ltz v2, :cond_a

    sget-object v2, Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;->DAYS:Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;

    goto :goto_22

    :cond_a
    const-wide/32 v0, 0x36ee80

    cmp-long v2, p0, v0

    if-ltz v2, :cond_14

    sget-object v2, Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;->HOURS:Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;

    goto :goto_22

    :cond_14
    const-wide/32 v0, 0xea60

    cmp-long v2, p0, v0

    if-ltz v2, :cond_1e

    sget-object v2, Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;->MINUTES:Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;

    goto :goto_22

    :cond_1e
    sget-object v2, Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;->SECONDS:Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;

    const-wide/16 v0, 0x3e8

    :goto_22
    invoke-static {}, Landroid/icu/text/RelativeDateTimeFormatter;->getInstance()Landroid/icu/text/RelativeDateTimeFormatter;

    move-result-object v3

    div-long/2addr p0, v0

    long-to-double p0, p0

    sget-object v0, Landroid/icu/text/RelativeDateTimeFormatter$Direction;->LAST:Landroid/icu/text/RelativeDateTimeFormatter$Direction;

    invoke-virtual {v3, p0, p1, v0, v2}, Landroid/icu/text/RelativeDateTimeFormatter;->format(DLandroid/icu/text/RelativeDateTimeFormatter$Direction;Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static selected(Landroid/content/Context;)I
    .registers 3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFeedDate;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fotok.feed.date_format"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_11

    const/4 v0, 0x2

    if-gt p0, v0, :cond_11

    return p0

    :cond_11
    return v1
.end method

# virtual methods

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokFeedDate;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.feed.date_format"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    const-string v1, "\u0424\u043e\u0440\u043c\u0430\u0442 \u0434\u0430\u0442\u044b \u043f\u0443\u0431\u043b\u0438\u043a\u0430\u0446\u0438\u0438"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-static {}, Ldev/fotok/bridge/FoTokFeedDate;->examples()[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    invoke-static {v1}, Ldev/fotok/bridge/FoTokFeedDate;->selected(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFeedDate;->activity:Landroid/app/Activity;

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokLanguage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
