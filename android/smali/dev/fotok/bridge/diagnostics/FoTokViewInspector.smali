.class public final Ldev/fotok/bridge/FoTokViewInspector;
.super Ljava/lang/Object;
.source "FoTokViewInspector.java"


.field private static volatile installed:Z
.field private static volatile lastTouched:Ljava/lang/ref/WeakReference;

.field private static final wrappedWindows:Ljava/util/WeakHashMap;

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokViewInspector;->wrappedWindows:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lastTouchedOr(Landroid/view/View;)Landroid/view/View;
    .registers 2

    sget-object v0, Ldev/fotok/bridge/FoTokViewInspector;->lastTouched:Ljava/lang/ref/WeakReference;

    if-eqz v0, :fallback

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :fallback

    return-object v0

    :fallback
    return-object p0
.end method

.method public static register(Landroid/content/Context;)V
    .registers 3

    const-string v0, "FoTokInspector"

    const-string v1, "register called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :skip

    instance-of v0, p0, Landroid/app/Application;
    if-eqz v0, :use_application

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0

    if-eqz p0, :skip

    instance-of v0, p0, Landroid/app/Application;
    if-nez v0, :use_application

    goto :skip

    :use_application
    check-cast p0, Landroid/app/Application;
    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->registerApplication(Landroid/app/Application;)V
    goto :done

    :skip
    const-string v0, "FoTokInspector"

    const-string v1, "register skipped: no application"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method

.method public static registerApplication(Landroid/app/Application;)V
    .registers 3

    const-string v0, "FoTokInspector"

    const-string v1, "registerApplication called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Ldev/fotok/bridge/FoTokViewInspector;->installed:Z

    if-nez v0, :done
    if-eqz p0, :skip

    new-instance v0, Ldev/fotok/bridge/FoTokViewInspectorCallbacks;
    invoke-direct {v0}, Ldev/fotok/bridge/FoTokViewInspectorCallbacks;-><init>()V
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 v0, 0x1
    sput-boolean v0, Ldev/fotok/bridge/FoTokViewInspector;->installed:Z

    const-string v0, "FoTokInspector"

    const-string v1, "lifecycle callbacks registered"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :done

    :skip
    const-string v0, "FoTokInspector"

    const-string v1, "registerApplication skipped: null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method

.method public static install(Landroid/app/Activity;)V
    .registers 6

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :done

    const-string v3, "FoTokInspector"

    const-string v4, "install called"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :done

    sget-object v1, Ldev/fotok/bridge/FoTokViewInspector;->wrappedWindows:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :done

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    instance-of v2, v1, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;

    if-nez v2, :remember_window

    const-string v3, "FoTokInspector"

    const-string v4, "installing window callback"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;

    invoke-direct {v2, p0, v1}, Ldev/fotok/bridge/FoTokViewInspectorWindowCallback;-><init>(Landroid/app/Activity;Landroid/view/Window$Callback;)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    :remember_window
    sget-object v1, Ldev/fotok/bridge/FoTokViewInspector;->wrappedWindows:Ljava/util/WeakHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :done
    return-void
.end method

.method public static scheduleInstall(Landroid/app/Activity;)V
    .registers 1

    if-eqz p0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->install(Landroid/app/Activity;)V

    :done
    return-void
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .registers 3

    if-eqz p0, :disabled
    const-string v0, "fotok"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    const-string v0, "fotok.view_inspector"
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p0
    return p0

    :disabled
    const/4 p0, 0x0
    return p0
.end method

.method public static copyFromTouch(Landroid/app/Activity;Landroid/view/View;FF)V
    .registers 10

    if-eqz p0, :done
    if-eqz p1, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokViewInspector;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :inspect

    const/4 v0, 0x0

    sput-object v0, Ldev/fotok/bridge/FoTokViewInspector;->lastTouched:Ljava/lang/ref/WeakReference;

    return-void

    :inspect

    move-object v1, p1

    invoke-static {p1, p2, p3}, Ldev/fotok/bridge/FoTokViewInspector;->findTouchedView(Landroid/view/View;FF)Landroid/view/View;

    move-result-object p1

    if-nez p1, :store_target

    move-object p1, v1

    :store_target
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/fotok/bridge/FoTokViewInspector;->lastTouched:Ljava/lang/ref/WeakReference;

    const-string v0, "FoTokInspector"

    const-string v2, "copy enabled"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Activity: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p0}, Landroid/app/Activity;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "\nView class: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "\nView smali: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "L"
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "."
    const-string v5, "/"
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, ";"
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "\nResource id: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v4
    const/4 v5, -0x1
    if-ne v4, v5, :has_id

    const-string v4, "(no id)"
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :after_id

    :has_id
    :try_start
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch_resource
    goto :after_id

    :catch_resource
    move-exception v5
    const-string v5, "(unknown resource)"
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :after_id
    const-string v2, "\nBounds: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I
    move-result v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ","
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p1}, Landroid/view/View;->getTop()I
    move-result v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " - "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p1}, Landroid/view/View;->getRight()I
    move-result v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ","
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I
    move-result v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\nTouch: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, ", "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1

    const-string v2, "clipboard"
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    instance-of v3, v2, Landroid/content/ClipboardManager;
    if-nez v3, :copy_ok
    const-string v1, "В инспекторе вьюшек нет доступа к буферу"
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void

    :copy_ok
    check-cast v2, Landroid/content/ClipboardManager;
    const-string v3, "FoTok view inspector"
    invoke-static {v3, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string v1, "Информация скопирована в буфер"
    const/4 v2, 0x0
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method

.method private static findTouchedView(Landroid/view/View;FF)Landroid/view/View;
    .registers 12

    if-eqz p0, :return_null
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I
    move-result v0
    if-eqz v0, :check_bounds
    goto :return_null

    :check_bounds
    float-to-int v0, p1
    float-to-int v1, p2
    const/4 v2, 0x2
    new-array v2, v2, [I
    invoke-virtual {p0, v2}, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 v3, 0x0
    aget v3, v2, v3
    const/4 v4, 0x1
    aget v4, v2, v4
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I
    move-result v5
    add-int/2addr v5, v3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v6
    add-int/2addr v6, v4
    if-lt v0, v3, :return_null
    if-gt v0, v5, :return_null
    if-lt v1, v4, :return_null
    if-gt v1, v6, :return_null

    instance-of v7, p0, Landroid/view/ViewGroup;
    if-nez v7, :iterate
    return-object p0

    :iterate
    check-cast p0, Landroid/view/ViewGroup;
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v7
    add-int/lit8 v7, v7, -0x1

    :child_loop
    if-gez v7, :loop_body
    return-object p0

    :loop_body
    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v8
    if-eqz v8, :next_child
    invoke-static {v8, p1, p2}, Ldev/fotok/bridge/FoTokViewInspector;->findTouchedView(Landroid/view/View;FF)Landroid/view/View;
    move-result-object v8
    if-eqz v8, :next_child
    return-object v8

    :next_child
    add-int/lit8 v7, v7, -0x1
    goto :child_loop

    :return_null
    const/4 p0, 0x0
    return-object p0
.end method
