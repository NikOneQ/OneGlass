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

.field private static fromHeader:Z

.field private static header:Ljava/lang/ref/WeakReference;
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

    .line 27
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->header:Ljava/lang/ref/WeakReference;

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Landroid/graphics/ColorMatrix;

    const/16 v1, 0x14

    new-array v1, v1, [F

    fill-array-data v1, :array_50

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    .line 100
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INK:Ljava/util/WeakHashMap;

    .line 102
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->M:Landroid/graphics/Matrix;

    .line 322
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    return-void

    nop

    :array_50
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

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method private static byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 276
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

    .line 277
    return-object p0

    .line 280
    :cond_19
    goto :goto_1b

    .line 279
    :catchall_1a
    move-exception v0

    .line 281
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 282
    check-cast p0, Landroid/view/ViewGroup;

    .line 283
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 284
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 285
    if-eqz v1, :cond_33

    .line 286
    return-object v1

    .line 283
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 290
    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method private static collect(Landroid/view/View;F)V
    .registers 6

    .line 337
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_7

    .line 338
    return-void

    .line 340
    :cond_7
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->mobile(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 341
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

    .line 342
    return-void

    .line 344
    :cond_21
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_43

    .line 345
    check-cast p0, Landroid/view/ViewGroup;

    .line 346
    nop

    :goto_28
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_43

    .line 347
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 348
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v3

    add-float/2addr v2, v3

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/View;F)V

    .line 346
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 351
    :cond_43
    return-void
.end method

.method private static container(Landroid/view/View;)Z
    .registers 5

    .line 161
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 162
    return v1

    .line 164
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 165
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

    .line 168
    :cond_20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    .line 169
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

    .line 166
    :cond_42
    :goto_42
    return v3
.end method

.method private static darkIcons()Z
    .registers 5

    .line 234
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 235
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_3b

    .line 236
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 237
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

    .line 238
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3a

    const/4 v2, 0x1

    :cond_3a
    return v2

    .line 240
    :cond_3b
    return v2
.end method

.method private static drawEven(Landroid/graphics/Canvas;Landroid/view/View;F)F
    .registers 14

    .line 110
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 111
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 112
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/SysIcons;->units(Landroid/view/View;Landroid/graphics/Matrix;)V

    .line 113
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 114
    return v1

    .line 116
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 117
    const/high16 v0, 0x40b00000    # 5.5f

    mul-float/2addr p2, v0

    .line 118
    nop

    .line 119
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 120
    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    const/high16 v6, 0x7fc00000    # Float.NaN

    :goto_33
    if-ltz v4, :cond_74

    .line 121
    sget-object v7, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 122
    sget-object v8, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Matrix;

    .line 123
    invoke-static {v7, v8, p1, v2, v3}, Ldev/flexy/controlcenter/SysIcons;->ink(Landroid/view/View;Landroid/graphics/Matrix;Landroid/view/View;J)[F

    move-result-object v9

    .line 124
    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v10

    if-eqz v10, :cond_51

    move v6, v1

    goto :goto_54

    :cond_51
    aget v10, v9, v5

    sub-float/2addr v6, v10

    .line 125
    :goto_54
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 126
    invoke-virtual {p0, v6, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 127
    invoke-virtual {p0, v8}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 128
    invoke-virtual {v7, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 129
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 130
    const/4 v7, 0x0

    aget v8, v9, v7

    add-float/2addr v8, v6

    sub-float/2addr v8, p2

    .line 131
    aget v7, v9, v7

    add-float/2addr v7, v6

    invoke-static {v0, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 120
    add-int/lit8 v4, v4, -0x1

    move v6, v8

    goto :goto_33

    .line 133
    :cond_74
    return v0
.end method

.method private static drawPart(Landroid/graphics/Canvas;Landroid/view/View;F)V
    .registers 10

    .line 355
    instance-of v0, p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_70

    invoke-static {p1}, Ldev/flexy/controlcenter/SysIcons;->hasMobile(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_70

    .line 368
    :cond_d
    check-cast p1, Landroid/view/ViewGroup;

    .line 369
    nop

    :goto_10
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_6f

    .line 370
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 371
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

    .line 372
    goto :goto_6c

    .line 374
    :cond_2f
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v4

    add-float/2addr v3, v4

    .line 375
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_54

    .line 376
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

    .line 377
    :cond_54
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 378
    :goto_58
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v6

    add-float/2addr v5, v6

    invoke-virtual {p0, v3, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 379
    add-float/2addr v3, p2

    invoke-static {p0, v0, v3}, Ldev/flexy/controlcenter/SysIcons;->drawPart(Landroid/graphics/Canvas;Landroid/view/View;F)V

    .line 380
    invoke-virtual {p0, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 369
    :cond_6c
    :goto_6c
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 382
    :cond_6f
    return-void

    .line 356
    :cond_70
    :goto_70
    nop

    .line 357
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

    .line 358
    aget v5, v4, v1

    cmpl-float v5, v5, p2

    if-lez v5, :cond_8e

    .line 359
    const/4 v5, 0x1

    aget v4, v4, v5

    add-float/2addr v3, v4

    .line 361
    :cond_8e
    goto :goto_78

    .line 362
    :cond_8f
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result p2

    .line 363
    invoke-virtual {p0, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 364
    invoke-virtual {p1, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 365
    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 366
    return-void
.end method

.method static drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFF)F
    .registers 22

    .line 44
    move-object/from16 v7, p0

    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 46
    :try_start_5
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->header:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 47
    if-eqz v1, :cond_23

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_23

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_23

    move-object v2, v1

    goto :goto_2b

    :cond_23
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 48
    :goto_2b
    const/4 v8, 0x1

    if-eqz v2, :cond_32

    if-ne v2, v1, :cond_32

    move v1, v8

    goto :goto_33

    :cond_32
    move v1, v0

    :goto_33
    sput-boolean v1, Ldev/flexy/controlcenter/SysIcons;->fromHeader:Z

    .line 49
    if-eqz v2, :cond_40

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_3e

    goto :goto_40

    :cond_3e
    move-object v9, v2

    goto :goto_82

    .line 50
    :cond_40
    :goto_40
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 51
    sget-wide v3, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x7d0

    cmp-long v3, v3, v5

    if-gez v3, :cond_4f

    .line 52
    return p2

    .line 54
    :cond_4f
    sput-wide v1, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    .line 55
    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->find()V

    .line 56
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->header:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 57
    if-eqz v1, :cond_72

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_72

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_72

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_72

    move-object v2, v1

    goto :goto_7a

    :cond_72
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 58
    :goto_7a
    if-eqz v2, :cond_7f

    if-ne v2, v1, :cond_7f

    move v0, v8

    :cond_7f
    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->fromHeader:Z

    move-object v9, v2

    .line 60
    :goto_82
    if-eqz v9, :cond_12e

    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_12e

    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_12e

    instance-of v0, v9, Landroid/view/ViewGroup;

    if-nez v0, :cond_96

    goto/16 :goto_12e

    .line 63
    :cond_96
    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 64
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 65
    sub-float v10, p2, v0

    .line 66
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    sub-float v11, p3, v2

    .line 67
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v4, p4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v12, 0x0

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 68
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    sget-boolean v3, Ldev/flexy/controlcenter/SysIcons;->fromHeader:Z

    if-nez v3, :cond_d5

    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->darkIcons()Z

    move-result v3

    if-eqz v3, :cond_d5

    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    invoke-direct {v3, v4}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    goto :goto_d6

    :cond_d5
    const/4 v3, 0x0

    :goto_d6
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 69
    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v0

    sub-float v13, v10, v2

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v1

    sub-float v14, v11, v2

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v2

    add-float v15, p2, v0

    const v0, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v0

    add-float v16, v11, v1

    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v2, v13

    move v3, v14

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1

    .line 70
    invoke-virtual {v7, v10, v11}, Landroid/graphics/Canvas;->translate(FF)V
    :try_end_101
    .catchall {:try_start_5 .. :try_end_101} :catchall_12f

    .line 73
    :try_start_101
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    invoke-static {v7, v9, v0}, Ldev/flexy/controlcenter/SysIcons;->drawEven(Landroid/graphics/Canvas;Landroid/view/View;F)F

    move-result v12
    :try_end_109
    .catchall {:try_start_101 .. :try_end_109} :catchall_10a

    .line 81
    goto :goto_127

    .line 74
    :catchall_10a
    move-exception v0

    .line 75
    :try_start_10b
    const-string v2, "sys icons: even gaps"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 76
    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 77
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v2, v13

    move v3, v14

    move v4, v15

    move/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1

    .line 78
    invoke-virtual {v7, v10, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 79
    invoke-static {v7, v9}, Ldev/flexy/controlcenter/SysIcons;->drawSkipping(Landroid/graphics/Canvas;Landroid/view/View;)V

    .line 80
    nop

    .line 82
    :goto_127
    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 83
    sput-boolean v8, Ldev/flexy/controlcenter/SysIcons;->ok:Z
    :try_end_12c
    .catchall {:try_start_10b .. :try_end_12c} :catchall_12f

    .line 84
    add-float/2addr v10, v12

    return v10

    .line 61
    :cond_12e
    :goto_12e
    return p2

    .line 85
    :catchall_12f
    move-exception v0

    .line 86
    const-string v1, "sys icons"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 87
    return p2
.end method

.method private static drawSkipping(Landroid/graphics/Canvas;Landroid/view/View;)V
    .registers 4

    .line 326
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 327
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/View;F)V

    .line 328
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->GONE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 329
    invoke-virtual {p1, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 330
    return-void

    .line 332
    :cond_15
    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/SysIcons;->drawPart(Landroid/graphics/Canvas;Landroid/view/View;F)V

    .line 333
    return-void
.end method

.method private static find()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 245
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 246
    const-string v3, "mRoots"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 247
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 248
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 249
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "getView"

    if-eqz v3, :cond_77

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 250
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v5, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 251
    if-eqz v3, :cond_76

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "NotificationShadeWindowView"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 252
    const-string v4, "shade_header_system_icons"

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 253
    if-eqz v3, :cond_76

    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->header:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v3, :cond_76

    .line 254
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Ldev/flexy/controlcenter/SysIcons;->header:Ljava/lang/ref/WeakReference;

    .line 255
    const-string v3, "sys icons: One UI\'s header icons (all it shows by its settings) in the panels\' status rows"

    invoke-static {v3}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 258
    :cond_76
    goto :goto_2a

    .line 259
    :cond_77
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7b
    :goto_7b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 260
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 261
    if-eqz v2, :cond_7b

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v5, "StatusBarWindowView"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_aa

    .line 262
    goto :goto_7b

    .line 264
    :cond_aa
    const-string v3, "system_icons"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 265
    if-eqz v3, :cond_cc

    .line 266
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 267
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "clock"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 268
    const-string v0, "sys icons: the status bar\'s system_icons (fallback)"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 269
    return-void

    .line 271
    :cond_cc
    goto :goto_7b

    .line 272
    :cond_cd
    return-void
.end method

.method private static hasMobile(Landroid/view/View;)Z
    .registers 5

    .line 305
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 306
    return v1

    .line 308
    :cond_8
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->mobile(Landroid/view/View;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    .line 309
    return v2

    .line 311
    :cond_10
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2b

    .line 312
    check-cast p0, Landroid/view/ViewGroup;

    .line 313
    move v0, v1

    :goto_17
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_2b

    .line 314
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Ldev/flexy/controlcenter/SysIcons;->hasMobile(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 315
    return v2

    .line 313
    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 319
    :cond_2b
    return v1
.end method

.method private static ink(Landroid/view/View;Landroid/graphics/Matrix;Landroid/view/View;J)[F
    .registers 23

    .line 175
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p3

    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->INK:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 176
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

    .line 177
    return-object v0

    .line 179
    :cond_35
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v0

    mul-int/2addr v0, v7

    const/4 v8, 0x1

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 180
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    move-result v9

    mul-int/2addr v9, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 181
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v10

    div-int/2addr v10, v7

    .line 182
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getHeight()I

    move-result v11

    div-int/2addr v11, v7

    .line 183
    nop

    .line 184
    nop

    .line 186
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

    .line 187
    :cond_69
    sget-object v14, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v9, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v14

    sput-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    .line 189
    :cond_71
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14, v13}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 190
    new-instance v14, Landroid/graphics/Canvas;

    sget-object v15, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-direct {v14, v15}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 191
    int-to-float v15, v10

    int-to-float v11, v11

    invoke-virtual {v14, v15, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 192
    invoke-virtual {v14, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 193
    invoke-virtual {v1, v14}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 194
    mul-int v11, v0, v9

    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 195
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14, v11}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 196
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    .line 197
    sget-object v14, Ldev/flexy/controlcenter/SysIcons;->probe:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getRowBytes()I

    move-result v14

    .line 198
    nop

    .line 199
    nop

    .line 200
    const/4 v15, -0x1

    move v5, v0

    move v12, v13

    :goto_a2
    if-ge v12, v9, :cond_d3

    .line 201
    mul-int v16, v12, v14

    .line 202
    move v6, v13

    :goto_a7
    const/16 v7, 0x28

    if-ge v6, v5, :cond_bb

    .line 203
    add-int v17, v16, v6

    aget-byte v13, v11, v17

    and-int/lit16 v13, v13, 0xff

    if-le v13, v7, :cond_b6

    .line 204
    nop

    .line 205
    move v5, v6

    goto :goto_bb

    .line 202
    :cond_b6
    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x2

    const/4 v13, 0x0

    goto :goto_a7

    .line 208
    :cond_bb
    :goto_bb
    add-int/lit8 v6, v0, -0x1

    :goto_bd
    if-le v6, v15, :cond_cd

    .line 209
    add-int v13, v16, v6

    aget-byte v13, v11, v13
    :try_end_c3
    .catchall {:try_start_55 .. :try_end_c3} :catchall_e0

    and-int/lit16 v13, v13, 0xff

    if-le v13, v7, :cond_ca

    .line 210
    nop

    .line 211
    move v15, v6

    goto :goto_cd

    .line 208
    :cond_ca
    add-int/lit8 v6, v6, -0x1

    goto :goto_bd

    .line 200
    :cond_cd
    :goto_cd
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v13, 0x0

    goto :goto_a2

    .line 215
    :cond_d3
    if-lt v15, v5, :cond_db

    .line 216
    sub-int/2addr v5, v10

    int-to-float v12, v5

    .line 217
    add-int/2addr v15, v8

    sub-int/2addr v15, v10

    int-to-float v0, v15

    goto :goto_df

    .line 215
    :cond_db
    const/high16 v0, 0x7fc00000    # Float.NaN

    const/high16 v12, 0x7fc00000    # Float.NaN

    .line 221
    :goto_df
    goto :goto_e5

    .line 219
    :catchall_e0
    move-exception v0

    const/high16 v0, 0x7fc00000    # Float.NaN

    const/high16 v12, 0x7fc00000    # Float.NaN

    .line 222
    :goto_e5
    invoke-static {v12}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_102

    .line 223
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-direct {v0, v7, v7, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 224
    invoke-virtual {v2, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 225
    iget v12, v0, Landroid/graphics/RectF;->left:F

    .line 226
    iget v0, v0, Landroid/graphics/RectF;->right:F

    .line 228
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

    .line 229
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->INK:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    return-object v5
.end method

.method static leftWifi(Z)Z
    .registers 1

    .line 93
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

    .line 294
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Mobile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    .line 295
    return v1

    .line 298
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

    .line 299
    :catchall_30
    move-exception p0

    .line 300
    return v0
.end method

.method static ok()Z
    .registers 1

    .line 39
    sget-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    return v0
.end method

.method private static units(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 7

    .line 139
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_5

    .line 140
    return-void

    .line 142
    :cond_5
    check-cast p0, Landroid/view/ViewGroup;

    .line 143
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_64

    .line 144
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 145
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

    .line 146
    goto :goto_61

    .line 148
    :cond_34
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2, p1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 149
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    .line 150
    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 151
    invoke-static {v1}, Ldev/flexy/controlcenter/SysIcons;->container(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 152
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SysIcons;->units(Landroid/view/View;Landroid/graphics/Matrix;)V

    goto :goto_61

    .line 154
    :cond_57
    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->UNITS:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 155
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->MATS:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_61
    :goto_61
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 158
    :cond_64
    return-void
.end method
