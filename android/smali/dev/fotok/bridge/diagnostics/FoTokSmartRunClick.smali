.class public final Ldev/fotok/bridge/FoTokSmartRunClick;
.super Ljava/lang/Object;
.source "FoTokSmartRunClick.java"

.implements Landroid/content/DialogInterface$OnClickListener;

.field private final context:Landroid/content/Context;

.field private final payloadInput:Landroid/widget/EditText;

.method public constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/fotok/bridge/FoTokSmartRunClick;->context:Landroid/content/Context;

    iput-object p2, p0, Ldev/fotok/bridge/FoTokSmartRunClick;->payloadInput:Landroid/widget/EditText;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object p1, p0, Ldev/fotok/bridge/FoTokSmartRunClick;->context:Landroid/content/Context;

    if-eqz p1, :done

    iget-object v0, p0, Ldev/fotok/bridge/FoTokSmartRunClick;->payloadInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fotok.smart.payload"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p2, "reflect.invoke"

    invoke-static {p1, p2, v0}, Ldev/fotok/bridge/FoTokSmartDispatcher;->invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :done
    return-void
.end method
