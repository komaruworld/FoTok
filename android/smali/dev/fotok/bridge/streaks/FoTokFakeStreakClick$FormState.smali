.class final Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;
.super Ljava/lang/Object;
.source "FoTokFakeStreakClick.java"

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/fotok/bridge/FoTokFakeStreakClick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FormState"
.end annotation

.field final days:I

.field final delayMs:I

.field final directOpen:Z

.field final fakeLevel:Z

.field final level:I

.field final numUseEffectFont:Z

.field final openPreview:Z

.field final preload:Z

.field final uid:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;IIIZZZZZ)V
    .registers 10

    .line 531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 532
    iput-object p1, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->uid:Ljava/lang/String;

    .line 533
    iput p2, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->level:I

    .line 534
    iput p3, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->days:I

    .line 535
    iput p4, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->delayMs:I

    .line 536
    iput-boolean p5, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->directOpen:Z

    .line 537
    iput-boolean p6, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->preload:Z

    .line 538
    iput-boolean p7, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->openPreview:Z

    .line 539
    iput-boolean p8, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->fakeLevel:Z

    .line 540
    iput-boolean p9, p0, Ldev/fotok/bridge/FoTokFakeStreakClick$FormState;->numUseEffectFont:Z

    .line 541
    return-void
.end method
