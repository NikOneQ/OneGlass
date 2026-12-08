.class final Ldev/flexy/controlcenter/SysIcons;
.super Ljava/lang/Object;
.source "SysIcons.java"


# static fields
.field private static final INVERT:Landroid/graphics/ColorMatrix;

.field private static final LAYER:Landroid/graphics/Paint;

.field private static clock:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static icons:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static lookedAt:J

.field private static ok:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 21
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/ColorMatrix;

    const/16 v1, 0x14

    new-array v1, v1, [F

    fill-array-data v1, :array_26

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    return-void

    nop

    :array_26
    .array-data 4
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method private static byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 111
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-lez v0, :cond_19

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_1a

    if-eqz v0, :cond_19

    .line 112
    return-object p0

    .line 115
    :cond_19
    goto :goto_1b

    .line 114
    :catchall_1a
    move-exception v0

    .line 116
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 117
    check-cast p0, Landroid/view/ViewGroup;

    .line 118
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 119
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 120
    if-eqz v1, :cond_33

    .line 121
    return-object v1

    .line 118
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 125
    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method private static darkIcons()Z
    .registers 5

    .line 79
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 80
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_3b

    .line 81
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 82
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3e991687    # 0.299f

    mul-float/2addr v1, v3

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f1645a2    # 0.587f

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3de978d5    # 0.114f

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr v1, v0

    .line 83
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3a

    const/4 v2, 0x1

    :cond_3a
    return v2

    .line 85
    :cond_3b
    return v2
.end method

.method static drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFF)F
    .registers 15

    .line 37
    const/4 p1, 0x0

    sput-boolean p1, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 39
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 40
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_2f

    .line 41
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 42
    sget-wide v2, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_22

    .line 43
    return p2

    .line 45
    :cond_22
    sput-wide v0, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    .line 46
    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->find()V

    .line 47
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 49
    :cond_2f
    if-eqz v0, :cond_d8

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_d8

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_d8

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_43

    goto/16 :goto_d8

    .line 52
    :cond_43
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    .line 53
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 54
    nop

    :goto_4c
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge p1, v3, :cond_73

    .line 55
    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 56
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_70

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_70

    .line 57
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3}, Landroid/view/View;->getTranslationX()F

    move-result v3

    add-float/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 54
    :cond_70
    add-int/lit8 p1, p1, 0x1

    goto :goto_4c

    .line 60
    :cond_73
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    .line 61
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 62
    sub-float v3, p2, p1

    .line 63
    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v1, v4

    sub-float/2addr p3, v4

    .line 64
    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const/4 v5, 0x0

    invoke-static {v5, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr p4, v5

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {v4, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 65
    sget-object p4, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->darkIcons()Z

    move-result v4

    if-eqz v4, :cond_ab

    new-instance v4, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v5, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    invoke-direct {v4, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    goto :goto_ac

    :cond_ab
    const/4 v4, 0x0

    :goto_ac
    invoke-virtual {p4, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 66
    const p4, 0x3dcccccd    # 0.1f

    mul-float/2addr p1, p4

    sub-float v5, v3, p1

    const p4, 0x3e4ccccd    # 0.2f

    mul-float/2addr p4, v1

    sub-float v6, p3, p4

    add-float v7, p2, p1

    const p1, 0x3f99999a    # 1.2f

    mul-float/2addr v1, p1

    add-float v8, p3, v1

    sget-object v9, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    .line 67
    invoke-virtual {p0, v3, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 68
    invoke-virtual {v0, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 69
    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 70
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/SysIcons;->ok:Z
    :try_end_d6
    .catchall {:try_start_3 .. :try_end_d6} :catchall_d9

    .line 71
    add-float/2addr v3, v2

    return v3

    .line 50
    :cond_d8
    :goto_d8
    return p2

    .line 72
    :catchall_d9
    move-exception p0

    .line 73
    const-string p1, "sys icons"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 74
    return p2
.end method

.method private static find()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 90
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 91
    const-string v3, "mRoots"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 92
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 93
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 94
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 95
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getView"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 96
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "StatusBarWindowView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 97
    goto :goto_2a

    .line 99
    :cond_5b
    const-string v3, "system_icons"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 100
    if-eqz v3, :cond_7d

    .line 101
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 102
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "clock"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 103
    const-string v0, "sys icons: the status bar\'s system_icons drawn in the panels\' status rows"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 104
    return-void

    .line 106
    :cond_7d
    goto :goto_2a

    .line 107
    :cond_7e
    return-void
.end method

.method static ok()Z
    .registers 1

    .line 32
    sget-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    return v0
.end method
