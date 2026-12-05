.class public final Ldev/fotok/bridge/FoTokWallpaperTheme;
.super Ljava/lang/Object;
.source "FoTokWallpaperTheme.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/app/WallpaperManager$OnColorsChangedListener;
.implements Landroid/os/Handler$Callback;
.implements Landroid/content/ComponentCallbacks;


# static fields
.field private static final ENABLED:Ljava/lang/String; = "fotok.enabled"

.field private static final WALLPAPER:Ljava/lang/String; = "fotok.appearance.wallpaper_colors"

.field private static instance:Ldev/fotok/bridge/FoTokWallpaperTheme;


# instance fields
.field private final activities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final application:Landroid/app/Application;

.field private enabled:Z

.field private final installed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/content/res/Resources;",
            ">;"
        }
    .end annotation
.end field

.field private final loader:Landroid/content/res/loader/ResourcesLoader;

.field private final main:Landroid/os/Handler;

.field private observingWallpaper:Z

.field private pending:Ldev/fotok/bridge/FoTokPaletteStyles;

.field private final preferences:Landroid/content/SharedPreferences;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>(Landroid/app/Application;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->activities:Ljava/util/Set;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->installed:Ljava/util/Set;

    new-instance v0, Landroid/content/res/loader/ResourcesLoader;

    invoke-direct {v0}, Landroid/content/res/loader/ResourcesLoader;-><init>()V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->loader:Landroid/content/res/loader/ResourcesLoader;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->main:Landroid/os/Handler;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    const-string v0, "fotok"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->preferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method private apply(Landroid/content/res/Resources;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->installed:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->loader:Landroid/content/res/loader/ResourcesLoader;

    filled-new-array {v0}, [Landroid/content/res/loader/ResourcesLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->addLoaders([Landroid/content/res/loader/ResourcesLoader;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->installed:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_16
    return-void
.end method

.method private observeWallpaper(Z)V
    .registers 4

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->observingWallpaper:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    const-class v1, Landroid/app/WallpaperManager;

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/WallpaperManager;

    if-nez v0, :cond_12

    return-void

    :cond_12
    if-eqz p1, :cond_1a

    :try_start_14
    iget-object v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1}, Landroid/app/WallpaperManager;->addOnColorsChangedListener(Landroid/app/WallpaperManager$OnColorsChangedListener;Landroid/os/Handler;)V

    goto :goto_1d

    :cond_1a
    invoke-virtual {v0, p0}, Landroid/app/WallpaperManager;->removeOnColorsChangedListener(Landroid/app/WallpaperManager$OnColorsChangedListener;)V

    :goto_1d
    iput-boolean p1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->observingWallpaper:Z
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_1f} :catch_20

    goto :goto_28

    :catch_20
    move-exception p1

    const-string v0, "FoTokWallpaper"

    const-string v1, "Wallpaper color events are unavailable"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_28
    return-void
.end method

.method private prepare(Ljava/lang/Integer;)V
    .registers 10

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->cancelled:Z

    :cond_9
    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    const v1, 0x106003e

    invoke-virtual {v0, v1}, Landroid/app/Application;->getColor(I)I

    move-result v6

    new-instance v2, Ldev/fotok/bridge/FoTokPaletteStyles;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->main:Landroid/os/Handler;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    invoke-static {v0}, Ldev/fotok/bridge/FoTokPaletteStyleClick;->selected(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Ldev/fotok/bridge/FoTokPaletteStyles;-><init>(Landroid/app/Application;Landroid/os/Handler;Ljava/lang/String;ILjava/lang/Integer;)V

    iput-object v2, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    iget-object p1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->worker:Ljava/util/concurrent/ExecutorService;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private publish(Ldev/fotok/bridge/FoTokPaletteStyles;)V
    .registers 4

    sget-object v0, Ldev/fotok/bridge/FoTokPaletteStyles;->current:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    iput-boolean v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    if-eqz v1, :cond_14

    iget-object v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    sput-object v1, Ldev/fotok/bridge/FoTokDynamicColors;->resources:Landroid/content/res/Resources;

    sput-object p1, Ldev/fotok/bridge/FoTokPaletteStyles;->current:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz v0, :cond_20

    iget-object p1, v0, Ldev/fotok/bridge/FoTokPaletteStyles;->provider:Landroid/content/res/loader/ResourcesProvider;

    invoke-virtual {p1}, Landroid/content/res/loader/ResourcesProvider;->close()V

    :cond_20
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->activities:Ljava/util/Set;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_46

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_46

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    :cond_46
    goto :goto_2b

    :cond_47
    return-void
.end method

.method public static register(Landroid/content/Context;)V
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    if-nez v0, :cond_33

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Application;

    if-nez v0, :cond_d

    goto :goto_33

    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    new-instance v0, Ldev/fotok/bridge/FoTokWallpaperTheme;

    invoke-direct {v0, p0}, Ldev/fotok/bridge/FoTokWallpaperTheme;-><init>(Landroid/app/Application;)V

    sput-object v0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    sget-object v0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    sget-object v0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    sget-object p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    iget-object p0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->preferences:Landroid/content/SharedPreferences;

    sget-object v0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    sget-object p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->instance:Ldev/fotok/bridge/FoTokWallpaperTheme;

    invoke-direct {p0}, Ldev/fotok/bridge/FoTokWallpaperTheme;->update()V

    return-void

    :cond_33
    :goto_33
    return-void
.end method

.method private update()V
    .registers 5

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "fotok.enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "fotok.appearance.wallpaper_colors"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_18

    move v1, v2

    goto :goto_19

    :cond_18
    nop

    :goto_19
    invoke-direct {p0, v1}, Ldev/fotok/bridge/FoTokWallpaperTheme;->observeWallpaper(Z)V

    const/4 v0, 0x0

    if-eqz v1, :cond_23

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokWallpaperTheme;->prepare(Ljava/lang/Integer;)V

    goto :goto_5f

    :cond_23
    iget-object v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz v1, :cond_2d

    iget-object v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    iput-boolean v2, v1, Ldev/fotok/bridge/FoTokPaletteStyles;->cancelled:Z

    iput-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    :cond_2d
    iget-boolean v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    if-eqz v1, :cond_5f

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->installed:Ljava/util/Set;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/res/Resources;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->loader:Landroid/content/res/loader/ResourcesLoader;

    filled-new-array {v3}, [Landroid/content/res/loader/ResourcesLoader;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->removeLoaders([Landroid/content/res/loader/ResourcesLoader;)V

    goto :goto_3c

    :cond_52
    iget-object v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->installed:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    iget-object v1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->loader:Landroid/content/res/loader/ResourcesLoader;

    invoke-virtual {v1}, Landroid/content/res/loader/ResourcesLoader;->clearProviders()V

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokWallpaperTheme;->publish(Ldev/fotok/bridge/FoTokPaletteStyles;)V

    :cond_5f
    :goto_5f
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 5

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ldev/fotok/bridge/FoTokPaletteStyles;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_b

    move v0, v1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-eqz v0, :cond_11

    const/4 v2, 0x0

    iput-object v2, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    :cond_11
    iget-object v2, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->provider:Landroid/content/res/loader/ResourcesProvider;

    if-nez v2, :cond_16

    return v1

    :cond_16
    if-eqz v0, :cond_62

    sget-object v0, Ldev/fotok/bridge/FoTokPaletteStyles;->current:Ldev/fotok/bridge/FoTokPaletteStyles;

    invoke-virtual {p1, v0}, Ldev/fotok/bridge/FoTokPaletteStyles;->sameColors(Ldev/fotok/bridge/FoTokPaletteStyles;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_62

    :cond_21
    :try_start_21
    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/fotok/bridge/FoTokWallpaperTheme;->apply(Landroid/content/res/Resources;)V

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->activities:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {p0, v2}, Ldev/fotok/bridge/FoTokWallpaperTheme;->apply(Landroid/content/res/Resources;)V

    goto :goto_30

    :cond_44
    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->loader:Landroid/content/res/loader/ResourcesLoader;

    iget-object v2, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->provider:Landroid/content/res/loader/ResourcesProvider;

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/loader/ResourcesLoader;->setProviders(Ljava/util/List;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_4f} :catch_54

    nop

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokWallpaperTheme;->publish(Ldev/fotok/bridge/FoTokPaletteStyles;)V

    return v1

    :catch_54
    move-exception v0

    iget-object p1, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->provider:Landroid/content/res/loader/ResourcesProvider;

    invoke-virtual {p1}, Landroid/content/res/loader/ResourcesProvider;->close()V

    const-string p1, "FoTokWallpaper"

    const-string v2, "Cannot install the requested palette"

    invoke-static {p1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    :cond_62
    :goto_62
    iget-object p1, p1, Ldev/fotok/bridge/FoTokPaletteStyles;->provider:Landroid/content/res/loader/ResourcesProvider;

    invoke-virtual {p1}, Landroid/content/res/loader/ResourcesProvider;->close()V

    return v1
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->activities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPostResumed(Landroid/app/Activity;)V
    .registers 9

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.ss.android.ugc.aweme.setting.ui.SettingContainerActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "com.ss.android.ugc.aweme.account.security.SecurityCheckUpActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    return-void

    :cond_1e
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v1

    invoke-static {p1}, Ldev/fotok/bridge/FoTokDynamicColors;->pageColor(Landroid/content/Context;)I

    move-result p1

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    const/16 v3, 0xff

    const/4 v4, 0x1

    const v5, 0x3e374bc7    # 0.179f

    const/4 v6, 0x0

    if-ne v2, v3, :cond_42

    invoke-static {p1}, Landroid/graphics/Color;->luminance(I)F

    move-result p1

    cmpl-float p1, p1, v5

    if-lez p1, :cond_40

    goto :goto_4e

    :cond_40
    move v4, v6

    goto :goto_4e

    :cond_42
    if-eqz v1, :cond_4d

    invoke-interface {v1}, Landroid/view/WindowInsetsController;->getSystemBarsAppearance()I

    move-result p1

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_4d

    goto :goto_4e

    :cond_4d
    move v4, v6

    :goto_4e
    invoke-static {v4}, Ldev/fotok/bridge/FoTokDynamicColors;->wallpaperPageColor(Z)I

    move-result p1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    if-ge v2, v3, :cond_66

    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v0, p1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_66
    if-eqz v1, :cond_77

    nop

    invoke-static {p1}, Landroid/graphics/Color;->luminance(I)F

    move-result p1

    cmpl-float p1, p1, v5

    const/16 v0, 0x18

    if-lez p1, :cond_74

    move v6, v0

    :cond_74
    invoke-interface {v1, v6, v0}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_77
    return-void
.end method

.method public onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    iget-object p2, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->activities:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-boolean p2, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    if-eqz p2, :cond_10

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokWallpaperTheme;->apply(Landroid/content/res/Resources;)V

    :cond_10
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onColorsChanged(Landroid/app/WallpaperColors;I)V
    .registers 4

    iget-boolean v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz v0, :cond_1f

    :cond_8
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_1f

    if-nez p1, :cond_10

    const/4 p1, 0x0

    goto :goto_1c

    :cond_10
    invoke-virtual {p1}, Landroid/app/WallpaperColors;->getPrimaryColor()Landroid/graphics/Color;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Color;->toArgb()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_1c
    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokWallpaperTheme;->prepare(Ljava/lang/Integer;)V

    :cond_1f
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    iget-boolean p1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->enabled:Z

    if-nez p1, :cond_8

    iget-object p1, p0, Ldev/fotok/bridge/FoTokWallpaperTheme;->pending:Ldev/fotok/bridge/FoTokPaletteStyles;

    if-eqz p1, :cond_c

    :cond_8
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ldev/fotok/bridge/FoTokWallpaperTheme;->prepare(Ljava/lang/Integer;)V

    :cond_c
    return-void
.end method

.method public onLowMemory()V
    .registers 1

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    if-eqz p2, :cond_1a

    const-string p1, "fotok.appearance.wallpaper_colors"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    const-string p1, "fotok.enabled"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    const-string p1, "fotok.appearance.wallpaper_style"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    :cond_1a
    invoke-direct {p0}, Ldev/fotok/bridge/FoTokWallpaperTheme;->update()V

    :cond_1d
    return-void
.end method
