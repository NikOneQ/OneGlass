.class final Ldev/flexy/controlcenter/SysIcons;
.super Ljava/lang/Object;
.source "SysIcons.java"


# static fields
.field private static final GAP:F = 5.5f

.field private static final GONE:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[F>;"
        }
    .end annotation
.end field

.field private static final INK:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "[F>;"
        }
    .end annotation
.end field

.field private static final INVERT:Landroid/graphics/ColorMatrix;

.field private static final LAYER:Landroid/graphics/Paint;

.field private static final M:Landroid/graphics/Matrix;

.field private static final MATS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation
.end field

.field private static final UNITS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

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

.field private static probe:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 26
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    .line 27
    new-instance v0, Landroid/graphics/ColorMatrix;

    const/16 v1, 0x14

    new-array v1, v1, [F

    fill-array-data v1, :array_48

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    .line 91
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INK:Ljava/util/WeakHashMap;

    .line 93
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->M:Landroid/graphics/Matrix;

    .line 303
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    return-void

    :array_48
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

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    return-void
.end method

.method private static byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 257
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

    .line 258
    return-object p0

    .line 261
    :cond_19
    goto :goto_1b

    .line 260
    :catchall_1a
    move-exception v0

    .line 262
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 263
    check-cast p0, Landroid/view/ViewGroup;

    .line 264
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 265
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 266
    if-eqz v1, :cond_33

    .line 267
    return-object v1

    .line 264
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 271
    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method private static collect(Landroid/view/View;F)V
    .registers 6

    .line 318
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_7

    .line 319
    return-void

    .line 321
    :cond_7
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->mobile(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 322
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p0, p0

    const/4 v2, 0x2

    new-array v2, v2, [F

    aput p1, v2, v1

    const/4 p1, 0x1

    aput p0, v2, p1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    return-void

    .line 325
    :cond_21
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_43

    .line 326
    check-cast p0, Landroid/view/ViewGroup;

    .line 327
    nop

    :goto_28
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_43

    .line 328
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 329
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v3

    add-float/2addr v2, v3

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/View;F)V

    .line 327
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 332
    :cond_43
    return-void
.end method

.method private static container(Landroid/view/View;)Z
    .registers 5

    .line 152
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 153
    return v1

    .line 155
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 156
    const-string v2, "android.widget."

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_42

    const-string v2, "androidx.constraintlayout."

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_42

    .line 159
    :cond_20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    .line 160
    const-string v0, "Container"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_40

    const-string v0, "Layout"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_40

    const-string v0, "Group"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_41

    :cond_40
    move v1, v3

    :cond_41
    return v1

    .line 157
    :cond_42
    :goto_42
    return v3
.end method

.method private static darkIcons()Z
    .registers 5

    .line 225
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 226
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_3b

    .line 227
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 228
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

    .line 229
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3a

    const/4 v2, 0x1

    :cond_3a
    return v2

    .line 231
    :cond_3b
    return v2
.end method

.method private static drawEven(Landroid/graphics/Canvas;Landroid/view/View;F)F
    .registers 14

    .line 101
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 102
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 103
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/SysIcons;->units(Landroid/view/View;Landroid/graphics/Matrix;)V

    .line 104
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 105
    return v1

    .line 107
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 108
    const/high16 v0, 0x40b00000    # 5.5f

    mul-float/2addr p2, v0

    .line 109
    nop

    .line 110
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 111
    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    const/high16 v6, 0x7fc00000    # Float.NaN

    :goto_33
    if-ltz v4, :cond_74

    .line 112
    sget-object v7, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 113
    sget-object v8, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Matrix;

    .line 114
    invoke-static {v7, v8, p1, v2, v3}, Ldev/flexy/controlcenter/SysIcons;->ink(Landroid/view/View;Landroid/graphics/Matrix;Landroid/view/View;J)[F

    move-result-object v9

    .line 115
    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v10

    if-eqz v10, :cond_51

    move v6, v1

    goto :goto_54

    :cond_51
    aget v10, v9, v5

    sub-float/2addr v6, v10

    .line 116
    :goto_54
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 117
    invoke-virtual {p0, v6, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 118
    invoke-virtual {p0, v8}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 119
    invoke-virtual {v7, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 120
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 121
    const/4 v7, 0x0

    aget v8, v9, v7

    add-float/2addr v8, v6

    sub-float/2addr v8, p2

    .line 122
    aget v7, v9, v7

    add-float/2addr v7, v6

    invoke-static {v0, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 111
    add-int/lit8 v4, v4, -0x1

    move v6, v8

    goto :goto_33

    .line 124
    :cond_74
    return v0
.end method

.method private static drawPart(Landroid/graphics/Canvas;Landroid/view/View;F)V
    .registers 10

    .line 336
    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_70

    invoke-static {p1}, Ldev/flexy/controlcenter/SysIcons;->hasMobile(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_70

    .line 349
    :cond_d
    check-cast p1, Landroid/view/ViewGroup;

    .line 350
    nop

    :goto_10
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_6f

    .line 351
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 352
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_6c

    invoke-static {v0}, Ldev/flexy/controlcenter/SysIcons;->mobile(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_6c

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v3

    cmpg-float v3, v3, v2

    if-gtz v3, :cond_2f

    .line 353
    goto :goto_6c

    .line 355
    :cond_2f
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v4

    add-float/2addr v3, v4

    .line 356
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_54

    .line 357
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v4

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0, v5, v4}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    move-result v4

    goto :goto_58

    .line 358
    :cond_54
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 359
    :goto_58
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v6

    add-float/2addr v5, v6

    invoke-virtual {p0, v3, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 360
    add-float/2addr v3, p2

    invoke-static {p0, v0, v3}, Ldev/flexy/controlcenter/SysIcons;->drawPart(Landroid/graphics/Canvas;Landroid/view/View;F)V

    .line 361
    invoke-virtual {p0, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 350
    :cond_6c
    :goto_6c
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 363
    :cond_6f
    return-void

    .line 337
    :cond_70
    :goto_70
    nop

    .line 338
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v2

    :goto_78
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 339
    aget v5, v4, v1

    cmpl-float v5, v5, p2

    if-lez v5, :cond_8e

    .line 340
    const/4 v5, 0x1

    aget v4, v4, v5

    add-float/2addr v3, v4

    .line 342
    :cond_8e
    goto :goto_78

    .line 343
    :cond_8f
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result p2

    .line 344
    invoke-virtual {p0, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 345
    invoke-virtual {p1, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 346
    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 347
    return-void
.end method

.method static drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFF)F
    .registers 21

    .line 39
    move-object/from16 v7, p0

    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 41
    :try_start_5
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 42
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_18

    :cond_16
    move-object v8, v0

    goto :goto_35

    .line 43
    :cond_18
    :goto_18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 44
    sget-wide v2, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_27

    .line 45
    return p2

    .line 47
    :cond_27
    sput-wide v0, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    .line 48
    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->find()V

    .line 49
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    move-object v8, v0

    .line 51
    :goto_35
    if-eqz v8, :cond_dc

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_dc

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_dc

    instance-of v0, v8, Landroid/view/ViewGroup;

    if-nez v0, :cond_49

    goto/16 :goto_dc

    .line 54
    :cond_49
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 55
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 56
    sub-float v9, p2, v0

    .line 57
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    sub-float v10, p3, v2

    .line 58
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v4, p4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v11, 0x0

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 59
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->darkIcons()Z

    move-result v3

    if-eqz v3, :cond_84

    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    invoke-direct {v3, v4}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    goto :goto_85

    :cond_84
    const/4 v3, 0x0

    :goto_85
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 60
    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v0

    sub-float v12, v9, v2

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v1

    sub-float v13, v10, v2

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v2

    add-float v14, p2, v0

    const v0, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v0

    add-float v15, v10, v1

    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v2, v12

    move v3, v13

    move v4, v14

    move v5, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1

    .line 61
    invoke-virtual {v7, v9, v10}, Landroid/graphics/Canvas;->translate(FF)V
    :try_end_af
    .catchall {:try_start_5 .. :try_end_af} :catchall_dd

    .line 64
    :try_start_af
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    invoke-static {v7, v8, v0}, Ldev/flexy/controlcenter/SysIcons;->drawEven(Landroid/graphics/Canvas;Landroid/view/View;F)F

    move-result v11
    :try_end_b7
    .catchall {:try_start_af .. :try_end_b7} :catchall_b8

    .line 72
    goto :goto_d4

    .line 65
    :catchall_b8
    move-exception v0

    .line 66
    :try_start_b9
    const-string v2, "sys icons: even gaps"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 67
    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 68
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v2, v12

    move v3, v13

    move v4, v14

    move v5, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1

    .line 69
    invoke-virtual {v7, v9, v10}, Landroid/graphics/Canvas;->translate(FF)V

    .line 70
    invoke-static {v7, v8}, Ldev/flexy/controlcenter/SysIcons;->drawSkipping(Landroid/graphics/Canvas;Landroid/view/View;)V

    .line 71
    nop

    .line 73
    :goto_d4
    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 74
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z
    :try_end_da
    .catchall {:try_start_b9 .. :try_end_da} :catchall_dd

    .line 75
    add-float/2addr v9, v11

    return v9

    .line 52
    :cond_dc
    :goto_dc
    return p2

    .line 76
    :catchall_dd
    move-exception v0

    .line 77
    const-string v1, "sys icons"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 78
    return p2
.end method

.method private static drawSkipping(Landroid/graphics/Canvas;Landroid/view/View;)V
    .registers 4

    .line 307
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 308
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/View;F)V

    .line 309
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 310
    invoke-virtual {p1, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 311
    return-void

    .line 313
    :cond_15
    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/SysIcons;->drawPart(Landroid/graphics/Canvas;Landroid/view/View;F)V

    .line 314
    return-void
.end method

.method private static find()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 235
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 236
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 237
    const-string v3, "mRoots"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 238
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 239
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 240
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 241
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

    .line 242
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "StatusBarWindowView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 243
    goto :goto_2a

    .line 245
    :cond_5b
    const-string v3, "system_icons"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 246
    if-eqz v3, :cond_7d

    .line 247
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 248
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "clock"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 249
    const-string v0, "sys icons: the status bar\'s system_icons drawn in the panels\' status rows"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 250
    return-void

    .line 252
    :cond_7d
    goto :goto_2a

    .line 253
    :cond_7e
    return-void
.end method

.method private static hasMobile(Landroid/view/View;)Z
    .registers 5

    .line 286
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 287
    return v1

    .line 289
    :cond_8
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->mobile(Landroid/view/View;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    .line 290
    return v2

    .line 292
    :cond_10
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2b

    .line 293
    check-cast p0, Landroid/view/ViewGroup;

    .line 294
    move v0, v1

    :goto_17
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2b

    .line 295
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Ldev/flexy/controlcenter/SysIcons;->hasMobile(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 296
    return v2

    .line 294
    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 300
    :cond_2b
    return v1
.end method

.method private static ink(Landroid/view/View;Landroid/graphics/Matrix;Landroid/view/View;J)[F
    .registers 23

    .line 166
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p3

    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->INK:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 167
    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eqz v0, :cond_35

    aget v8, v0, v7

    float-to-long v8, v8

    sub-long v8, v3, v8

    const-wide/16 v10, 0x190

    cmp-long v8, v8, v10

    if-gez v8, :cond_35

    aget v8, v0, v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v8, v8, v9

    if-nez v8, :cond_35

    aget v8, v0, v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v9

    int-to-float v9, v9

    cmpl-float v8, v8, v9

    if-nez v8, :cond_35

    .line 168
    return-object v0

    .line 170
    :cond_35
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v0

    mul-int/2addr v0, v7

    const/4 v8, 0x1

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 171
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    move-result v9

    mul-int/2addr v9, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 172
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v10

    div-int/2addr v10, v7

    .line 173
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    move-result v11

    div-int/2addr v11, v7

    .line 174
    nop

    .line 175
    nop

    .line 177
    const/4 v13, 0x0

    :try_start_55
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    if-eqz v14, :cond_69

    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    if-ne v14, v0, :cond_69

    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    if-eq v14, v9, :cond_71

    .line 178
    :cond_69
    sget-object v14, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v9, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v14

    sput-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    .line 180
    :cond_71
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14, v13}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 181
    new-instance v14, Landroid/graphics/Canvas;

    sget-object v15, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-direct {v14, v15}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 182
    int-to-float v15, v10

    int-to-float v11, v11

    invoke-virtual {v14, v15, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 183
    invoke-virtual {v14, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 184
    invoke-virtual {v1, v14}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 185
    mul-int v11, v0, v9

    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 186
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14, v11}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 187
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    .line 188
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v14

    .line 189
    nop

    .line 190
    nop

    .line 191
    const/4 v15, -0x1

    move v5, v0

    move v12, v13

    :goto_a2
    if-ge v12, v9, :cond_d3

    .line 192
    mul-int v16, v12, v14

    .line 193
    move v6, v13

    :goto_a7
    const/16 v7, 0x28

    if-ge v6, v5, :cond_bb

    .line 194
    add-int v17, v16, v6

    aget-byte v13, v11, v17

    and-int/lit16 v13, v13, 0xff

    if-le v13, v7, :cond_b6

    .line 195
    nop

    .line 196
    move v5, v6

    goto :goto_bb

    .line 193
    :cond_b6
    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x2

    const/4 v13, 0x0

    goto :goto_a7

    .line 199
    :cond_bb
    :goto_bb
    add-int/lit8 v6, v0, -0x1

    :goto_bd
    if-le v6, v15, :cond_cd

    .line 200
    add-int v13, v16, v6

    aget-byte v13, v11, v13
    :try_end_c3
    .catchall {:try_start_55 .. :try_end_c3} :catchall_e0

    and-int/lit16 v13, v13, 0xff

    if-le v13, v7, :cond_ca

    .line 201
    nop

    .line 202
    move v15, v6

    goto :goto_cd

    .line 199
    :cond_ca
    add-int/lit8 v6, v6, -0x1

    goto :goto_bd

    .line 191
    :cond_cd
    :goto_cd
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v13, 0x0

    goto :goto_a2

    .line 206
    :cond_d3
    if-lt v15, v5, :cond_db

    .line 207
    sub-int/2addr v5, v10

    int-to-float v12, v5

    .line 208
    add-int/2addr v15, v8

    sub-int/2addr v15, v10

    int-to-float v0, v15

    goto :goto_df

    .line 206
    :cond_db
    const/high16 v0, 0x7fc00000    # Float.NaN

    const/high16 v12, 0x7fc00000    # Float.NaN

    .line 212
    :goto_df
    goto :goto_e5

    .line 210
    :catchall_e0
    move-exception v0

    const/high16 v0, 0x7fc00000    # Float.NaN

    const/high16 v12, 0x7fc00000    # Float.NaN

    .line 213
    :goto_e5
    invoke-static {v12}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_102

    .line 214
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-direct {v0, v7, v7, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 215
    invoke-virtual {v2, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 216
    iget v12, v0, Landroid/graphics/RectF;->left:F

    .line 217
    iget v0, v0, Landroid/graphics/RectF;->right:F

    .line 219
    :cond_102
    long-to-float v2, v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x5

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v12, v5, v6

    aput v0, v5, v8

    const/4 v6, 0x2

    aput v2, v5, v6

    const/4 v2, 0x3

    aput v3, v5, v2

    const/4 v2, 0x4

    aput v4, v5, v2

    .line 220
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->INK:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    return-object v5
.end method

.method static leftWifi(Z)Z
    .registers 1

    .line 84
    if-eqz p0, :cond_8

    sget-boolean p0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    if-nez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private static mobile(Landroid/view/View;)Z
    .registers 4

    .line 275
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Mobile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    .line 276
    return v1

    .line 279
    :cond_12
    const/4 v0, 0x0

    :try_start_13
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    if-lez v2, :cond_2e

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    const-string v2, "mobile"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_2b
    .catchall {:try_start_13 .. :try_end_2b} :catchall_30

    if-eqz p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move v1, v0

    :goto_2f
    return v1

    .line 280
    :catchall_30
    move-exception p0

    .line 281
    return v0
.end method

.method static ok()Z
    .registers 1

    .line 34
    sget-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    return v0
.end method

.method private static units(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 7

    .line 130
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_5

    .line 131
    return-void

    .line 133
    :cond_5
    check-cast p0, Landroid/view/ViewGroup;

    .line 134
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_64

    .line 135
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 136
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_61

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-lez v2, :cond_61

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_61

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_61

    invoke-static {v1}, Ldev/flexy/controlcenter/SysIcons;->mobile(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 137
    goto :goto_61

    .line 139
    :cond_34
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2, p1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 140
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 141
    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 142
    invoke-static {v1}, Ldev/flexy/controlcenter/SysIcons;->container(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 143
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SysIcons;->units(Landroid/view/View;Landroid/graphics/Matrix;)V

    goto :goto_61

    .line 145
    :cond_57
    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    :cond_61
    :goto_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 149
    :cond_64
    return-void
.end method
