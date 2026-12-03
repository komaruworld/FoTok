.class public final Ldev/fotok/bridge/FoTokRegion;
.super Ljava/lang/Object;
.source "FoTokRegion.java"

.field private static volatile runtimeRegion:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 1

    .line 10
    const-string v0, "UA"

    sput-object v0, Ldev/fotok/bridge/FoTokRegion;->runtimeRegion:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static context()Landroid/content/Context;
    .registers 5

    .line 66
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 67
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 68
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 69
    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :cond_21

    check-cast v1, Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    return-object v0

    .line 71
    :cond_21
    goto :goto_23

    .line 70
    :catchall_22
    move-exception v1

    .line 72
    :goto_23
    return-object v0
.end method

.method private static enabled()Z
    .registers 4

    const/4 v0, 0x1

    :try_start
    invoke-static {}, Ldev/fotok/bridge/FoTokRegion;->context()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :done

    invoke-static {v1}, Ldev/fotok/bridge/FoTokRegion;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fotok.enabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end
    .catchall {:try_start .. :try_end} :catchall

    return v0

    :catchall
    move-exception v1

    :done
    return v0
.end method

.method public static intValue(Ljava/lang/String;)I
    .registers 3

    .line 37
    invoke-static {}, Ldev/fotok/bridge/FoTokRegion;->region()Ljava/lang/String;

    move-result-object v0

    .line 38
    const-string v1, "mcc"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->mcc(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 39
    :cond_11
    const-string v1, "mnc"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->mnc(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 40
    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private static language(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "UA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ua_language

    const-string p0, "uk"

    return-object p0

    :cond_ua_language
    .line 86
    const-string v0, "RU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "ru"

    return-object p0

    .line 87
    :cond_b
    const-string v0, "FR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "fr"

    return-object p0

    .line 88
    :cond_16
    const-string v0, "DE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "de"

    return-object p0

    .line 89
    :cond_21
    const-string v0, "ES"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    const-string v0, "MX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_77

    .line 90
    :cond_32
    const-string v0, "BR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const-string p0, "pt"

    return-object p0

    .line 91
    :cond_3d
    const-string v0, "JP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    const-string p0, "ja"

    return-object p0

    .line 92
    :cond_48
    const-string v0, "KR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    const-string p0, "ko"

    return-object p0

    .line 93
    :cond_53
    const-string v0, "ID"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    const-string p0, "id"

    return-object p0

    .line 94
    :cond_5e
    const-string v0, "TR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    const-string p0, "tr"

    return-object p0

    .line 95
    :cond_69
    const-string v0, "IT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_74

    const-string p0, "it"

    return-object p0

    .line 96
    :cond_74
    const-string p0, "en"

    return-object p0

    .line 89
    :cond_77
    :goto_77
    const-string p0, "es"

    return-object p0
.end method

.method private static mcc(Ljava/lang/String;)I
    .registers 2

    const-string v0, "UA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ua_mcc

    const/16 p0, 0xff

    return p0

    :cond_ua_mcc
    .line 140
    const-string v0, "RU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 p0, 0xfa

    return p0

    .line 141
    :cond_b
    const-string v0, "GB"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 p0, 0xea

    return p0

    .line 142
    :cond_16
    const-string v0, "DE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/16 p0, 0x106

    return p0

    .line 143
    :cond_21
    const-string v0, "FR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/16 p0, 0xd0

    return p0

    .line 144
    :cond_2c
    const-string v0, "IT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/16 p0, 0xde

    return p0

    .line 145
    :cond_37
    const-string v0, "ES"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const/16 p0, 0xd6

    return p0

    .line 146
    :cond_42
    const-string v0, "JP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const/16 p0, 0x1b8

    return p0

    .line 147
    :cond_4d
    const-string v0, "KR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const/16 p0, 0x1c2

    return p0

    .line 148
    :cond_58
    const-string v0, "ID"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const/16 p0, 0x1fe

    return p0

    .line 149
    :cond_63
    const-string v0, "TR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const/16 p0, 0x11e

    return p0

    .line 150
    :cond_6e
    const-string v0, "BR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    const/16 p0, 0x2d4

    return p0

    .line 151
    :cond_79
    const-string v0, "MX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    const/16 p0, 0x14e

    return p0

    .line 152
    :cond_84
    const-string v0, "CA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    const/16 p0, 0x12e

    return p0

    .line 153
    :cond_8f
    const-string v0, "AU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9a

    const/16 p0, 0x1f9

    return p0

    .line 154
    :cond_9a
    const/16 p0, 0x136

    return p0
.end method

.method private static mnc(Ljava/lang/String;)I
    .registers 4

    const-string v0, "UA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ua_mnc

    const/4 p0, 0x3

    return p0

    :cond_ua_mnc
    .line 158
    const-string v0, "RU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 159
    :cond_a
    const-string v0, "GB"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/16 p0, 0x1e

    return p0

    .line 160
    :cond_15
    const-string v0, "DE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    return v1

    .line 161
    :cond_1e
    const-string v0, "FR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    return v1

    .line 162
    :cond_27
    const-string v0, "IT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    return v1

    .line 163
    :cond_30
    const-string v0, "ES"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    const/4 p0, 0x7

    return p0

    .line 164
    :cond_3a
    const-string v0, "JP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0xa

    if-eqz v0, :cond_45

    return v2

    .line 165
    :cond_45
    const-string v0, "KR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    const/4 p0, 0x5

    return p0

    .line 166
    :cond_4f
    const-string v0, "ID"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    return v2

    .line 167
    :cond_58
    const-string v0, "TR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    return v1

    .line 168
    :cond_61
    const-string v0, "BR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    const/4 p0, 0x6

    return p0

    .line 169
    :cond_6b
    const-string v0, "MX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    const/16 p0, 0x14

    return p0

    .line 170
    :cond_76
    const-string v0, "CA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    const/16 p0, 0x2d0

    return p0

    .line 171
    :cond_81
    const-string v0, "AU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8a

    return v1

    .line 172
    :cond_8a
    const/16 p0, 0x104

    return p0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 76
    const-string v0, "UA"

    if-nez p0, :cond_5

    return-object v0

    .line 77
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 78
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_17

    return-object v0

    .line 79
    :cond_17
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 80
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 81
    const/16 v3, 0x41

    if-lt v1, v3, :cond_2f

    const/16 v4, 0x5a

    if-gt v1, v4, :cond_2f

    if-lt v2, v3, :cond_2f

    if-le v2, v4, :cond_2e

    goto :goto_2f

    .line 82
    :cond_2e
    return-object p0

    .line 81
    :cond_2f
    :goto_2f
    return-object v0
.end method

.method private static operator(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRegion;->mcc(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ldev/fotok/bridge/FoTokRegion;->mnc(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const-string p0, "%02d"

    invoke-static {v1, p0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static operatorName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "UA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ua_operator_name

    const-string p0, "Kyivstar"

    return-object p0

    :cond_ua_operator_name
    .line 122
    const-string v0, "RU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "MTS RUS"

    return-object p0

    .line 123
    :cond_b
    const-string v0, "GB"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "EE"

    return-object p0

    .line 124
    :cond_16
    const-string v0, "DE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "Telekom.de"

    return-object p0

    .line 125
    :cond_21
    const-string v0, "FR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "Orange F"

    return-object p0

    .line 126
    :cond_2c
    const-string v0, "IT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string p0, "TIM"

    return-object p0

    .line 127
    :cond_37
    const-string v0, "ES"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p0, "Movistar"

    return-object p0

    .line 128
    :cond_42
    const-string v0, "JP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p0, "NTT DOCOMO"

    return-object p0

    .line 129
    :cond_4d
    const-string v0, "KR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string p0, "SKTelecom"

    return-object p0

    .line 130
    :cond_58
    const-string v0, "ID"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const-string p0, "Telkomsel"

    return-object p0

    .line 131
    :cond_63
    const-string v0, "TR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const-string p0, "Turkcell"

    return-object p0

    .line 132
    :cond_6e
    const-string v0, "BR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    const-string p0, "Vivo"

    return-object p0

    .line 133
    :cond_79
    const-string v0, "MX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    const-string p0, "Telcel"

    return-object p0

    .line 134
    :cond_84
    const-string v0, "CA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    const-string p0, "Rogers"

    return-object p0

    .line 135
    :cond_8f
    const-string v0, "AU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9a

    const-string p0, "Telstra"

    return-object p0

    .line 136
    :cond_9a
    const-string p0, "T-Mobile"

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 61
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static region()Ljava/lang/String;
    .registers 3

    .line 50
    invoke-static {}, Ldev/fotok/bridge/FoTokRegion;->context()Landroid/content/Context;

    move-result-object v0

    .line 51
    sget-object v1, Ldev/fotok/bridge/FoTokRegion;->runtimeRegion:Ljava/lang/String;

    .line 52
    if-eqz v0, :cond_12

    .line 53
    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "fotok.region"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 55
    :cond_12
    invoke-static {v1}, Ldev/fotok/bridge/FoTokRegion;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    sput-object v0, Ldev/fotok/bridge/FoTokRegion;->runtimeRegion:Ljava/lang/String;

    .line 57
    return-object v0
.end method

.method public static setRegion(Ljava/lang/String;)V
    .registers 1

    .line 15
    invoke-static {p0}, Ldev/fotok/bridge/FoTokRegion;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Ldev/fotok/bridge/FoTokRegion;->runtimeRegion:Ljava/lang/String;

    .line 16
    return-void
.end method

.method private static timeZone(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "UA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ua_time_zone

    const-string p0, "Europe/Kyiv"

    return-object p0

    :cond_ua_time_zone
    .line 100
    const-string v0, "RU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "Europe/Moscow"

    return-object p0

    .line 101
    :cond_b
    const-string v0, "GB"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "Europe/London"

    return-object p0

    .line 102
    :cond_16
    const-string v0, "DE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "Europe/Berlin"

    return-object p0

    .line 103
    :cond_21
    const-string v0, "FR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "Europe/Paris"

    return-object p0

    .line 104
    :cond_2c
    const-string v0, "IT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string p0, "Europe/Rome"

    return-object p0

    .line 105
    :cond_37
    const-string v0, "ES"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p0, "Europe/Madrid"

    return-object p0

    .line 106
    :cond_42
    const-string v0, "JP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p0, "Asia/Tokyo"

    return-object p0

    .line 107
    :cond_4d
    const-string v0, "KR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string p0, "Asia/Seoul"

    return-object p0

    .line 108
    :cond_58
    const-string v0, "ID"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const-string p0, "Asia/Jakarta"

    return-object p0

    .line 109
    :cond_63
    const-string v0, "TR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    const-string p0, "Europe/Istanbul"

    return-object p0

    .line 110
    :cond_6e
    const-string v0, "BR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    const-string p0, "America/Sao_Paulo"

    return-object p0

    .line 111
    :cond_79
    const-string v0, "MX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    const-string p0, "America/Mexico_City"

    return-object p0

    .line 112
    :cond_84
    const-string v0, "CA"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    const-string p0, "America/Toronto"

    return-object p0

    .line 113
    :cond_8f
    const-string v0, "AU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9a

    const-string p0, "Australia/Sydney"

    return-object p0

    .line 114
    :cond_9a
    const-string p0, "America/New_York"

    return-object p0
.end method

.method public static value(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 19
    invoke-static {}, Ldev/fotok/bridge/FoTokRegion;->enabled()Z

    move-result v0

    if-nez v0, :cond_b

    .line 20
    invoke-static {p0}, Ldev/fotok/bridge/FoTokNative;->value(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 22
    :cond_b
    invoke-static {}, Ldev/fotok/bridge/FoTokRegion;->region()Ljava/lang/String;

    move-result-object v0

    .line 23
    const-string v1, "country_iso"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    return-object v0

    .line 24
    :cond_18
    const-string v1, "sim_country_iso"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 25
    :cond_27
    const-string v1, "network_country_iso"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 26
    :cond_36
    const-string v1, "sim_operator"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->operator(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 27
    :cond_43
    const-string v1, "network_operator"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->operator(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 28
    :cond_50
    const-string v1, "sim_operator_name"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->operatorName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 29
    :cond_5d
    const-string v1, "network_operator_name"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->operatorName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :cond_6a
    const-string v1, "locale"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8e

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->language(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "_"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :cond_8e
    const-string v1, "language_tag"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->language(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 32
    :cond_b2
    const-string v1, "time_zone"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bf

    invoke-static {v0}, Ldev/fotok/bridge/FoTokRegion;->timeZone(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 33
    :cond_bf
    invoke-static {p0}, Ldev/fotok/bridge/FoTokNative;->value(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
