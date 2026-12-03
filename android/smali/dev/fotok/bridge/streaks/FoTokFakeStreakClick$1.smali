.class Ldev/fotok/bridge/FoTokFakeStreakClick$1;
.super Ljava/lang/Object;
.source "FoTokFakeStreakClick.java"

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/fotok/bridge/FoTokFakeStreakClick;->showForm(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic this$0:Ldev/fotok/bridge/FoTokFakeStreakClick;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$daysInput:Landroid/widget/EditText;

.field final synthetic val$delayInput:Landroid/widget/EditText;

.field final synthetic val$directBox:Landroid/widget/CheckBox;

.field final synthetic val$effectFontBox:Landroid/widget/CheckBox;

.field final synthetic val$fakeLevelBox:Landroid/widget/CheckBox;

.field final synthetic val$levelInput:Landroid/widget/EditText;

.field final synthetic val$openBox:Landroid/widget/CheckBox;

.field final synthetic val$preloadBox:Landroid/widget/CheckBox;

.field final synthetic val$uidInput:Landroid/widget/EditText;

.method constructor <init>(Ldev/fotok/bridge/FoTokFakeStreakClick;Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p2, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$uidInput:Landroid/widget/EditText;

    iput-object p4, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$levelInput:Landroid/widget/EditText;

    iput-object p5, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$daysInput:Landroid/widget/EditText;

    iput-object p6, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$delayInput:Landroid/widget/EditText;

    iput-object p7, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$directBox:Landroid/widget/CheckBox;

    iput-object p8, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$preloadBox:Landroid/widget/CheckBox;

    iput-object p9, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$openBox:Landroid/widget/CheckBox;

    iput-object p10, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$fakeLevelBox:Landroid/widget/CheckBox;

    iput-object p11, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$effectFontBox:Landroid/widget/CheckBox;

    iput-object p1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->this$0:Ldev/fotok/bridge/FoTokFakeStreakClick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 14

    .line 113
    iget-object v0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->this$0:Ldev/fotok/bridge/FoTokFakeStreakClick;

    iget-object v1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$uidInput:Landroid/widget/EditText;

    iget-object v3, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$levelInput:Landroid/widget/EditText;

    iget-object v4, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$daysInput:Landroid/widget/EditText;

    iget-object v5, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$delayInput:Landroid/widget/EditText;

    iget-object v6, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$directBox:Landroid/widget/CheckBox;

    iget-object v7, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$preloadBox:Landroid/widget/CheckBox;

    iget-object v8, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$openBox:Landroid/widget/CheckBox;

    iget-object v9, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$fakeLevelBox:Landroid/widget/CheckBox;

    iget-object v10, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$effectFontBox:Landroid/widget/CheckBox;

    # invokes: Ldev/fotok/bridge/FoTokFakeStreakClick;->readState(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;
    invoke-static/range {v0 .. v10}, Ldev/fotok/bridge/FoTokFakeStreakClick;->access$000(Ldev/fotok/bridge/FoTokFakeStreakClick;Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;

    move-result-object p1

    .line 124
    if-eqz p1, :cond_23

    .line 125
    iget-object p2, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->this$0:Ldev/fotok/bridge/FoTokFakeStreakClick;

    iget-object v0, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$1;->val$ctx:Landroid/content/Context;

    # invokes: Ldev/fotok/bridge/FoTokFakeStreakClick;->runFakeStreak(Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V
    invoke-static {p2, v0, p1}, Ldev/fotok/bridge/FoTokFakeStreakClick;->access$100(Ldev/fotok/bridge/FoTokFakeStreakClick;Landroid/content/Context;Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;)V

    .line 127
    :cond_23
    return-void
.end method
