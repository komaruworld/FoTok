.class public final Ldev/fotok/bridge/FoTokCommentTime;
.super Ljava/lang/Object;
.source "FoTokCommentTime.java"

.field public static final MODE_STOCK:I = 0x0

.field public static final MODE_LARGEST:I = 0x1

.field public static final MODE_TWO_PARTS:I = 0x2

.field public static final MODE_ALL_PARTS:I = 0x3

.field public static final MODE_DATE:I = 0x4

.field public static final MODE_CUSTOM:I = 0x5

.field private static final DEFAULT_TEMPLATE:Ljava/lang/String; = "{d} {h} {m} {s}"

.field private static final KEY_MODE:Ljava/lang/String; = "fotok.comment_time.mode"

.field private static final KEY_PREVIOUS_YEAR_DATE:Ljava/lang/String; = "fotok.comment_time.previous_year_date"

.field private static final KEY_TEMPLATE:Ljava/lang/String; = "fotok.comment_time.template"

.field private static final PREFERENCES:Ljava/lang/String; = "fotok"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendUnit(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :done

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :append_value

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :append_value
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :done
    return-void
.end method

.method private static context()Landroid/content/Context;
    .registers 5

    const/4 v0, 0x0

    :try_start
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :done

    check-cast v1, Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return-object v0

    :catchall
    move-exception v1

    :done
    return-object v0
.end method

.method public static customTemplate(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "{d} {h} {m} {s}"

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.comment_time.template"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :done

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :done

    move-object v0, v1

    :done
    return-object v0
.end method

.method public static format(J)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, LX/0JDo;->LJFF(J)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0, p0, p1}, Ldev/fotok/bridge/FoTokCommentTime;->format(Ljava/lang/String;J)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static format(JLandroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1, p2}, LX/07Ql;->LIZJ(JLandroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0, p0, p1}, Ldev/fotok/bridge/FoTokCommentTime;->format(Ljava/lang/String;J)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static format(Ljava/lang/String;J)Ljava/lang/String;
    .locals 12

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokCommentTime;->context()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :return_stock

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTime;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.enabled"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :return_stock

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTime;->selected(Landroid/content/Context;)I

    move-result v2

    if-eqz v2, :return_stock

    const-wide/16 v3, 0x3e8
    div-long v3, p1, v3
    long-to-int v3, v3

    if-lez v3, :return_stock

    const/4 v4, 0x4

    if-ne v2, v4, :check_previous_year

    goto :format_date

    :check_previous_year
    const-string v4, "fotok.comment_time.previous_year_date"

    const/4 v5, 0x1

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :format_relative

    invoke-static {v3}, Ldev/fotok/bridge/FoTokCommentTime;->isPreviousYear(I)Z

    move-result v4

    if-eqz v4, :format_relative

    :format_date
    invoke-static {v0, v3}, Ldev/fotok/bridge/FoTokCommentTime;->formatDate(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :format_relative
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    long-to-int v4, v4

    sub-int/2addr v4, v3

    if-gez v4, :split_time

    const/4 v4, 0x0

    :split_time
    const v5, 0x15180

    div-int v6, v4, v5

    rem-int/2addr v4, v5

    const/16 v5, 0xe10

    div-int v7, v4, v5

    rem-int/2addr v4, v5

    const/16 v5, 0x3c

    div-int v8, v4, v5

    rem-int v9, v4, v5

    move v10, v3

    move v11, v6

    const/4 v4, 0x5

    if-ne v2, v4, :format_preset

    move v1, v11

    move v2, v7

    move v3, v8

    move v4, v9

    move v5, v10

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokCommentTime;->formatCustom(Landroid/content/Context;IIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :format_preset
    move v1, v2

    move v2, v11

    move v3, v7

    move v4, v8

    move v5, v9

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Ldev/fotok/bridge/FoTokCommentTime;->formatPreset(Landroid/content/Context;IIIIILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    :catchall
    move-exception v0

    :return_stock
    return-object p0
.end method

.method private static formatCustom(Landroid/content/Context;IIIIILjava/lang/String;)Ljava/lang/String;
    .registers 12

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->customTemplate(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{d}"

    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{h}"

    const/4 v2, 0x1

    invoke-static {p0, p2, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{m}"

    const/4 v2, 0x2

    invoke-static {p0, p3, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{s}"

    const/4 v2, 0x3

    invoke-static {p0, p4, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{date}"

    invoke-static {p0, p5}, Ldev/fotok/bridge/FoTokCommentTime;->formatDate(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{ago}"

    const/4 v2, 0x7

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :done

    return-object p6

    :done
    return-object v0
.end method

.method private static formatDate(Landroid/content/Context;I)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    int-to-long v1, p1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static formatPreset(Landroid/content/Context;IIIIILjava/lang/String;)Ljava/lang/String;
    .registers 12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :check_two_parts

    const/4 v3, 0x1

    goto :append_days

    :check_two_parts
    const/4 v2, 0x2

    if-ne p1, v2, :all_parts

    const/4 v3, 0x2

    goto :append_days

    :all_parts
    const v3, 0x7fffffff

    :append_days
    if-eqz p2, :append_hours

    const/4 v2, 0x0

    invoke-static {p0, p2, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->appendUnit(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    if-ge v1, v3, :finish

    :append_hours
    if-eqz p3, :append_minutes

    const/4 v2, 0x1

    invoke-static {p0, p3, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->appendUnit(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    if-ge v1, v3, :finish

    :append_minutes
    if-eqz p4, :append_seconds

    const/4 v2, 0x2

    invoke-static {p0, p4, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->appendUnit(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    if-ge v1, v3, :finish

    :append_seconds
    if-eqz p5, :finish

    const/4 v2, 0x3

    invoke-static {p0, p5, v2}, Ldev/fotok/bridge/FoTokCommentTime;->unit(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldev/fotok/bridge/FoTokCommentTime;->appendUnit(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :finish
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :to_string

    return-object p6

    :to_string
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static isPreviousYear(I)Z
    .registers 10

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    int-to-long v4, p0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ge v0, v2, :same_year

    const/4 v0, 0x1

    return v0

    :same_year
    const/4 v0, 0x0

    return v0
.end method

.method public static label(Landroid/content/Context;I)Ljava/lang/String;
    .registers 8

    packed-switch p1, :labels

    const-string v0, "Как в TikTok"

    const-string v1, "TikTok default"

    const-string v2, "Як у TikTok"

    const-string v3, "TikTok 默认"

    goto :translate

    :stock
    const-string v0, "Как в TikTok"

    const-string v1, "TikTok default"

    const-string v2, "Як у TikTok"

    const-string v3, "TikTok 默认"

    goto :translate

    :largest
    const-string v0, "Крупнейшая часть · 2д"

    const-string v1, "Largest part · 2d"

    const-string v2, "Найбільша частина · 2д"

    const-string v3, "最大单位 · 2天"

    goto :translate

    :two_parts
    const-string v0, "Две части · 2д 4ч"

    const-string v1, "Two parts · 2d 4h"

    const-string v2, "Дві частини · 2д 4год"

    const-string v3, "两个单位 · 2天 4时"

    goto :translate

    :all_parts
    const-string v0, "Все ненулевые · 2д 4ч 7м 12с"

    const-string v1, "All non-zero · 2d 4h 7m 12s"

    const-string v2, "Усі ненульові · 2д 4год 7хв 12с"

    const-string v3, "全部非零 · 2天 4时 7分 12秒"

    goto :translate

    :date
    const-string v0, "Дата · 27.07.2026"

    const-string v1, "Date · 07/27/2026"

    const-string v2, "Дата · 27.07.2026"

    const-string v3, "日期 · 2026/07/27"

    goto :translate

    :custom
    const-string v0, "Свой шаблон"

    const-string v1, "Custom template"

    const-string v2, "Власний шаблон"

    const-string v3, "自定义模板"

    :translate
    invoke-static {p0, v0, v1, v2, v3}, Ldev/fotok/bridge/FoTokCommentTime;->localized(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :labels
    .packed-switch 0x0
        :stock
        :largest
        :two_parts
        :all_parts
        :date
        :custom
    .end packed-switch
.end method

.method private static localized(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-static {p0}, Ldev/fotok/bridge/FoTokLanguage;->code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :check_ukrainian

    return-object p2

    :check_ukrainian
    const-string v1, "uk"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :check_chinese

    return-object p3

    :check_chinese
    const-string v1, "zh-Hans"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :russian

    return-object p4

    :russian
    return-object p1
.end method

.method public static options(Landroid/content/Context;)[Ljava/lang/String;
    .registers 4

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    :loop
    const/4 v2, 0x6

    if-ge v1, v2, :done

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :loop

    :done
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

.method public static saveMode(Landroid/content/Context;I)V
    .registers 5

    if-eqz p0, :done

    if-ltz p1, :reset

    const/4 v0, 0x5

    if-gt p1, v0, :reset

    goto :save

    :reset
    const/4 p1, 0x0

    :save
    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.comment_time.mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method public static saveTemplate(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    if-eqz p0, :done

    if-eqz p1, :use_default

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :save

    :use_default
    const-string p1, "{d} {h} {m} {s}"

    :save
    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fotok.comment_time.template"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :done
    return-void
.end method

.method public static selected(Landroid/content/Context;)I
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.comment_time.mode"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :done

    const/4 v2, 0x5

    if-gt v1, v2, :done

    move v0, v1

    :done
    return v0
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTime;->selected(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Ldev/fotok/bridge/FoTokCommentTime;->label(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static text(Landroid/content/Context;I)Ljava/lang/String;
    .registers 8

    packed-switch p1, :labels

    const-string v0, "Время комментариев"

    const-string v1, "Comment time"

    const-string v2, "Час коментарів"

    const-string v3, "评论时间"

    goto :translate

    :title
    const-string v0, "Время комментариев"

    const-string v1, "Comment time"

    const-string v2, "Час коментарів"

    const-string v3, "评论时间"

    goto :translate

    :previous_year_title
    const-string v0, "Прошлые годы — датой"

    const-string v1, "Previous years as dates"

    const-string v2, "Минулі роки — датою"

    const-string v3, "往年显示日期"

    goto :translate

    :previous_year_summary
    const-string v0, "Старые комментарии показываются как в TikTok"

    const-string v1, "Old comments match TikTok's date style"

    const-string v2, "Старі коментарі показуються як у TikTok"

    const-string v3, "旧评论沿用 TikTok 日期样式"

    goto :translate

    :custom_title
    const-string v0, "Свой шаблон времени"

    const-string v1, "Custom time template"

    const-string v2, "Власний шаблон часу"

    const-string v3, "自定义时间模板"

    goto :translate

    :custom_help
    const-string v0, "Плейсхолдеры: {d} {h} {m} {s} {date} {ago}. Нулевые части скрываются, единицы переводятся автоматически."

    const-string v1, "Placeholders: {d} {h} {m} {s} {date} {ago}. Zero parts are hidden and units are translated automatically."

    const-string v2, "Плейсхолдери: {d} {h} {m} {s} {date} {ago}. Нульові частини приховуються, одиниці перекладаються автоматично."

    const-string v3, "占位符：{d} {h} {m} {s} {date} {ago}。零值会隐藏，单位会自动翻译。"

    goto :translate

    :save
    const-string v0, "Сохранить"

    const-string v1, "Save"

    const-string v2, "Зберегти"

    const-string v3, "保存"

    goto :translate

    :cancel
    const-string v0, "Отмена"

    const-string v1, "Cancel"

    const-string v2, "Скасувати"

    const-string v3, "取消"

    goto :translate

    :ago
    const-string v0, "назад"

    const-string v1, "ago"

    const-string v2, "тому"

    const-string v3, "前"

    goto :translate

    :day
    const-string v0, "д"

    const-string v1, "d"

    const-string v2, "д"

    const-string v3, "天"

    goto :translate

    :hour
    const-string v0, "ч"

    const-string v1, "h"

    const-string v2, "год"

    const-string v3, "时"

    goto :translate

    :minute
    const-string v0, "м"

    const-string v1, "m"

    const-string v2, "хв"

    const-string v3, "分"

    goto :translate

    :second
    const-string v0, "с"

    const-string v1, "s"

    const-string v2, "с"

    const-string v3, "秒"

    :translate
    invoke-static {p0, v0, v1, v2, v3}, Ldev/fotok/bridge/FoTokCommentTime;->localized(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :labels
    .packed-switch 0x0
        :title
        :previous_year_title
        :previous_year_summary
        :custom_title
        :custom_help
        :save
        :cancel
        :ago
        :day
        :hour
        :minute
        :second
    .end packed-switch
.end method

.method private static unit(Landroid/content/Context;II)Ljava/lang/String;
    .registers 6

    if-lez p1, :empty

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, p2, 0x8

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokCommentTime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :empty
    const-string v0, ""

    return-object v0
.end method
