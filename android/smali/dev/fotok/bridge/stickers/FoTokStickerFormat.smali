.class public final Ldev/fotok/bridge/FoTokStickerFormat;
.super Ljava/lang/Object;
.source "FoTokStickerFormat.java"

.field public static final GIF:Ljava/lang/String; = "gif"

.field public static final JPEG:Ljava/lang/String; = "jpeg"

.field public static final JPG:Ljava/lang/String; = "jpg"

.field private static final KEY_ANIMATED:Ljava/lang/String; = "fotok.sticker.animated_format"

.field private static final KEY_LEGACY:Ljava/lang/String; = "fotok.sticker.download_format"

.field private static final KEY_STATIC:Ljava/lang/String; = "fotok.sticker.static_format"

.field public static final MP4:Ljava/lang/String; = "mp4"

.field public static final PNG:Ljava/lang/String; = "png"

.field private static final PREFERENCES:Ljava/lang/String; = "fotok"

.field public static final WEBM:Ljava/lang/String; = "webm"

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromIndex(IZ)Ljava/lang/String;
    .registers 4

    .line 25
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p1, :cond_11

    .line 26
    if-ne p0, v1, :cond_9

    .line 27
    const-string p0, "mp4"

    return-object p0

    .line 29
    :cond_9
    if-ne p0, v0, :cond_e

    .line 30
    const-string p0, "webm"

    return-object p0

    .line 32
    :cond_e
    const-string p0, "gif"

    return-object p0

    .line 34
    :cond_11
    if-ne p0, v1, :cond_16

    .line 35
    const-string p0, "jpg"

    return-object p0

    .line 37
    :cond_16
    if-ne p0, v0, :cond_1b

    .line 38
    const-string p0, "jpeg"

    return-object p0

    .line 40
    :cond_1b
    const-string p0, "png"

    return-object p0
.end method

.method public static indexOf(Ljava/lang/String;Z)I
    .registers 5

    .line 44
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_18

    .line 45
    const-string p1, "mp4"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 46
    return v2

    .line 48
    :cond_e
    const-string p1, "webm"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    .line 49
    return v0

    .line 51
    :cond_17
    return v1

    .line 53
    :cond_18
    const-string p1, "jpg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    .line 54
    return v2

    .line 56
    :cond_21
    const-string p1, "jpeg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2a

    .line 57
    return v0

    .line 59
    :cond_2a
    return v1
.end method

.method public static isVideo(Ljava/lang/String;)Z
    .registers 2

    .line 63
    const-string v0, "mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "webm"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method public static mediaCollection(Ljava/lang/String;)Landroid/net/Uri;
    .registers 1

    .line 83
    invoke-static {p0}, Ldev/fotok/bridge/FoTokStickerFormat;->isVideo(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 84
    sget-object p0, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    return-object p0

    .line 86
    :cond_9
    sget-object p0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    return-object p0
.end method

.method public static mimeType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 67
    const-string v0, "mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 68
    const-string p0, "video/mp4"

    return-object p0

    .line 70
    :cond_b
    const-string v0, "webm"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 71
    const-string p0, "video/webm"

    return-object p0

    .line 73
    :cond_16
    const-string v0, "jpg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "jpeg"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_35

    .line 76
    :cond_27
    const-string v0, "png"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    .line 77
    const-string p0, "image/png"

    return-object p0

    .line 79
    :cond_32
    const-string p0, "image/gif"

    return-object p0

    .line 74
    :cond_35
    :goto_35
    const-string p0, "image/jpeg"

    return-object p0
.end method

.method private static normalize(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 3

    .line 121
    if-eqz p1, :cond_17

    .line 122
    const-string p1, "mp4"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 123
    return-object p1

    .line 125
    :cond_b
    const-string p1, "webm"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 126
    return-object p1

    .line 128
    :cond_14
    const-string p0, "gif"

    return-object p0

    .line 130
    :cond_17
    const-string p1, "jpg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 131
    return-object p1

    .line 133
    :cond_20
    const-string p1, "jpeg"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    .line 134
    return-object p1

    .line 136
    :cond_29
    const-string p0, "png"

    return-object p0
.end method

.method public static relativeDirectory(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 90
    invoke-static {p0}, Ldev/fotok/bridge/FoTokStickerFormat;->isVideo(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 91
    const-string p0, "Movies/FoTok/Stickers"

    return-object p0

    .line 93
    :cond_9
    const-string p0, "Pictures/FoTok/Stickers"

    return-object p0
.end method

.method public static save(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 5

    .line 97
    nop

    .line 98
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 99
    if-eqz p2, :cond_d

    const-string v0, "fotok.sticker.animated_format"

    goto :goto_f

    :cond_d
    const-string v0, "fotok.sticker.static_format"

    .line 100
    :goto_f
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-static {p1, p2}, Ldev/fotok/bridge/FoTokStickerFormat;->normalize(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 101
    return-void
.end method

.method public static selected(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 4

    .line 104
    nop

    .line 105
    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 106
    if-nez p1, :cond_17

    .line 107
    const-string p1, "fotok.sticker.static_format"

    const-string v0, "png"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Ldev/fotok/bridge/FoTokStickerFormat;->normalize(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 109
    :cond_17
    const-string p1, "fotok.sticker.animated_format"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 110
    if-nez p1, :cond_28

    .line 111
    const-string p1, "fotok.sticker.download_format"

    const-string v0, "gif"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 113
    :cond_28
    const/4 p0, 0x1

    invoke-static {p1, p0}, Ldev/fotok/bridge/FoTokStickerFormat;->normalize(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static summary(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 4

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u044c \u043a\u0430\u043a ."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokStickerFormat;->selected(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
