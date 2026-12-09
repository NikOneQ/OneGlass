.class final Ldev/flexy/controlcenter/NcLayout;
.super Ljava/lang/Object;
.source "NcLayout.java"


# static fields
.field private static final BAND:Landroid/graphics/Paint;

.field private static final BG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final BIT:I = 0x10000

.field private static final CC_ALPHA:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final DIM:Landroid/graphics/Paint;

.field private static final HIDDEN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final M:Landroid/graphics/Matrix;

.field private static final MASK:Landroid/graphics/Paint;

.field private static final NONE:Landroid/graphics/Rect;

.field private static final RESTORE:Ljava/lang/Runnable;

.field private static final VIS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static band:Landroid/graphics/Bitmap;

.field private static bandAt:J

.field private static bandDim:F

.field static volatile column:Z

.field private static dampingV:F

.field static dcount:I

.field private static flatNode:Landroid/graphics/RenderNode;

.field private static flatShownAt:J

.field static followProgress:F

.field private static following:Z

.field private static node:Landroid/graphics/RenderNode;

.field private static outerDim:F

.field static outside:Z

.field static probed:Z

.field private static switchNode:Landroid/graphics/RenderNode;

.field private static watching:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 157
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F

    .line 377
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    .line 378
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    .line 379
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    .line 380
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    .line 386
    const v0, 0x3ee66666    # 0.45f

    sput v0, Ldev/flexy/controlcenter/NcLayout;->outerDim:F

    .line 387
    sput v0, Ldev/flexy/controlcenter/NcLayout;->bandDim:F

    .line 793
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    .line 794
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->VIS:Ljava/util/Map;

    .line 796
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    .line 797
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->NONE:Landroid/graphics/Rect;

    .line 846
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->BG:Ljava/util/Map;

    .line 946
    new-instance v0, Ldev/flexy/controlcenter/NcLayout$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/NcLayout$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->RESTORE:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method static synthetic access$000()Landroid/view/View;
    .registers 1

    .line 13
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 13
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->flatUp()Z

    move-result v0

    return v0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 13
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreCc()V

    return-void
.end method

.method static synthetic access$300()V
    .registers 0

    .line 13
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restore()V

    return-void
.end method

.method static active(Landroid/view/View;)Z
    .registers 2

    .line 40
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eqz v0, :cond_c

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method static bigScreen(Landroid/view/View;)Z
    .registers 5

    .line 45
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 46
    return v0

    .line 49
    :cond_4
    :try_start_4
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 50
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 51
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 52
    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v3, v1, Landroid/graphics/Point;->y:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    .line 53
    div-float p0, v2, p0

    .line 54
    const/high16 v3, 0x44160000    # 600.0f

    cmpl-float v3, p0, v3

    if-gez v3, :cond_42

    iget v3, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1
    :try_end_33
    .catchall {:try_start_4 .. :try_end_33} :catchall_44

    int-to-float v1, v1

    div-float/2addr v2, v1

    const v1, 0x3f3851ec    # 0.72f

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_43

    const/high16 v1, 0x44020000    # 520.0f

    cmpl-float p0, p0, v1

    if-ltz p0, :cond_43

    :cond_42
    const/4 v0, 0x1

    :cond_43
    return v0

    .line 55
    :catchall_44
    move-exception p0

    .line 56
    return v0
.end method

.method static ccDim(F)F
    .registers 4

    .line 63
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 64
    if-eqz v0, :cond_12

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 65
    move-object v1, v0

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->follow(Ldev/flexy/controlcenter/CCView;)V

    .line 67
    :cond_12
    sget-boolean v1, Ldev/flexy/controlcenter/NcLayout;->column:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_3e

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->columnHere(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_3e

    .line 73
    :cond_1e
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_27

    .line 74
    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiOnly(Landroid/view/View;)V

    .line 76
    :cond_27
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2d

    .line 77
    return v2

    .line 80
    :cond_2d
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const v1, 0x3f7d70a4    # 0.99f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3d

    const v0, 0x3ee66666    # 0.45f

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :cond_3d
    return p0

    .line 68
    :cond_3e
    :goto_3e
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4d

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->flatHere(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 69
    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiOnly(Landroid/view/View;)V

    .line 71
    :cond_4d
    return p0
.end method

.method static ccDimUnder()F
    .registers 4

    .line 996
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v1

    .line 997
    if-eqz v1, :cond_3a

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    cmpg-float v2, v2, v0

    if-gtz v2, :cond_16

    goto :goto_3a

    .line 1000
    :cond_16
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "shownDim"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 1001
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1002
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    const v3, 0x3f7d70a4    # 0.99f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v0
    :try_end_38
    .catchall {:try_start_1 .. :try_end_38} :catchall_3b

    mul-float/2addr v2, v0

    return v2

    .line 998
    :cond_3a
    :goto_3a
    return v0

    .line 1003
    :catchall_3b
    move-exception v1

    .line 1004
    return v0
.end method

.method private static ccFrameLeft(Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 177
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "frameX"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 178
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 179
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 180
    :catchall_13
    move-exception v0

    .line 181
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    return p0
.end method

.method static columnHere(Landroid/view/View;)Z
    .registers 2

    .line 254
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eqz v0, :cond_e

    if-eqz p0, :cond_e

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static damping(Ldev/flexy/controlcenter/CCView;)F
    .registers 4

    .line 160
    sget v0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2a

    .line 162
    const/high16 v0, 0x3f800000    # 1.0f

    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v2, "COL_ACT_DAMPING"

    invoke-virtual {p0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 163
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 164
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    sput p0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_1f

    .line 167
    goto :goto_22

    .line 165
    :catchall_1f
    move-exception p0

    .line 166
    sput v0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F

    .line 168
    :goto_22
    sget p0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F

    cmpg-float p0, p0, v1

    if-gtz p0, :cond_2a

    .line 169
    sput v0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F

    .line 172
    :cond_2a
    sget p0, Ldev/flexy/controlcenter/NcLayout;->dampingV:F

    return p0
.end method

.method static drawBand(Landroid/view/View;Landroid/graphics/Canvas;F)Z
    .registers 31

    .line 657
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->flatHere(Landroid/view/View;)Z

    move-result v0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    if-eqz v0, :cond_1b

    .line 659
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->active()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->ncBackdrop()F

    move-result v8

    :cond_17
    invoke-static {v1, v7, v8}, Ldev/flexy/controlcenter/NcLayout;->drawFlat(Landroid/view/View;Landroid/graphics/Canvas;F)V

    .line 660
    return v9

    .line 662
    :cond_1b
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->active()Z

    move-result v0

    if-eqz v0, :cond_33

    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eqz v0, :cond_33

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 664
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->ncBackdrop()F

    move-result v0

    invoke-static {v1, v7, v0}, Ldev/flexy/controlcenter/NcLayout;->drawColumnSwitch(Landroid/view/View;Landroid/graphics/Canvas;F)V

    .line 665
    return v9

    .line 667
    :cond_33
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->cardsOnly()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 669
    return v9

    .line 671
    :cond_3a
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-ne v0, v9, :cond_45

    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->following:Z

    if-eqz v0, :cond_45

    .line 672
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->followDone()V

    .line 674
    :cond_45
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    const/4 v10, 0x0

    if-eqz v0, :cond_2e1

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_2e1

    .line 678
    :cond_52
    :try_start_52
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "bdFull"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 679
    invoke-virtual {v2, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 680
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/graphics/Bitmap;

    .line 681
    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v3, :cond_bc

    .line 682
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;
    :try_end_6c
    .catchall {:try_start_52 .. :try_end_6c} :catchall_2da

    if-eqz v0, :cond_70

    move v6, v9

    goto :goto_71

    :cond_70
    move v6, v10

    .line 684
    :goto_71
    :try_start_71
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 685
    const-string v11, "cc_nc_outer"

    const v12, 0x3ee66666    # 0.45f

    invoke-static {v0, v11, v12}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v11

    sput v11, Ldev/flexy/controlcenter/NcLayout;->outerDim:F

    .line 686
    const-string v11, "cc_nc_band"

    invoke-static {v0, v11, v12}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/NcLayout;->bandDim:F
    :try_end_8c
    .catchall {:try_start_71 .. :try_end_8c} :catchall_8d

    .line 689
    goto :goto_8e

    .line 687
    :catchall_8d
    move-exception v0

    .line 691
    :goto_8e
    :try_start_8e
    sput-object v3, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 693
    if-eqz v6, :cond_95

    const-wide/16 v11, 0x0

    goto :goto_99

    :cond_95
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    :goto_99
    sput-wide v11, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    .line 694
    invoke-virtual {v2, v1, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 695
    const-string v0, "bdMid"

    const-string v2, "bdSharp"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    move v2, v10

    :goto_a7
    if-ge v2, v4, :cond_bc

    aget-object v3, v0, v2

    .line 696
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 697
    invoke-virtual {v3, v9}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 698
    invoke-virtual {v3, v1, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 695
    add-int/lit8 v2, v2, 0x1

    goto :goto_a7

    .line 701
    :cond_bc
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 705
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->dimDrive(F)F

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v11, 0x0

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 706
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-nez v2, :cond_d9

    sget v2, Ldev/flexy/controlcenter/NcLayout;->followProgress:F

    cmpl-float v2, v2, v11

    if-lez v2, :cond_d9

    move v13, v9

    goto :goto_da

    :cond_d9
    move v13, v10

    .line 707
    :goto_da
    if-nez v0, :cond_de

    move v14, v11

    goto :goto_ee

    :cond_de
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v14, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    sub-long/2addr v2, v14

    long-to-float v2, v2

    const/high16 v3, 0x42f00000    # 120.0f

    div-float/2addr v2, v3

    invoke-static {v8, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move v14, v2

    .line 708
    :goto_ee
    cmpg-float v2, v14, v8

    if-gez v2, :cond_f5

    .line 709
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 711
    :cond_f5
    const v2, 0x3b449ba6    # 0.003f

    cmpg-float v2, v12, v2

    if-gtz v2, :cond_fd

    .line 712
    return v9

    .line 714
    :cond_fd
    const-string v2, "u"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v15

    .line 715
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->mirror(Landroid/view/View;)[F

    move-result-object v2

    aget v6, v2, v4

    .line 716
    const/high16 v2, 0x42300000    # 44.0f

    mul-float/2addr v2, v15

    .line 717
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 718
    new-array v4, v4, [I

    .line 719
    invoke-virtual {v1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 720
    new-instance v8, Landroid/graphics/Point;

    invoke-direct {v8}, Landroid/graphics/Point;-><init>()V

    .line 721
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v11

    invoke-virtual {v11, v8}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 722
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v11

    .line 723
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiCard(Landroid/view/View;)V

    .line 724
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiBackdrop(Landroid/view/View;)V

    .line 726
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 727
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 728
    add-float v24, v6, v2

    int-to-float v5, v3

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/16 v17, 0x0

    move-object/from16 v1, p1

    move/from16 v25, v3

    move/from16 v3, v17

    move-object/from16 v17, v4

    move/from16 v4, v24

    move/from16 p0, v5

    move/from16 v26, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v6

    .line 729
    const/high16 v27, 0x437f0000    # 255.0f

    if-eqz v0, :cond_1ee

    .line 730
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    iget v2, v8, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget v3, v8, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 731
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    aget v2, v17, v10

    neg-int v2, v2

    int-to-float v2, v2

    aget v3, v17, v9

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 732
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    mul-float v2, v12, v27

    mul-float/2addr v2, v14

    if-eqz v13, :cond_185

    sget v3, Ldev/flexy/controlcenter/NcLayout;->followProgress:F

    goto :goto_187

    :cond_185
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_187
    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 733
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_1e7

    .line 734
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    if-nez v1, :cond_1a2

    .line 735
    new-instance v1, Landroid/graphics/RenderNode;

    const-string v2, "ncBand"

    invoke-direct {v1, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v1, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    .line 737
    :cond_1a2
    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 738
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    move/from16 v3, v25

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v2, v10, v10, v1, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 739
    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v15, v2

    .line 740
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v15, v15, v4}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 742
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_1cd
    .catchall {:try_start_8e .. :try_end_1cd} :catchall_2da

    .line 744
    :try_start_1cd
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v2, v3}, Landroid/graphics/RecordingCanvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    :try_end_1d4
    .catchall {:try_start_1cd .. :try_end_1d4} :catchall_1e0

    .line 746
    :try_start_1d4
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 747
    nop

    .line 748
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 749
    goto :goto_1ee

    .line 746
    :catchall_1e0
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 747
    throw v0

    .line 750
    :cond_1e7
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 753
    :cond_1ee
    :goto_1ee
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    if-eqz v13, :cond_1f4

    move v1, v10

    goto :goto_1fd

    :cond_1f4
    const v1, 0x4237999a    # 45.9f

    mul-float/2addr v1, v12

    mul-float/2addr v1, v14

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    :goto_1fd
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 754
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v4, v24

    move/from16 v5, p0

    move v8, v6

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 755
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/high16 v21, -0x1000000

    const/16 v22, 0x0

    move-object/from16 v16, v1

    move/from16 v17, v26

    move/from16 v19, v24

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 757
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 758
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v2, v26

    move/from16 v4, v24

    move/from16 v5, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 759
    invoke-virtual {v7, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 762
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->ccDimUnder()F

    move-result v0

    .line 763
    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_25e

    const v2, 0x3f0ccccd    # 0.55f

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v8, v3, v0

    div-float/2addr v2, v8

    sub-float v8, v3, v2

    invoke-static {v1, v8}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_260

    :cond_25e
    sget v0, Ldev/flexy/controlcenter/NcLayout;->outerDim:F

    .line 764
    :goto_260
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v1

    .line 765
    if-eqz v1, :cond_279

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_279

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_279

    move v1, v9

    goto :goto_27a

    :cond_279
    move v1, v10

    .line 766
    :goto_27a
    if-eqz v1, :cond_27d

    goto :goto_2d9

    .line 768
    :cond_27d
    if-nez v13, :cond_2b4

    .line 769
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    sget v2, Ldev/flexy/controlcenter/NcLayout;->bandDim:F

    mul-float v2, v2, v27

    mul-float/2addr v2, v12

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 770
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v4, v24

    move/from16 v5, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 771
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    mul-float v0, v0, v27

    mul-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 772
    int-to-float v4, v11

    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move/from16 v5, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_2d9

    .line 776
    :cond_2b4
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 777
    move/from16 v5, p0

    move/from16 v0, v26

    const/4 v1, 0x0

    invoke-virtual {v7, v1, v1, v0, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 779
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const v2, 0x42f4cccc    # 122.399994f

    mul-float/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 780
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 781
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V
    :try_end_2d9
    .catchall {:try_start_1d4 .. :try_end_2d9} :catchall_2da

    .line 783
    :goto_2d9
    return v9

    .line 784
    :catchall_2da
    move-exception v0

    .line 785
    const-string v1, "nc column band"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 786
    return v10

    .line 675
    :cond_2e1
    :goto_2e1
    return v10
.end method

.method private static drawColumnSwitch(Landroid/view/View;Landroid/graphics/Canvas;F)V
    .registers 31

    .line 552
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    :try_start_4
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "bdFull"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 553
    const/4 v8, 0x1

    invoke-virtual {v1, v8}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 554
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 555
    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v2, :cond_51

    .line 556
    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_22

    move v3, v8

    goto :goto_23

    :cond_22
    const/4 v3, 0x0

    .line 557
    :goto_23
    sput-object v2, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 558
    if-eqz v3, :cond_2a

    const-wide/16 v2, 0x0

    goto :goto_2e

    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    :goto_2e
    sput-wide v2, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    .line 559
    invoke-virtual {v1, v0, v10}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 560
    const-string v1, "bdMid"

    const-string v2, "bdSharp"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_3c
    if-ge v2, v9, :cond_51

    aget-object v3, v1, v2

    .line 561
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 562
    invoke-virtual {v3, v8}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 563
    invoke-virtual {v3, v0, v10}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 560
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    .line 566
    :cond_51
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiCard(Landroid/view/View;)V

    .line 567
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiOnly(Landroid/view/View;)V

    .line 568
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-static {v1}, Ldev/flexy/controlcenter/SystemBlur;->dimDrive(F)F

    move-result v1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 569
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 570
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v13

    .line 571
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v3

    .line 572
    if-eqz v3, :cond_89

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v4

    if-eqz v4, :cond_89

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v3

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_89

    move v14, v8

    goto :goto_8a

    :cond_89
    const/4 v14, 0x0

    .line 573
    :goto_8a
    const-string v3, "u"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v15

    .line 574
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->mirror(Landroid/view/View;)[F

    move-result-object v3

    aget v24, v3, v9

    .line 575
    const/high16 v3, 0x42300000    # 44.0f

    mul-float/2addr v3, v15

    .line 576
    int-to-float v5, v1

    add-float v4, v24, v3

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v25

    .line 577
    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 578
    if-nez v3, :cond_a6

    move v10, v2

    goto :goto_b7

    :cond_a6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    sget-wide v18, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    sub-long v10, v16, v18

    long-to-float v1, v10

    const/high16 v10, 0x42f00000    # 120.0f

    div-float/2addr v1, v10

    invoke-static {v12, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    move v10, v1

    .line 579
    :goto_b7
    if-eqz v3, :cond_c0

    cmpg-float v1, v10, v12

    if-gez v1, :cond_c0

    .line 580
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 582
    :cond_c0
    mul-float v1, p2, v6

    .line 583
    const v11, 0x3b449ba6    # 0.003f

    cmpl-float v16, v1, v11

    const/high16 v11, -0x1000000

    const/high16 v26, 0x437f0000    # 255.0f

    if-lez v16, :cond_23b

    if-eqz v3, :cond_23b

    cmpl-float v2, v10, v2

    if-lez v2, :cond_23b

    .line 587
    int-to-float v14, v13

    mul-float v1, v1, v26

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v2, 0x0

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move-object/from16 p2, v3

    move/from16 v3, v16

    move/from16 v19, v4

    move v4, v5

    move/from16 v27, v5

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v6

    .line 588
    new-array v1, v9, [I

    .line 589
    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 590
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 591
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 592
    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    iget v4, v2, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 593
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    const/4 v3, 0x0

    aget v4, v1, v3

    neg-int v3, v4

    int-to-float v3, v3

    aget v1, v1, v8

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 594
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 595
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    move-object/from16 v9, p2

    invoke-virtual {v7, v9, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 596
    const/4 v3, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move/from16 v4, v25

    move v5, v14

    move v12, v6

    move-object/from16 v6, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v6

    .line 597
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_19a

    .line 598
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    if-nez v1, :cond_156

    .line 599
    new-instance v1, Landroid/graphics/RenderNode;

    const-string v2, "ncBandSwitch"

    invoke-direct {v1, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v1, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    .line 601
    :cond_156
    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 602
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v1, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 603
    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v15, v2

    .line 604
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v15, v15, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 606
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_180
    .catchall {:try_start_4 .. :try_end_180} :catchall_2d2

    .line 608
    :try_start_180
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v2, v3}, Landroid/graphics/RecordingCanvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    :try_end_187
    .catchall {:try_start_180 .. :try_end_187} :catchall_193

    .line 610
    :try_start_187
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 611
    nop

    .line 612
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 613
    goto :goto_1a1

    .line 610
    :catchall_193
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->switchNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 611
    throw v0

    .line 614
    :cond_19a
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 616
    :goto_1a1
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 617
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 618
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const v2, 0x4237999a    # 45.9f

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 619
    sget-object v8, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v4, v25

    move v5, v14

    move v9, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 620
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/high16 v21, -0x1000000

    const/16 v22, 0x0

    move-object/from16 v16, v2

    move/from16 v17, v24

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 622
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 623
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v2, v24

    move/from16 v4, v25

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 624
    invoke-virtual {v7, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 625
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    sget v2, Ldev/flexy/controlcenter/NcLayout;->bandDim:F

    mul-float v2, v2, v26

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 626
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v4, v25

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 627
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    sget v2, Ldev/flexy/controlcenter/NcLayout;->outerDim:F

    mul-float v2, v2, v26

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 628
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v2, v25

    move/from16 v4, v27

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 629
    invoke-virtual {v7, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 631
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v10, v1

    if-gez v1, :cond_2d0

    .line 632
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    goto/16 :goto_2d0

    .line 583
    :cond_23b
    move/from16 v19, v4

    move/from16 v27, v5

    .line 634
    if-lez v16, :cond_2d0

    .line 636
    int-to-float v8, v13

    mul-float v1, v1, v26

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move/from16 v3, v25

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v9

    .line 637
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 638
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 639
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    sget v1, Ldev/flexy/controlcenter/NcLayout;->bandDim:F

    mul-float v1, v1, v26

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 640
    sget-object v5, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move/from16 v3, v25

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 641
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/high16 v21, -0x1000000

    const/16 v22, 0x0

    move-object/from16 v16, v1

    move/from16 v17, v24

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 643
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 644
    sget-object v5, Ldev/flexy/controlcenter/NcLayout;->MASK:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v24

    move/from16 v3, v25

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 645
    invoke-virtual {v7, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 646
    if-nez v14, :cond_2d1

    const v0, 0x3b449ba6    # 0.003f

    cmpl-float v0, v6, v0

    if-lez v0, :cond_2d1

    .line 647
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    sget v1, Ldev/flexy/controlcenter/NcLayout;->outerDim:F

    mul-float v1, v1, v26

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 648
    sget-object v5, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v0, p1

    move/from16 v1, v25

    move/from16 v3, v27

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    :try_end_2cf
    .catchall {:try_start_187 .. :try_end_2cf} :catchall_2d2

    goto :goto_2d1

    .line 634
    :cond_2d0
    :goto_2d0
    nop

    .line 653
    :cond_2d1
    :goto_2d1
    goto :goto_2d8

    .line 651
    :catchall_2d2
    move-exception v0

    .line 652
    const-string v1, "nc column switch"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 654
    :goto_2d8
    return-void
.end method

.method private static drawFlat(Landroid/view/View;Landroid/graphics/Canvas;F)V
    .registers 23

    .line 442
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiOnly(Landroid/view/View;)V

    .line 443
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eq v0, v10, :cond_13

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->waiting()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 444
    :cond_13
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 445
    if-eqz v0, :cond_45

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_45

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->active()Z

    move-result v2

    if-nez v2, :cond_45

    .line 446
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 447
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    :cond_3a
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v2

    cmpl-float v2, v2, v9

    if-eqz v2, :cond_45

    .line 450
    invoke-virtual {v0, v9}, Landroid/view/View;->setAlpha(F)V

    .line 456
    :cond_45
    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    :try_start_48
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "shownAt"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 457
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 458
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2

    .line 459
    sget-wide v4, Ldev/flexy/controlcenter/NcLayout;->flatShownAt:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_8a

    .line 460
    sput-wide v2, Ldev/flexy/controlcenter/NcLayout;->flatShownAt:J

    .line 461
    sput-object v12, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 462
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "live"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 463
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 464
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 466
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "capture"

    new-array v3, v13, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 467
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 468
    new-array v2, v13, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    :cond_8a
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "bdFull"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 472
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 473
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 474
    if-eqz v2, :cond_d4

    .line 475
    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_a5

    move v3, v10

    goto :goto_a6

    :cond_a5
    move v3, v13

    .line 476
    :goto_a6
    sput-object v2, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 477
    if-eqz v3, :cond_ad

    const-wide/16 v2, 0x0

    goto :goto_b1

    :cond_ad
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    :goto_b1
    sput-wide v2, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    .line 478
    invoke-virtual {v0, v1, v12}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 479
    const-string v0, "bdMid"

    const-string v2, "bdSharp"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    move v2, v13

    :goto_bf
    if-ge v2, v11, :cond_d4

    aget-object v3, v0, v2

    .line 480
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 481
    invoke-virtual {v3, v10}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 482
    invoke-virtual {v3, v1, v12}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_d1
    .catchall {:try_start_48 .. :try_end_d1} :catchall_d5

    .line 479
    add-int/lit8 v2, v2, 0x1

    goto :goto_bf

    .line 487
    :cond_d4
    goto :goto_db

    .line 485
    :catchall_d5
    move-exception v0

    .line 486
    const-string v2, "nc flat capture"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 488
    :goto_db
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->dimDrive(F)F

    move-result v0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v0, v0, p2

    .line 489
    const v2, 0x3b449ba6    # 0.003f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_f5

    .line 490
    return-void

    .line 492
    :cond_f5
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v15

    .line 493
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v7

    .line 494
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 495
    if-nez v6, :cond_104

    move/from16 v16, v9

    goto :goto_115

    :cond_104
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x42f00000    # 120.0f

    div-float/2addr v2, v3

    invoke-static {v14, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v16, v2

    .line 496
    :goto_115
    if-eqz v6, :cond_11e

    cmpg-float v2, v16, v14

    if-gez v2, :cond_11e

    .line 497
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 499
    :cond_11e
    int-to-float v5, v15

    int-to-float v4, v7

    const/high16 v17, 0x437f0000    # 255.0f

    mul-float v0, v0, v17

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v3, 0x0

    const/16 v18, 0x0

    move-object/from16 v2, p1

    move/from16 v19, v4

    move/from16 v4, v18

    move/from16 v18, v5

    move-object v14, v6

    move/from16 v6, v19

    move v12, v7

    move v7, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v7

    .line 501
    if-eqz v14, :cond_1e5

    cmpl-float v0, v16, v9

    if-lez v0, :cond_1e5

    .line 502
    :try_start_142
    new-array v0, v11, [I

    .line 503
    invoke-virtual {v1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 504
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 505
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 506
    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    iget v4, v2, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 507
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    aget v3, v0, v13

    neg-int v3, v3

    int-to-float v3, v3

    aget v0, v0, v10

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 508
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    mul-float v2, v16, v17

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 509
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_1de

    .line 510
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    if-nez v0, :cond_195

    .line 511
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v2, "ncFlat"

    invoke-direct {v0, v2}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    .line 513
    :cond_195
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    invoke-static {v10, v15}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v0, v13, v13, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 514
    const-string v0, "u"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v0, v1

    .line 515
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v2}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 517
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    invoke-static {v10, v15}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0
    :try_end_1c4
    .catchall {:try_start_142 .. :try_end_1c4} :catchall_21a

    .line 519
    :try_start_1c4
    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    invoke-virtual {v0, v14, v1, v2}, Landroid/graphics/RecordingCanvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    :try_end_1cb
    .catchall {:try_start_1c4 .. :try_end_1cb} :catchall_1d7

    .line 521
    :try_start_1cb
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 522
    nop

    .line 523
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 524
    goto :goto_1e5

    .line 521
    :catchall_1d7
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->flatNode:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 522
    throw v0

    .line 525
    :cond_1de
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->M:Landroid/graphics/Matrix;

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->BAND:Landroid/graphics/Paint;

    invoke-virtual {v8, v14, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 529
    :cond_1e5
    :goto_1e5
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 530
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 531
    const v0, 0x3e3851ec    # 0.18f

    mul-float v16, v16, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v14, v0, v16

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v14, v1

    sub-float v14, v0, v14

    .line 532
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    mul-float v14, v14, v17

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 533
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->DIM:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move/from16 v4, v18

    move/from16 v5, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    :try_end_219
    .catchall {:try_start_1cb .. :try_end_219} :catchall_21a

    goto :goto_220

    .line 534
    :catchall_21a
    move-exception v0

    .line 535
    :try_start_21b
    const-string v1, "nc flat"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_220
    .catchall {:try_start_21b .. :try_end_220} :catchall_225

    .line 537
    :goto_220
    invoke-virtual {v8, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 538
    nop

    .line 539
    return-void

    .line 537
    :catchall_225
    move-exception v0

    invoke-virtual {v8, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 538
    throw v0
.end method

.method private static find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 914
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

    .line 915
    return-object p0

    .line 919
    :cond_19
    goto :goto_1b

    .line 917
    :catchall_1a
    move-exception v0

    .line 920
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 921
    check-cast p0, Landroid/view/ViewGroup;

    .line 922
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 923
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/NcLayout;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 924
    if-eqz v1, :cond_33

    .line 925
    return-object v1

    .line 922
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 929
    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method static flatHere(Landroid/view/View;)Z
    .registers 2

    .line 352
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-nez v0, :cond_e

    if-eqz p0, :cond_e

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static flatUp()Z
    .registers 2

    .line 356
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;

    move-result-object v0

    .line 357
    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->flatHere(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    invoke-static {}, Ldev/flexy/controlcenter/FoldTouch;->ncShown()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    return v1
.end method

.method private static follow(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .line 109
    return-void
.end method

.method static followDone()V
    .registers 2

    .line 187
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NcLayout;->following:Z

    .line 188
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/NcLayout;->followProgress:F

    .line 189
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;

    move-result-object v1

    .line 190
    if-nez v1, :cond_d

    .line 191
    return-void

    .line 193
    :cond_d
    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 196
    new-instance v0, Ldev/flexy/controlcenter/NcLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NcLayout$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    .line 217
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 218
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1106
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1107
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1108
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method private static hideOneUiBackdrop(Landroid/view/View;)V
    .registers 3

    .line 851
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiOnly(Landroid/view/View;)V

    .line 852
    sget p0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_9

    .line 853
    return-void

    .line 857
    :cond_9
    :try_start_9
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object p0

    .line 858
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_36

    .line 859
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 860
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 862
    :cond_2a
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_36

    .line 863
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V
    :try_end_36
    .catchall {:try_start_9 .. :try_end_36} :catchall_37

    .line 868
    :cond_36
    goto :goto_3d

    .line 866
    :catchall_37
    move-exception p0

    .line 867
    const-string v0, "nc column: Control Center"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 869
    :goto_3d
    return-void
.end method

.method private static hideOneUiCard(Landroid/view/View;)V
    .registers 9

    .line 802
    :try_start_0
    const-string v0, "dev.flexy.controlcenter.PopOver"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 803
    const-string v1, "views"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 804
    const-string v2, "manager"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 805
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 806
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 807
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/reflect/Field;

    .line 808
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 809
    if-nez v0, :cond_27

    :goto_26
    goto :goto_2e

    :cond_27
    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    goto :goto_26

    .line 810
    :goto_2e
    if-eqz v1, :cond_a9

    if-nez v3, :cond_34

    goto/16 :goto_a9

    .line 813
    :cond_34
    array-length v0, v1

    const/4 v4, 0x0

    :goto_36
    if-ge v4, v0, :cond_93

    aget-object v5, v1, v4

    .line 814
    if-nez v5, :cond_3d

    .line 815
    goto :goto_90

    .line 817
    :cond_3d
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 818
    instance-of v6, v5, Landroid/view/View;

    if-eqz v6, :cond_90

    .line 819
    check-cast v5, Landroid/view/View;

    .line 820
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_69

    .line 821
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 822
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->VIS:Ljava/util/Map;

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 825
    :cond_69
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_73

    .line 826
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 828
    :cond_73
    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_7f

    .line 829
    invoke-virtual {v5, v7}, Landroid/view/View;->setAlpha(F)V

    .line 831
    :cond_7f
    invoke-virtual {v5}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v6

    .line 832
    if-eqz v6, :cond_8b

    invoke-virtual {v6}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_90

    .line 833
    :cond_8b
    sget-object v6, Ldev/flexy/controlcenter/NcLayout;->NONE:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 813
    :cond_90
    :goto_90
    add-int/lit8 v4, v4, 0x1

    goto :goto_36

    .line 837
    :cond_93
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->watching:Z

    if-nez v0, :cond_a8

    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a8

    .line 838
    sput-boolean v2, Ldev/flexy/controlcenter/NcLayout;->watching:Z

    .line 839
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->RESTORE:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_a8
    .catchall {:try_start_0 .. :try_end_a8} :catchall_aa

    .line 843
    :cond_a8
    goto :goto_b0

    .line 811
    :cond_a9
    :goto_a9
    return-void

    .line 841
    :catchall_aa
    move-exception p0

    .line 842
    const-string v0, "nc column: One UI card"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 844
    :goto_b0
    return-void
.end method

.method static hideOneUiOnly(Landroid/view/View;)V
    .registers 8

    .line 875
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 876
    const-string v1, "sec_qs_new_blur_view"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NcLayout;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 877
    if-eqz v1, :cond_44

    .line 878
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 879
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 880
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->VIS:Ljava/util/Map;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 882
    :cond_2e
    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_3a

    .line 883
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 885
    :cond_3a
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_44

    .line 886
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 891
    :cond_44
    const-string v1, "notification_panel"

    const-string v2, "sec_quick_panel_compose_root"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_4e
    const/4 v4, 0x2

    if-ge v3, v4, :cond_82

    aget-object v4, v1, v3

    .line 892
    invoke-static {v0, v4}, Ldev/flexy/controlcenter/NcLayout;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 893
    if-nez v4, :cond_5b

    const/4 v4, 0x0

    goto :goto_5f

    :cond_5b
    invoke-virtual {v4}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 894
    :goto_5f
    if-eqz v4, :cond_7f

    .line 895
    sget-object v5, Ldev/flexy/controlcenter/NcLayout;->BG:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_76

    .line 896
    sget-object v5, Ldev/flexy/controlcenter/NcLayout;->BG:Ljava/util/Map;

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 898
    :cond_76
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v5

    if-eqz v5, :cond_7f

    .line 899
    invoke-virtual {v4, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 891
    :cond_7f
    add-int/lit8 v3, v3, 0x1

    goto :goto_4e

    .line 903
    :cond_82
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->watching:Z

    if-nez v0, :cond_a0

    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_96

    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->BG:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a0

    .line 904
    :cond_96
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NcLayout;->watching:Z

    .line 905
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->RESTORE:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_a0
    .catchall {:try_start_0 .. :try_end_a0} :catchall_a1

    .line 909
    :cond_a0
    goto :goto_a7

    .line 907
    :catchall_a1
    move-exception p0

    .line 908
    const-string v0, "nc column: One UI backdrop"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 910
    :goto_a7
    return-void
.end method

.method static holdCcDim()Z
    .registers 4

    .line 86
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 87
    if-eqz v0, :cond_12

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 88
    move-object v1, v0

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->follow(Ldev/flexy/controlcenter/CCView;)V

    .line 90
    :cond_12
    sget-boolean v1, Ldev/flexy/controlcenter/NcLayout;->column:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_38

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->columnHere(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_38

    .line 93
    :cond_1e
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_28

    .line 94
    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->hideOneUiOnly(Landroid/view/View;)V

    .line 96
    :cond_28
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_37

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const v1, 0x3f7d70a4    # 0.99f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_37

    const/4 v2, 0x1

    :cond_37
    return v2

    .line 91
    :cond_38
    :goto_38
    return v2
.end method

.method static keepFlat(Landroid/view/View;)V
    .registers 3

    .line 426
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "shownAt"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 427
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 428
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/NcLayout;->flatShownAt:J
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 431
    goto :goto_16

    .line 429
    :catchall_15
    move-exception p0

    .line 432
    :goto_16
    return-void
.end method

.method static synthetic lambda$followDone$0(Landroid/view/View;)V
    .registers 8

    .line 198
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "show"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 199
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 202
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 203
    sget-wide v3, Ldev/flexy/controlcenter/NcLayout;->bandAt:J

    .line 205
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "shown"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 206
    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 207
    const/4 v6, 0x0

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 208
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v1, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    if-eqz v2, :cond_46

    sget-object p0, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    if-nez p0, :cond_46

    .line 210
    sput-object v2, Ldev/flexy/controlcenter/NcLayout;->band:Landroid/graphics/Bitmap;

    .line 211
    sput-wide v3, Ldev/flexy/controlcenter/NcLayout;->bandAt:J
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_47

    .line 215
    :cond_46
    goto :goto_4d

    .line 213
    :catchall_47
    move-exception p0

    .line 214
    const-string v0, "nc column follow done"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 216
    :goto_4d
    return-void
.end method

.method static synthetic lambda$relayout$0(Landroid/view/View;)V
    .registers 3

    .line 1091
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "laidOut"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1092
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1093
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 1094
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 1097
    goto :goto_1c

    .line 1095
    :catchall_16
    move-exception p0

    .line 1096
    const-string v0, "nc column relayout"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1098
    :goto_1c
    return-void
.end method

.method static mirror(Landroid/view/View;)[F
    .registers 12

    .line 277
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 279
    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    :try_start_9
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v5

    .line 280
    if-eqz v5, :cond_5c

    invoke-virtual {v5}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_5c

    invoke-virtual {v5}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v6

    if-lez v6, :cond_5c

    .line 281
    new-array v6, v4, [I

    .line 282
    new-array v7, v4, [I

    .line 283
    invoke-virtual {v5, v6}, Ldev/flexy/controlcenter/CCView;->getLocationOnScreen([I)V

    .line 284
    invoke-virtual {p0, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 285
    aget v6, v6, v3

    aget v7, v7, v3

    sub-int/2addr v6, v7

    int-to-float v6, v6

    .line 286
    invoke-virtual {v5}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v7

    add-float/2addr v7, v6

    .line 287
    invoke-virtual {v5}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v8

    add-float/2addr v8, v6

    .line 288
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    const-string v10, "frameX"

    invoke-virtual {v9, v10}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v9

    .line 289
    invoke-virtual {v9, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 290
    invoke-virtual {v9, v5}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v5

    add-float/2addr v6, v5

    .line 291
    cmpl-float v5, v8, v7

    if-lez v5, :cond_5c

    .line 292
    sub-float v5, v0, v8

    sub-float v7, v0, v7

    sub-float/2addr v0, v6

    new-array v6, v1, [F

    aput v5, v6, v3

    aput v7, v6, v2

    aput v0, v6, v4
    :try_end_5b
    .catchall {:try_start_9 .. :try_end_5b} :catchall_5d

    return-object v6

    .line 297
    :cond_5c
    goto :goto_5e

    .line 295
    :catchall_5d
    move-exception v0

    .line 298
    :goto_5e
    nop

    .line 300
    :try_start_5f
    const-string v0, "u"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0
    :try_end_65
    .catchall {:try_start_5f .. :try_end_65} :catchall_66

    .line 303
    goto :goto_69

    .line 301
    :catchall_66
    move-exception p0

    const/high16 p0, 0x3f800000    # 1.0f

    .line 304
    :goto_69
    const v0, 0x42503334    # 52.050003f

    mul-float/2addr v0, p0

    .line 305
    const v5, 0x439f5852    # 318.69f

    mul-float/2addr v5, p0

    add-float/2addr v5, v0

    const v6, 0x43cbf333    # 407.9f

    mul-float/2addr p0, v6

    new-array v1, v1, [F

    aput v0, v1, v3

    aput v5, v1, v2

    aput p0, v1, v4

    return-object v1
.end method

.method private static nc()Landroid/view/View;
    .registers 3

    .line 1051
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "dev.flexy.controlcenter.NotifCenter"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "self"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1052
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1053
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1054
    if-nez v1, :cond_18

    goto :goto_21

    :cond_18
    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    move-object v0, v1

    :goto_21
    return-object v0

    .line 1055
    :catchall_22
    move-exception v1

    .line 1056
    return-object v0
.end method

.method static onShow(Landroid/view/View;)V
    .registers 6

    .line 391
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_34

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_34

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-ne v0, v1, :cond_34

    .line 392
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 393
    if-eqz v0, :cond_34

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_34

    .line 394
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 395
    sget-object v2, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    :cond_30
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 401
    :cond_34
    :try_start_34
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 402
    const-string v2, "cc_nc_outer"

    const v3, 0x3ee66666    # 0.45f

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v2

    sput v2, Ldev/flexy/controlcenter/NcLayout;->outerDim:F

    .line 403
    const-string v2, "cc_nc_band"

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/NcLayout;->bandDim:F
    :try_end_4f
    .catchall {:try_start_34 .. :try_end_4f} :catchall_50

    .line 406
    goto :goto_51

    .line 404
    :catchall_50
    move-exception v0

    .line 407
    :goto_51
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eqz v0, :cond_79

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_5c

    goto :goto_79

    .line 411
    :cond_5c
    :try_start_5c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "capture"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 412
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 413
    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_71
    .catchall {:try_start_5c .. :try_end_71} :catchall_72

    .line 416
    goto :goto_78

    .line 414
    :catchall_72
    move-exception p0

    .line 415
    const-string v0, "nc column capture"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 417
    :goto_78
    return-void

    .line 408
    :cond_79
    :goto_79
    return-void
.end method

.method static onSplit(I)V
    .registers 3

    .line 223
    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->onSplit(I)V

    .line 224
    if-nez p0, :cond_8

    .line 225
    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->replayOpen()V

    .line 227
    :cond_8
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4b

    sget-boolean p0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-nez p0, :cond_10

    goto :goto_4b

    .line 230
    :cond_10
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;

    move-result-object p0

    .line 231
    if-eqz p0, :cond_4a

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_4a

    .line 234
    :cond_1d
    sget-boolean p0, Ldev/flexy/controlcenter/NcLayout;->following:Z

    if-eqz p0, :cond_24

    .line 235
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->followDone()V

    .line 237
    :cond_24
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object p0

    .line 238
    if-eqz p0, :cond_49

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_49

    .line 239
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 240
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    :cond_45
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    .line 244
    :cond_49
    return-void

    .line 232
    :cond_4a
    :goto_4a
    return-void

    .line 228
    :cond_4b
    :goto_4b
    return-void
.end method

.method static outside()Z
    .registers 1

    .line 1079
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->outside:Z

    return v0
.end method

.method static pack(Landroid/content/SharedPreferences;)I
    .registers 3

    .line 25
    const-string v0, "nc_column"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_b

    const/high16 v1, 0x10000

    :cond_b
    return v1
.end method

.method static place(Landroid/view/View;)V
    .registers 7

    .line 310
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 311
    return-void

    .line 314
    :cond_7
    :try_start_7
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->mirror(Landroid/view/View;)[F

    move-result-object v0

    .line 315
    const-string v1, "cw"

    const/4 v2, 0x1

    aget v3, v0, v2

    const/4 v4, 0x0

    aget v5, v0, v4

    sub-float/2addr v3, v5

    invoke-static {p0, v1, v3}, Ldev/flexy/controlcenter/NcLayout;->set(Ljava/lang/Object;Ljava/lang/String;F)V

    .line 316
    const-string v1, "left"

    aget v3, v0, v4

    invoke-static {p0, v1, v3}, Ldev/flexy/controlcenter/NcLayout;->set(Ljava/lang/Object;Ljava/lang/String;F)V

    .line 317
    const-string v1, "right"

    aget v0, v0, v2

    invoke-static {p0, v1, v0}, Ldev/flexy/controlcenter/NcLayout;->set(Ljava/lang/Object;Ljava/lang/String;F)V
    :try_end_25
    .catchall {:try_start_7 .. :try_end_25} :catchall_26

    .line 320
    goto :goto_2c

    .line 318
    :catchall_26
    move-exception p0

    .line 319
    const-string v0, "nc column"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 321
    :goto_2c
    return-void
.end method

.method static probe(Landroid/view/View;FFILjava/lang/StringBuilder;Landroid/view/View;)V
    .registers 15

    .line 1012
    const-string v0, ""

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_9

    .line 1013
    return-void

    .line 1015
    :cond_9
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1016
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1017
    const/4 v2, 0x0

    aget v3, v1, v2

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-ltz v3, :cond_130

    const/4 v3, 0x1

    aget v4, v1, v3

    int-to-float v4, v4

    cmpg-float v4, p2, v4

    if-ltz v4, :cond_130

    aget v4, v1, v2

    int-to-float v4, v4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3c23d70a    # 0.01f

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    cmpl-float v4, p1, v4

    if-gez v4, :cond_130

    aget v4, v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_46

    goto/16 :goto_130

    .line 1020
    :cond_46
    nop

    .line 1022
    :try_start_47
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v4

    if-lez v4, :cond_5a

    .line 1023
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4
    :try_end_59
    .catchall {:try_start_47 .. :try_end_59} :catchall_5c

    goto :goto_5b

    .line 1022
    :cond_5a
    move-object v4, v0

    .line 1027
    :goto_5b
    goto :goto_5e

    .line 1025
    :catchall_5c
    move-exception v4

    move-object v4, v0

    .line 1028
    :goto_5e
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 1029
    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1030
    const-string v6, " a="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " z="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Landroid/view/View;->getZ()F

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1031
    const-string v6, " bg="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v5, :cond_a7

    const-string v5, "-"

    goto :goto_af

    :cond_a7
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    :goto_af
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1032
    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x78

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v5, v1, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x2c

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v1, v1, v3

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1033
    if-ne p0, p5, :cond_eb

    const-string v0, " <NC>"

    :cond_eb
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1034
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_115

    const/16 v0, 0xe

    if-ge p3, v0, :cond_115

    .line 1035
    check-cast p0, Landroid/view/ViewGroup;

    .line 1036
    nop

    :goto_ff
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_115

    .line 1037
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v6, p3, 0x1

    move v4, p1

    move v5, p2

    move-object v7, p4

    move-object v8, p5

    invoke-static/range {v3 .. v8}, Ldev/flexy/controlcenter/NcLayout;->probe(Landroid/view/View;FFILjava/lang/StringBuilder;Landroid/view/View;)V

    .line 1036
    add-int/lit8 v2, v2, 0x1

    goto :goto_ff

    .line 1040
    :cond_115
    if-nez p3, :cond_12f

    .line 1042
    :try_start_117
    invoke-virtual {p5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "cc_probe"

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_128
    .catchall {:try_start_117 .. :try_end_128} :catchall_129

    .line 1045
    goto :goto_12f

    .line 1043
    :catchall_129
    move-exception p0

    .line 1044
    const-string p1, "probe"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1047
    :cond_12f
    :goto_12f
    return-void

    .line 1018
    :cond_130
    :goto_130
    return-void
.end method

.method private static relayout()V
    .registers 2

    .line 1084
    :try_start_0
    const-string v0, "dev.flexy.controlcenter.NotifCenter"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "self"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1085
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1086
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1087
    if-nez v0, :cond_18

    :goto_17
    goto :goto_22

    :cond_18
    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    goto :goto_17

    .line 1088
    :goto_22
    if-eqz v1, :cond_2c

    .line 1089
    new-instance v0, Ldev/flexy/controlcenter/NcLayout$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/NcLayout$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    .line 1102
    :cond_2c
    goto :goto_2e

    .line 1100
    :catchall_2d
    move-exception v0

    .line 1103
    :goto_2e
    return-void
.end method

.method private static restore()V
    .registers 6

    .line 966
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreCc()V

    .line 967
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NcLayout;->watching:Z

    .line 968
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 969
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 970
    if-eqz v2, :cond_5e

    .line 971
    sget-object v3, Ldev/flexy/controlcenter/NcLayout;->VIS:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 972
    if-eqz v3, :cond_41

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_41

    .line 973
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 975
    :cond_41
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 976
    invoke-virtual {v2}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 977
    if-eqz v1, :cond_5e

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 978
    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 981
    :cond_5e
    goto :goto_15

    .line 982
    :cond_5f
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->HIDDEN:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 983
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->VIS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 984
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->BG:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_78
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 985
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_9d

    .line 986
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 988
    :cond_9d
    goto :goto_78

    .line 989
    :cond_9e
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->BG:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 991
    return-void
.end method

.method private static restoreCc()V
    .registers 3

    .line 938
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 939
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_34

    .line 940
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 942
    :cond_34
    goto :goto_f

    .line 943
    :cond_35
    sget-object v0, Ldev/flexy/controlcenter/NcLayout;->CC_ALPHA:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 944
    return-void
.end method

.method static restoreNow()V
    .registers 0

    .line 934
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreCc()V

    .line 935
    return-void
.end method

.method static scrimAlpha(I)I
    .registers 3

    .line 249
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eqz v0, :cond_14

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_14

    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->columnHere(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x0

    :cond_14
    return p0
.end method

.method private static set(Ljava/lang/Object;Ljava/lang/String;F)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1112
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 1113
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1114
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 1115
    return-void
.end method

.method static shadeOpen()Z
    .registers 2

    .line 340
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    if-gtz v0, :cond_9

    .line 341
    return v1

    .line 343
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;

    move-result-object v0

    .line 346
    if-eqz v0, :cond_16

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v1, 0x1

    :cond_16
    return v1
.end method

.method static tintArgs([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 4

    .line 363
    if-eqz p0, :cond_2e

    array-length v0, p0

    if-eqz v0, :cond_2e

    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->shadeOpen()Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x0

    aget-object v1, p0, v0

    instance-of v1, v1, [Ljava/lang/Float;

    if-nez v1, :cond_13

    goto :goto_2e

    .line 366
    :cond_13
    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    .line 367
    aget-object p0, p0, v0

    check-cast p0, [Ljava/lang/Float;

    invoke-virtual {p0}, [Ljava/lang/Float;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Float;

    .line 368
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p0, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 369
    aput-object p0, v1, v0

    .line 370
    return-object v1

    .line 364
    :cond_2e
    :goto_2e
    return-object p0
.end method

.method static touch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 6

    .line 1062
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_7

    .line 1063
    return-void

    .line 1065
    :cond_7
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NcLayout;->outside:Z

    .line 1066
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_11

    .line 1067
    return-void

    .line 1070
    :cond_11
    :try_start_11
    const-string v1, "u"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    .line 1071
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 1072
    const-string v2, "left"

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v1, v3

    sub-float/2addr v2, v1

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_37

    const-string v2, "right"

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/NcLayout;->get(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0

    add-float/2addr p0, v1

    cmpl-float p0, p1, p0

    if-lez p0, :cond_35

    goto :goto_37

    :cond_35
    move p0, v0

    goto :goto_38

    :cond_37
    :goto_37
    const/4 p0, 0x1

    :goto_38
    sput-boolean p0, Ldev/flexy/controlcenter/NcLayout;->outside:Z
    :try_end_3a
    .catchall {:try_start_11 .. :try_end_3a} :catchall_3b

    .line 1075
    goto :goto_3e

    .line 1073
    :catchall_3b
    move-exception p0

    .line 1074
    sput-boolean v0, Ldev/flexy/controlcenter/NcLayout;->outside:Z

    .line 1076
    :goto_3e
    return-void
.end method

.method static unit(Landroid/view/View;F)F
    .registers 5

    .line 259
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 260
    return p1

    .line 263
    :cond_7
    :try_start_7
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 264
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1b

    .line 265
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    return p0

    .line 267
    :cond_1b
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 268
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 269
    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr p0, v0

    const v0, 0x439f5852    # 318.69f

    div-float/2addr p0, v0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0
    :try_end_3c
    .catchall {:try_start_7 .. :try_end_3c} :catchall_3d

    return p0

    .line 270
    :catchall_3d
    move-exception p0

    .line 271
    return p1
.end method

.method static unpack(I)V
    .registers 2

    .line 29
    const/high16 v0, 0x10000

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    .line 30
    :goto_8
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    if-eq p0, v0, :cond_11

    .line 31
    sput-boolean p0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    .line 32
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->relayout()V

    .line 34
    :cond_11
    return-void
.end method

.method static up()Z
    .registers 3

    .line 325
    sget-boolean v0, Ldev/flexy/controlcenter/NcLayout;->column:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1f

    invoke-static {}, Ldev/flexy/controlcenter/FoldTouch;->ncShown()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_1f

    .line 328
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->nc()Landroid/view/View;

    move-result-object v0

    .line 329
    if-eqz v0, :cond_1e

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->active(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1e

    move v1, v2

    :cond_1e
    return v1

    .line 326
    :cond_1f
    :goto_1f
    return v1
.end method

.method static windowBlur(F)F
    .registers 2

    .line 334
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->shadeOpen()Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p0, 0x0

    :cond_7
    return p0
.end method
