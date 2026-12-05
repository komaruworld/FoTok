.class public final Ldev/fotok/bridge/FoTokPaletteStyles;
.super Ljava/lang/Object;
.source "FoTokPaletteStyles.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final FIRST_TONE:I = 0x106001d

.field public static volatile current:Ldev/fotok/bridge/FoTokPaletteStyles;


# instance fields
.field private final application:Landroid/app/Application;

.field volatile cancelled:Z

.field private colors:[I

.field private final main:Landroid/os/Handler;

.field provider:Landroid/content/res/loader/ResourcesProvider;

.field final style:Ljava/lang/String;

.field final systemAccent:I

.field private systemTones:[I

.field final wallpaperSeed:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Landroid/app/Application;Landroid/os/Handler;Ljava/lang/String;ILjava/lang/Integer;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->application:Landroid/app/Application;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->main:Landroid/os/Handler;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    iput p4, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->systemAccent:I

    iput-object p5, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->wallpaperSeed:Ljava/lang/Integer;

    return-void
.end method

.method public static indicatorColor(Landroid/content/res/Resources;Z)I
    .registers 5

    sget-object v0, Ldev/fotok/bridge/FoTokPaletteStyles;->current:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz v0, :cond_1a

    iget-object v1, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    const-string v2, "neutral"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "tonal_spot"

    iget-object v0, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    if-eqz p1, :cond_23

    if-nez v0, :cond_23

    const p1, 0x106003b

    goto :goto_26

    :cond_23
    const p1, 0x106003f

    :goto_26
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokPaletteStyles;->read(Landroid/content/res/Resources;I)I

    move-result p0

    return p0
.end method

.method private static native nativeColors(ILjava/lang/String;)[I
.end method

.method private prepareProvider()Landroid/content/res/loader/ResourcesProvider;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "fotok-colors"

    const-string v2, ".arsc"

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    :try_start_e
    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->application:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "fotok-wallpaper.arsc"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_63

    :try_start_1a
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1f
    .catchall {:try_start_1a .. :try_end_1f} :catchall_57

    :try_start_1f
    iget-object v3, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    invoke-static {v1, v2, v3}, Ldev/fotok/bridge/FoTokPaletteTable;->write(Ljava/io/InputStream;Ljava/io/OutputStream;[I)V
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_4d

    :try_start_24
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_57

    if-eqz v1, :cond_2c

    :try_start_29
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_2c
    nop

    const/high16 v1, 0x10000000

    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_63

    const/4 v2, 0x0

    :try_start_34
    invoke-static {v1, v2}, Landroid/content/res/loader/ResourcesProvider;->loadFromTable(Landroid/os/ParcelFileDescriptor;Landroid/content/res/loader/AssetsProvider;)Landroid/content/res/loader/ResourcesProvider;

    move-result-object v2
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_41

    if-eqz v1, :cond_3d

    :try_start_3a
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_63

    :cond_3d
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object v2

    :catchall_41
    move-exception v2

    if-eqz v1, :cond_4c

    :try_start_44
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception v1

    :try_start_49
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    throw v2
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_63

    :catchall_4d
    move-exception v3

    :try_start_4e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_56

    :catchall_52
    move-exception v2

    :try_start_53
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_56
    throw v3
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_57

    :catchall_57
    move-exception v2

    if-eqz v1, :cond_62

    :try_start_5a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5e

    goto :goto_62

    :catchall_5e
    move-exception v1

    :try_start_5f
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    throw v2
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_63

    :catchall_63
    move-exception v1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw v1
.end method

.method public static read(Landroid/content/res/Resources;I)I
    .registers 5

    sget-object v0, Ldev/fotok/bridge/FoTokPaletteStyles;->current:Ldev/fotok/bridge/FoTokPaletteStyles;

    const v1, 0x106001d

    sub-int v1, p1, v1

    if-eqz v0, :cond_19

    iget-object v2, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    if-eqz v2, :cond_19

    if-ltz v1, :cond_19

    iget-object v2, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    array-length v2, v2

    if-ge v1, v2, :cond_19

    iget-object p0, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    aget p0, p0, v1

    return p0

    :cond_19
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    return p0
.end method

.method private seed()I
    .registers 4

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->wallpaperSeed:Ljava/lang/Integer;

    if-eqz v0, :cond_b

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->wallpaperSeed:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_b
    :try_start_b
    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->application:Landroid/app/Application;

    const-class v1, Landroid/app/WallpaperManager;

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/WallpaperManager;

    if-nez v0, :cond_19

    const/4 v0, 0x0

    goto :goto_1e

    :cond_19
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/WallpaperManager;->getWallpaperColors(I)Landroid/app/WallpaperColors;

    move-result-object v0

    :goto_1e
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/app/WallpaperColors;->getPrimaryColor()Landroid/graphics/Color;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Color;->toArgb()I

    move-result v0
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_28} :catch_2a

    return v0

    :cond_29
    goto :goto_32

    :catch_2a
    move-exception v0

    const-string v1, "FoTokWallpaper"

    const-string v2, "Using the system accent as the palette source"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_32
    iget v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->systemAccent:I

    return v0
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->cancelled:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    :try_start_6
    const-string v1, "system"

    iget-object v2, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x41

    if-eqz v1, :cond_2d

    new-array v1, v2, [I

    iput-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->systemTones:[I

    move v1, v0

    :goto_17
    iget-object v2, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->systemTones:[I

    array-length v2, v2

    if-ge v1, v2, :cond_42

    iget-object v2, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->systemTones:[I

    iget-object v3, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->application:Landroid/app/Application;

    const v4, 0x106001d

    add-int/2addr v4, v1

    invoke-virtual {v3, v4}, Landroid/app/Application;->getColor(I)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_2d
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPaletteStyles;->seed()I

    move-result v1

    iget-object v3, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    invoke-static {v1, v3}, Ldev/fotok/bridge/FoTokPaletteStyles;->nativeColors(ILjava/lang/String;)[I

    move-result-object v1

    iput-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    if-eqz v1, :cond_4d

    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    array-length v1, v1

    if-ne v1, v2, :cond_4d

    :cond_42
    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->cancelled:Z

    if-nez v1, :cond_4c

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokPaletteStyles;->prepareProvider()Landroid/content/res/loader/ResourcesProvider;

    move-result-object v1

    iput-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->provider:Landroid/content/res/loader/ResourcesProvider;

    :cond_4c
    goto :goto_83

    :cond_4d
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Missing tonal palette for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_68} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_68} :catch_68
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_6 .. :try_end_68} :catch_68

    :catch_68
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot prepare "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "FoTokWallpaper"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_83
    iget-object v1, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method sameColors(Ldev/fotok/bridge/FoTokPaletteStyles;)Z
    .registers 4

    if-eqz p1, :cond_22

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    iget-object v1, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->style:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    iget-object v1, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->colors:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Ldev/fotok/bridge/FoTokPaletteStyles;->systemTones:[I

    iget-object p1, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->systemTones:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :goto_23
    return p1
.end method
