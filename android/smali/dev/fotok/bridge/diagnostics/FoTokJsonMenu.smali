.class public final Ldev/fotok/bridge/FoTokJsonMenu;
.super Ljava/lang/Object;
.source "FoTokJsonMenu.java"

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachToActionText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 2

    return-void
.end method

.method public static collectText(Landroid/view/View;)Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, p0}, Ldev/fotok/bridge/FoTokJsonMenu;->collectTextInto(Ljava/lang/StringBuilder;Landroid/view/View;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static collectTextInto(Ljava/lang/StringBuilder;Landroid/view/View;)V
    .registers 6

    if-eqz p1, :done

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :children

    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :children

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :children

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :append

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :append
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :children
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :done

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :loop
    if-ge v1, v0, :done

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokJsonMenu;->collectTextInto(Ljava/lang/StringBuilder;Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :loop

    :done
    return-void
.end method

.method public static inject(Landroid/app/Activity;)V
    .registers 1

    return-void
.end method

.method public static schedule(Landroid/app/Activity;)V
    .registers 1

    return-void
.end method
