.class public final Ldev/fotok/bridge/FoTokCommentTimeLayout;
.super Ljava/lang/Object;
.source "FoTokCommentTimeLayout.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# static fields
.field private static final ACTION_ROW:I = 0x7f0a19b9

.field private static final AUTHOR_REACTION:I = 0x7f0a4736

.field private static final AUTHOR_REACTION_STUB:I = 0x7f0a4652

.field private static final COMMENT_REACTION_ROW:I = 0x7f0a3329

.field private static final CONTENT_END:I = 0x7f0a3587

.field private static final INLINE_PIN:I = 0x7f0a3b67

.field private static final INLINE_TRANSLATE:I = 0x7f0a961f

.field private static final INSTALLED:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/widget/TextView;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final LEGACY_ACTION_DATE:I = 0x7f0a1990

.field private static final LEGACY_INLINE_DATE:I = 0x7f0a885f

.field private static final REACTIONS:I = 0x7f0a21f3


# instance fields
.field private final date:Landroid/widget/TextView;

.field private observer:Landroid/view/ViewTreeObserver;

.field private final originalEllipsize:Landroid/text/TextUtils$TruncateAt;

.field private final originalMaxEms:I

.field private final originalMaxLines:I

.field private final originalMaxWidth:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->INSTALLED:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>(Landroid/widget/TextView;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    .line 35
    invoke-virtual {p1}, Landroid/widget/TextView;->getMaxWidth()I

    move-result v0

    iput v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxWidth:I

    .line 36
    invoke-virtual {p1}, Landroid/widget/TextView;->getMaxEms()I

    move-result v0

    iput v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxEms:I

    .line 37
    invoke-virtual {p1}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    iput v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxLines:I

    .line 38
    invoke-virtual {p1}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalEllipsize:Landroid/text/TextUtils$TruncateAt;

    .line 39
    return-void
.end method

.method private static margins(Landroid/view/View;)I
    .registers 2

    .line 155
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_18

    .line 156
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 157
    invoke-virtual {p0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result p0

    add-int/2addr v0, p0

    return v0

    .line 159
    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private static occupiedStart(Landroid/view/ViewGroup;ILandroid/view/View;ZI)I
    .registers 7

    .line 139
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 140
    if-eqz p1, :cond_40

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_40

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_40

    .line 141
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v0, :cond_40

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v1

    if-ge v0, v1, :cond_40

    .line 142
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    if-gt v0, p2, :cond_2f

    goto :goto_40

    .line 145
    :cond_2f
    if-eqz p3, :cond_3b

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result p1

    sub-int/2addr p0, p1

    goto :goto_3f

    :cond_3b
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p0

    :goto_3f
    return p0

    .line 143
    :cond_40
    :goto_40
    return p4
.end method

.method private static occupiedWidth(Landroid/view/View;)I
    .registers 3

    .line 149
    if-eqz p0, :cond_15

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_b

    goto :goto_15

    .line 151
    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->margins(Landroid/view/View;)I

    move-result p0

    add-int/2addr v0, p0

    goto :goto_16

    .line 150
    :cond_15
    :goto_15
    const/4 v0, 0x0

    .line 149
    :goto_16
    return v0
.end method

.method private setLimits(IILandroid/text/TextUtils$TruncateAt;)V
    .registers 5

    .line 126
    if-ltz p1, :cond_f

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMaxWidth()I

    move-result v0

    if-eq v0, p1, :cond_f

    .line 127
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 129
    :cond_f
    if-ltz p2, :cond_1e

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getMaxLines()I

    move-result p1

    if-eq p1, p2, :cond_1e

    .line 130
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 132
    :cond_1e
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    if-eq p1, p3, :cond_2b

    .line 133
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 135
    :cond_2b
    return-void
.end method

.method public static setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 4

    .line 42
    invoke-static {p0, p1}, Ldev/fotok/bridge/FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 43
    sget-object p1, Ldev/fotok/bridge/FoTokCommentTimeLayout;->INSTALLED:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 44
    new-instance p1, Ldev/fotok/bridge/FoTokCommentTimeLayout;

    invoke-direct {p1, p0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;-><init>(Landroid/widget/TextView;)V

    .line 45
    sget-object v0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->INSTALLED:Ljava/util/WeakHashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 47
    invoke-virtual {p0}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 48
    invoke-virtual {p1, p0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->onViewAttachedToWindow(Landroid/view/View;)V

    .line 51
    :cond_26
    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 12

    .line 69
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_19a

    iget v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxLines:I

    if-ltz v0, :cond_19a

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    .line 70
    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_18

    goto/16 :goto_19a

    .line 73
    :cond_18
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "fotok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 74
    const-string v1, "fotok.enabled"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_17b

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    .line 75
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTime;->selected(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_3c

    goto/16 :goto_17b

    .line 82
    :cond_3c
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 83
    iget-object v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v1

    const v4, 0x7f0a1990

    if-eq v1, v4, :cond_5d

    iget-object v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getId()I

    move-result v1

    const v4, 0x7f0a885f

    if-ne v1, v4, :cond_5b

    goto :goto_5d

    :cond_5b
    move v1, v2

    goto :goto_5e

    :cond_5d
    :goto_5d
    move v1, v3

    .line 84
    :goto_5e
    nop

    .line 85
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    if-eqz v1, :cond_69

    const v5, 0x7f0a1993

    goto :goto_6c

    :cond_69
    const v5, 0x7f0a19b9

    :goto_6c
    if-ne v4, v5, :cond_74

    instance-of v4, v0, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_74

    move v4, v3

    goto :goto_75

    :cond_74
    move v4, v2

    .line 86
    :goto_75
    if-eqz v4, :cond_79

    move-object v5, v0

    goto :goto_7b

    :cond_79
    iget-object v5, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    .line 87
    :goto_7b
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/ViewGroup;

    if-nez v6, :cond_84

    .line 88
    return-void

    .line 90
    :cond_84
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    .line 91
    if-eqz v1, :cond_90

    const v7, 0x7f0a35c7

    goto :goto_93

    :cond_90
    const v7, 0x7f0a3587

    :goto_93
    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 92
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getWidth()I

    move-result v8

    if-eqz v8, :cond_17a

    if-nez v7, :cond_a1

    goto/16 :goto_17a

    .line 96
    :cond_a1
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getLayoutDirection()I

    move-result v8

    if-ne v8, v3, :cond_a9

    move v8, v3

    goto :goto_aa

    :cond_a9
    move v8, v2

    .line 97
    :goto_aa
    if-eqz v8, :cond_b6

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getWidth()I

    move-result v9

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v10

    sub-int/2addr v9, v10

    goto :goto_ba

    :cond_b6
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v9

    .line 98
    :goto_ba
    if-eqz v8, :cond_c6

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getWidth()I

    move-result v10

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v7

    sub-int/2addr v10, v7

    goto :goto_ca

    :cond_c6
    invoke-virtual {v7}, Landroid/view/View;->getLeft()I

    move-result v10

    .line 99
    :goto_ca
    if-eqz v1, :cond_d0

    const v7, 0x7f0a219f

    goto :goto_d3

    :cond_d0
    const v7, 0x7f0a21f3

    :goto_d3
    invoke-static {v6, v7, v5, v8, v10}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedStart(Landroid/view/ViewGroup;ILandroid/view/View;ZI)I

    move-result v7

    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 100
    nop

    .line 101
    if-eqz v1, :cond_e2

    const v10, 0x7f0a335f

    goto :goto_e5

    :cond_e2
    const v10, 0x7f0a3329

    :goto_e5
    invoke-static {v6, v10, v5, v8, v7}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedStart(Landroid/view/ViewGroup;ILandroid/view/View;ZI)I

    move-result v5

    .line 100
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 102
    iget-object v7, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-static {v7}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->margins(Landroid/view/View;)I

    move-result v7

    .line 103
    if-eqz v4, :cond_140

    .line 104
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingStart()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getPaddingEnd()I

    move-result v8

    add-int/2addr v4, v8

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->margins(Landroid/view/View;)I

    move-result v8

    add-int/2addr v4, v8

    add-int/2addr v7, v4

    .line 105
    move v4, v2

    :goto_105
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-ge v4, v8, :cond_11b

    .line 106
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 107
    iget-object v10, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    if-eq v8, v10, :cond_118

    .line 108
    invoke-static {v8}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedWidth(Landroid/view/View;)I

    move-result v8

    add-int/2addr v7, v8

    .line 105
    :cond_118
    add-int/lit8 v4, v4, 0x1

    goto :goto_105

    .line 111
    :cond_11b
    if-eqz v1, :cond_121

    const v0, 0x7f0a4828

    goto :goto_124

    :cond_121
    const v0, 0x7f0a4736

    :goto_124
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedWidth(Landroid/view/View;)I

    move-result v0

    add-int/2addr v7, v0

    .line 112
    if-eqz v1, :cond_133

    const v0, 0x7f0a4751

    goto :goto_136

    :cond_133
    const v0, 0x7f0a4652

    :goto_136
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedWidth(Landroid/view/View;)I

    move-result v0

    add-int/2addr v7, v0

    goto :goto_164

    .line 114
    :cond_140
    if-eqz v1, :cond_146

    const v0, 0x7f0a3c3e

    goto :goto_149

    :cond_146
    const v0, 0x7f0a3b67

    :goto_149
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedWidth(Landroid/view/View;)I

    move-result v0

    add-int/2addr v7, v0

    .line 115
    if-eqz v1, :cond_158

    const v0, 0x7f0a94e6

    goto :goto_15b

    :cond_158
    const v0, 0x7f0a961f

    :goto_15b
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->occupiedWidth(Landroid/view/View;)I

    move-result v0

    add-int/2addr v7, v0

    .line 117
    :goto_164
    sub-int/2addr v5, v9

    sub-int/2addr v5, v7

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 118
    iget v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxWidth:I

    if-ltz v1, :cond_174

    .line 119
    iget v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 121
    :cond_174
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-direct {p0, v0, v3, v1}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->setLimits(IILandroid/text/TextUtils$TruncateAt;)V

    .line 122
    return-void

    .line 93
    :cond_17a
    :goto_17a
    return-void

    .line 76
    :cond_17b
    :goto_17b
    iget v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxWidth:I

    iget v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxLines:I

    iget-object v2, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalEllipsize:Landroid/text/TextUtils$TruncateAt;

    invoke-direct {p0, v0, v1, v2}, Ldev/fotok/bridge/FoTokCommentTimeLayout;->setLimits(IILandroid/text/TextUtils$TruncateAt;)V

    .line 77
    iget v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxEms:I

    if-ltz v0, :cond_199

    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMaxEms()I

    move-result v0

    iget v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxEms:I

    if-eq v0, v1, :cond_199

    .line 78
    iget-object v0, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->date:Landroid/widget/TextView;

    iget v1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->originalMaxEms:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxEms(I)V

    .line 80
    :cond_199
    return-void

    .line 71
    :cond_19a
    :goto_19a
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 55
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->observer:Landroid/view/ViewTreeObserver;

    .line 56
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->observer:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 57
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 61
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->observer:Landroid/view/ViewTreeObserver;

    if-eqz p1, :cond_11

    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->observer:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_11

    .line 62
    iget-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->observer:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 64
    :cond_11
    const/4 p1, 0x0

    iput-object p1, p0, Ldev/fotok/bridge/FoTokCommentTimeLayout;->observer:Landroid/view/ViewTreeObserver;

    .line 65
    return-void
.end method
