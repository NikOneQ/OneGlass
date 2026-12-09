.class final Ldev/flexy/controlcenter/FixedBackdrop;
.super Landroid/view/View;
.source "FixedBackdrop.java"


# static fields
.field private static failed:Z

.field private static fbAlpha:I

.field private static lastState:I

.field private static ncZ:F

.field private static noGroupLogged:Z

.field private static raisedNc:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static self:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldev/flexy/controlcenter/FixedBackdrop;",
            ">;"
        }
    .end annotation
.end field

.field private static sizeLogged:Z

.field private static zLogged:Z


# instance fields
.field private final matrix:Landroid/graphics/Matrix;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/FixedBackdrop;->self:Ljava/lang/ref/WeakReference;

    .line 25
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/FixedBackdrop;->raisedNc:Ljava/lang/ref/WeakReference;

    .line 27
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/FixedBackdrop;->lastState:I

    .line 166
    sput v0, Ldev/flexy/controlcenter/FixedBackdrop;->fbAlpha:I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/flexy/controlcenter/FixedBackdrop;->paint:Landroid/graphics/Paint;

    .line 29
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/FixedBackdrop;->matrix:Landroid/graphics/Matrix;

    .line 33
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FixedBackdrop;->setWillNotDraw(Z)V

    .line 34
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/FixedBackdrop;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 35
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/FixedBackdrop;->setImportantForAccessibility(I)V

    .line 36
    return-void
.end method

.method private static constrainToParent(Landroid/view/View;)V
    .registers 9

    .line 140
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 141
    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ConstraintLayout$LayoutParams"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_48

    .line 144
    :cond_17
    nop

    .line 145
    const-string v6, "startToStart"

    const-string v7, "endToEnd"

    const-string v2, "leftToLeft"

    const-string v3, "topToTop"

    const-string v4, "rightToRight"

    const-string v5, "bottomToBottom"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_2b
    const/4 v5, 0x6

    if-ge v3, v5, :cond_42

    aget-object v5, v1, v3

    .line 147
    :try_start_30
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_3e

    .line 148
    add-int/lit8 v4, v4, 0x1

    .line 150
    goto :goto_3f

    .line 149
    :catchall_3e
    move-exception v5

    .line 145
    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 152
    :cond_42
    if-lez v4, :cond_47

    .line 153
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    :cond_47
    return-void

    .line 142
    :cond_48
    :goto_48
    return-void
.end method

.method static update(Landroid/view/View;I)V
    .registers 13

    .line 40
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Ldev/flexy/controlcenter/NcLayout;->onSplit(I)V

    .line 41
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne p1, v1, :cond_16

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->columnHere(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_16

    :cond_14
    move v1, v0

    goto :goto_17

    :cond_16
    move v1, v2

    .line 42
    :goto_17
    sget v3, Ldev/flexy/controlcenter/FixedBackdrop;->lastState:I
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_226

    const-string v4, ""

    if-eq p1, v3, :cond_4e

    .line 43
    :try_start_1d
    sput p1, Ldev/flexy/controlcenter/FixedBackdrop;->lastState:I

    .line 44
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fixed backdrop: split state "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz v1, :cond_33

    const-string v3, ", shown"

    goto :goto_35

    :cond_33
    const-string v3, ", hidden"

    :goto_35
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v3

    if-eqz v3, :cond_42

    const-string v3, " (system blur is live)"

    goto :goto_43

    :cond_42
    move-object v3, v4

    :goto_43
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 46
    :cond_4e
    sget-object p1, Ldev/flexy/controlcenter/FixedBackdrop;->self:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flexy/controlcenter/FixedBackdrop;

    .line 47
    const/4 v3, 0x0

    if-nez v1, :cond_7d

    .line 48
    if-eqz p1, :cond_66

    invoke-virtual {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->getVisibility()I

    move-result p0

    const/16 v1, 0x8

    if-eq p0, v1, :cond_66

    .line 49
    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/FixedBackdrop;->setVisibility(I)V

    .line 51
    :cond_66
    sget-object p0, Ldev/flexy/controlcenter/FixedBackdrop;->raisedNc:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 52
    if-eqz p0, :cond_7c

    .line 53
    sget p1, Ldev/flexy/controlcenter/FixedBackdrop;->ncZ:F

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationZ(F)V

    .line 54
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Ldev/flexy/controlcenter/FixedBackdrop;->raisedNc:Ljava/lang/ref/WeakReference;

    .line 56
    :cond_7c
    return-void

    .line 58
    :cond_7d
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->container()Landroid/view/ViewGroup;

    move-result-object v1

    .line 59
    if-nez v1, :cond_aa

    .line 60
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v5

    .line 61
    if-eqz v5, :cond_99

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/ViewGroup;

    if-eqz v6, :cond_99

    .line 62
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_aa

    .line 63
    :cond_99
    if-eqz p0, :cond_aa

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup;

    if-eqz v5, :cond_aa

    .line 64
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    .line 67
    :cond_aa
    :goto_aa
    if-nez v1, :cond_b8

    .line 68
    sget-boolean p0, Ldev/flexy/controlcenter/FixedBackdrop;->noGroupLogged:Z

    if-nez p0, :cond_b7

    .line 69
    sput-boolean v0, Ldev/flexy/controlcenter/FixedBackdrop;->noGroupLogged:Z

    .line 70
    const-string p0, "fixed backdrop: no container for the panels"

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 72
    :cond_b7
    return-void

    .line 74
    :cond_b8
    if-eqz p1, :cond_c0

    invoke-virtual {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eq p0, v1, :cond_10d

    .line 75
    :cond_c0
    if-eqz p1, :cond_d3

    invoke-virtual {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_d3

    .line 76
    invoke-virtual {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 78
    :cond_d3
    new-instance p1, Ldev/flexy/controlcenter/FixedBackdrop;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {p1, p0}, Ldev/flexy/controlcenter/FixedBackdrop;-><init>(Landroid/content/Context;)V

    .line 79
    new-instance p0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v5, -0x1

    invoke-direct {p0, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    invoke-static {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->constrainToParent(Landroid/view/View;)V

    .line 81
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Ldev/flexy/controlcenter/FixedBackdrop;->self:Ljava/lang/ref/WeakReference;

    .line 82
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fixed backdrop: under the panels in "

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 86
    :cond_10d
    nop

    .line 87
    nop

    .line 88
    nop

    .line 89
    const p0, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v5, 0x0

    move v7, p0

    move v6, v2

    :goto_116
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-ge v6, v8, :cond_141

    .line 90
    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 91
    if-ne v8, p1, :cond_123

    .line 92
    goto :goto_13e

    .line 94
    :cond_123
    instance-of v9, v8, Ldev/flexy/controlcenter/CCView;

    if-eqz v9, :cond_130

    .line 95
    invoke-virtual {v8}, Landroid/view/View;->getZ()F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    goto :goto_13e

    .line 96
    :cond_130
    instance-of v9, v8, Ldev/flexy/controlcenter/NotifCenter;

    if-eqz v9, :cond_136

    .line 97
    move-object v3, v8

    goto :goto_13e

    .line 99
    :cond_136
    invoke-virtual {v8}, Landroid/view/View;->getZ()F

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 89
    :goto_13e
    add-int/lit8 v6, v6, 0x1

    goto :goto_116

    .line 102
    :cond_141
    cmpl-float p0, v7, p0

    const/high16 v6, 0x40000000    # 2.0f

    if-nez p0, :cond_149

    add-float v7, v5, v6

    .line 103
    :cond_149
    sub-float/2addr v7, v5

    const/high16 p0, 0x40400000    # 3.0f

    div-float v8, v7, p0

    add-float/2addr v8, v5

    .line 104
    if-eqz v3, :cond_176

    sget-object v9, Ldev/flexy/controlcenter/FixedBackdrop;->raisedNc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v9}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v9

    if-eq v9, v3, :cond_176

    .line 105
    invoke-virtual {v3}, Landroid/view/View;->getTranslationZ()F

    move-result v9

    sput v9, Ldev/flexy/controlcenter/FixedBackdrop;->ncZ:F

    .line 106
    mul-float/2addr v7, v6

    div-float/2addr v7, p0

    add-float/2addr v5, v7

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result p0

    invoke-virtual {v3}, Landroid/view/View;->getTranslationZ()F

    move-result v6

    sub-float/2addr p0, v6

    sub-float/2addr v5, p0

    invoke-virtual {v3, v5}, Landroid/view/View;->setTranslationZ(F)V

    .line 107
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Ldev/flexy/controlcenter/FixedBackdrop;->raisedNc:Ljava/lang/ref/WeakReference;

    .line 109
    :cond_176
    sget-boolean p0, Ldev/flexy/controlcenter/FixedBackdrop;->zLogged:Z

    if-nez p0, :cond_214

    .line 110
    sput-boolean v0, Ldev/flexy/controlcenter/FixedBackdrop;->zLogged:Z

    .line 111
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "fixed backdrop: z "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " among"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 112
    move v3, v2

    :goto_18e
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_20d

    .line 113
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5
    :try_end_198
    .catchall {:try_start_1d .. :try_end_198} :catchall_226

    .line 114
    nop

    .line 116
    :try_start_199
    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v6

    if-lez v6, :cond_1ac

    invoke-virtual {v5}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v6
    :try_end_1ab
    .catchall {:try_start_199 .. :try_end_1ab} :catchall_1ae

    goto :goto_1ad

    :cond_1ac
    move-object v6, v4

    .line 118
    :goto_1ad
    goto :goto_1b0

    .line 117
    :catchall_1ae
    move-exception v6

    move-object v6, v4

    .line 119
    :goto_1b0
    const/16 v7, 0x20

    :try_start_1b2
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1ca

    move-object v6, v4

    goto :goto_1dd

    :cond_1ca
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "#"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1dd
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 120
    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Landroid/view/View;->getZ()F

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_1f7

    move-object v7, v4

    goto :goto_1f9

    :cond_1f7
    const-string v7, "(hidden)"

    :goto_1f9
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " a"

    .line 121
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 112
    add-int/lit8 v3, v3, 0x1

    goto :goto_18e

    .line 123
    :cond_20d
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 125
    :cond_214
    invoke-virtual {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->getTranslationZ()F

    move-result p0

    cmpl-float p0, p0, v8

    if-eqz p0, :cond_21f

    .line 126
    invoke-virtual {p1, v8}, Ldev/flexy/controlcenter/FixedBackdrop;->setTranslationZ(F)V

    .line 128
    :cond_21f
    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/FixedBackdrop;->setVisibility(I)V

    .line 129
    invoke-virtual {p1}, Ldev/flexy/controlcenter/FixedBackdrop;->invalidate()V
    :try_end_225
    .catchall {:try_start_1b2 .. :try_end_225} :catchall_226

    .line 135
    goto :goto_232

    .line 130
    :catchall_226
    move-exception p0

    .line 131
    sget-boolean p1, Ldev/flexy/controlcenter/FixedBackdrop;->failed:Z

    if-nez p1, :cond_232

    .line 132
    sput-boolean v0, Ldev/flexy/controlcenter/FixedBackdrop;->failed:Z

    .line 133
    const-string p1, "fixed backdrop"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 136
    :cond_232
    :goto_232
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 177
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/FixedBackdrop;->postInvalidateOnAnimation()V

    .line 178
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 182
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->current()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    .line 183
    if-eqz v0, :cond_12

    iget-object v1, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    .line 184
    :goto_13
    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 185
    iget-object v2, p0, Ldev/flexy/controlcenter/FixedBackdrop;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p0, v2}, Ldev/flexy/controlcenter/Backdrop$Snapshot;->toView(Landroid/view/View;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object v0

    iget-object v2, p0, Ldev/flexy/controlcenter/FixedBackdrop;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 186
    const/high16 v0, -0x74000000

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 187
    return-void

    .line 195
    :cond_2c
    sget v0, Ldev/flexy/controlcenter/FixedBackdrop;->fbAlpha:I
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_62

    if-gez v0, :cond_5a

    .line 200
    :try_start_30
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3a

    const v0, 0x3ee66666    # 0.45f

    goto :goto_3d

    :cond_3a
    const v0, 0x3ec7ae14    # 0.39f

    .line 201
    :goto_3d
    invoke-virtual {p0}, Ldev/flexy/controlcenter/FixedBackdrop;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "cc_fb"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/FixedBackdrop;->fbAlpha:I
    :try_end_54
    .catchall {:try_start_30 .. :try_end_54} :catchall_55

    .line 204
    goto :goto_5a

    .line 202
    :catchall_55
    move-exception v0

    .line 203
    const/16 v0, 0x73

    :try_start_58
    sput v0, Ldev/flexy/controlcenter/FixedBackdrop;->fbAlpha:I

    .line 206
    :cond_5a
    :goto_5a
    sget v0, Ldev/flexy/controlcenter/FixedBackdrop;->fbAlpha:I

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V
    :try_end_61
    .catchall {:try_start_58 .. :try_end_61} :catchall_62

    .line 207
    return-void

    .line 217
    :catchall_62
    move-exception p1

    .line 218
    sget-boolean v0, Ldev/flexy/controlcenter/FixedBackdrop;->failed:Z

    if-nez v0, :cond_6f

    .line 219
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/FixedBackdrop;->failed:Z

    .line 220
    const-string v0, "fixed backdrop draw"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 223
    :cond_6f
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 159
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 160
    sget-boolean p3, Ldev/flexy/controlcenter/FixedBackdrop;->sizeLogged:Z

    if-nez p3, :cond_2e

    if-lez p1, :cond_2e

    if-lez p2, :cond_2e

    .line 161
    const/4 p3, 0x1

    sput-boolean p3, Ldev/flexy/controlcenter/FixedBackdrop;->sizeLogged:Z

    .line 162
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "fixed backdrop: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "x"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 164
    :cond_2e
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    .line 170
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 171
    const/4 p1, -0x1

    sput p1, Ldev/flexy/controlcenter/FixedBackdrop;->fbAlpha:I

    .line 172
    return-void
.end method
