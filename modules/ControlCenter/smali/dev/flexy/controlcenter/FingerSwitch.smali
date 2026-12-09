.class final Ldev/flexy/controlcenter/FingerSwitch;
.super Ljava/lang/Object;
.source "FingerSwitch.java"


# static fields
.field private static final HALF:F = 0.5f

.field private static final NC_END:F = 1100.0f

.field static final NONE:I = 0x0

.field private static final OUT_SPAN:F = 450.0f

.field private static final RT:[J

.field private static final RX:[F

.field static final SPAN:F = 700.0f

.field private static final TICK:Landroid/view/Choreographer$FrameCallback;

.field static final TO_NC:I = 0x2

.field static final TO_QS:I = 0x1

.field private static final TRAVEL:F = 0.42f

.field private static commit:Z

.field private static dir:I

.field private static fCatchUp:Ljava/lang/reflect/Field;

.field private static fExp:Ljava/lang/reflect/Field;

.field private static fLast:Ljava/lang/reflect/Field;

.field private static fOpenShow:Ljava/lang/reflect/Field;

.field private static fProg:Ljava/lang/reflect/Field;

.field private static fProgV:Ljava/lang/reflect/Field;

.field private static fPullNew:Ljava/lang/reflect/Field;

.field private static fSegAt:Ljava/lang/reflect/Field;

.field private static fShown:Ljava/lang/reflect/Field;

.field private static fT:Ljava/lang/reflect/Field;

.field private static keepNc:Z

.field private static lastMs:J

.field private static mShow:Ljava/lang/reflect/Method;

.field private static p:F

.field private static rate:F

.field private static samples:I

.field private static sign:F

.field private static startX:F

.field private static tracking:Z

.field private static travel:F

.field private static waitSince:J

.field private static waitSplit:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 45
    const/16 v0, 0x8

    new-array v1, v0, [F

    sput-object v1, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    .line 46
    new-array v0, v0, [J

    sput-object v0, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    .line 161
    new-instance v0, Ldev/flexy/controlcenter/FingerSwitch$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/FingerSwitch$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FingerSwitch;->TICK:Landroid/view/Choreographer$FrameCallback;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method private static above(Landroid/view/View;)V
    .registers 5

    .line 457
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 458
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_9

    .line 459
    return-void

    .line 461
    :cond_9
    check-cast v0, Landroid/view/ViewGroup;

    .line 462
    nop

    .line 463
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_e
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_25

    .line 464
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 465
    if-eq v3, p0, :cond_22

    .line 466
    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 463
    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 469
    :cond_25
    invoke-virtual {p0}, Landroid/view/View;->getZ()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_3d

    .line 470
    invoke-virtual {p0}, Landroid/view/View;->getTranslationZ()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getZ()F

    move-result v2

    sub-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationZ(F)V

    .line 472
    :cond_3d
    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .line 19
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    return v0
.end method

.method static synthetic access$100()J
    .registers 2

    .line 19
    sget-wide v0, Ldev/flexy/controlcenter/FingerSwitch;->lastMs:J

    return-wide v0
.end method

.method static synthetic access$1000()V
    .registers 0

    .line 19
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->finish()V

    return-void
.end method

.method static synthetic access$102(J)J
    .registers 2

    .line 19
    sput-wide p0, Ldev/flexy/controlcenter/FingerSwitch;->lastMs:J

    return-wide p0
.end method

.method static synthetic access$1100()V
    .registers 0

    .line 19
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->frame()V

    return-void
.end method

.method static synthetic access$200()Z
    .registers 1

    .line 19
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    return v0
.end method

.method static synthetic access$300()J
    .registers 2

    .line 19
    sget-wide v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSince:J

    return-wide v0
.end method

.method static synthetic access$400()V
    .registers 0

    .line 19
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->done()V

    return-void
.end method

.method static synthetic access$500()Z
    .registers 1

    .line 19
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z

    return v0
.end method

.method static synthetic access$600()F
    .registers 1

    .line 19
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    return v0
.end method

.method static synthetic access$602(F)F
    .registers 1

    .line 19
    sput p0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    return p0
.end method

.method static synthetic access$700()Z
    .registers 1

    .line 19
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->commit:Z

    return v0
.end method

.method static synthetic access$800()F
    .registers 1

    .line 19
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->rate:F

    return v0
.end method

.method static synthetic access$900(F)F
    .registers 1

    .line 19
    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->clamp(F)F

    move-result p0

    return p0
.end method

.method static active()Z
    .registers 1

    .line 58
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static band(F)F
    .registers 3

    .line 365
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    if-eqz v0, :cond_18

    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->columnHere(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_18

    .line 370
    :cond_f
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->ncBackdrop()F

    move-result v1

    sub-float/2addr v0, v1

    mul-float/2addr p0, v0

    return p0

    .line 367
    :cond_18
    :goto_18
    return p0
.end method

.method private static begin(ILandroid/view/View;Landroid/view/MotionEvent;F)V
    .registers 5

    .line 115
    sput p0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    .line 116
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z

    .line 117
    const/4 p0, 0x0

    sput-boolean p0, Ldev/flexy/controlcenter/FingerSwitch;->commit:Z

    .line 118
    sput-boolean p0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    .line 119
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    .line 120
    cmpl-float v0, p3, v0

    if-ltz v0, :cond_14

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_16

    :cond_14
    const/high16 v0, -0x40800000    # -1.0f

    :goto_16
    sput v0, Ldev/flexy/controlcenter/FingerSwitch;->sign:F

    .line 121
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    sub-float/2addr v0, p3

    sput v0, Ldev/flexy/controlcenter/FingerSwitch;->startX:F

    .line 122
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const p3, 0x3ed70a3d    # 0.42f

    mul-float/2addr p1, p3

    const/high16 p3, 0x43480000    # 200.0f

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sput p1, Ldev/flexy/controlcenter/FingerSwitch;->travel:F

    .line 123
    sput p0, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    .line 124
    invoke-static {p2}, Ldev/flexy/controlcenter/FingerSwitch;->sample(Landroid/view/MotionEvent;)V

    .line 125
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Ldev/flexy/controlcenter/FingerSwitch;->lastMs:J

    .line 126
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p0

    sget-object p1, Ldev/flexy/controlcenter/FingerSwitch;->TICK:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {p0, p1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 127
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p0

    sget-object p1, Ldev/flexy/controlcenter/FingerSwitch;->TICK:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {p0, p1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 128
    return-void
.end method

.method static cardsOnly()Z
    .registers 1

    .line 65
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    if-eqz v0, :cond_a

    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method static ccStatus(F)F
    .registers 3

    .line 345
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    .line 346
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->inShare()F

    move-result v0

    mul-float/2addr p0, v0

    return p0

    .line 348
    :cond_b
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    .line 349
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->outShare()F

    move-result v0

    mul-float/2addr p0, v0

    return p0

    .line 351
    :cond_16
    return p0
.end method

.method static ccTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 134
    sget p0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_f

    sget-boolean p0, Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z

    if-nez p0, :cond_a

    goto :goto_f

    .line 137
    :cond_a
    invoke-static {p1}, Ldev/flexy/controlcenter/FingerSwitch;->touch(Landroid/view/MotionEvent;)V

    .line 138
    const/4 p0, 0x1

    return p0

    .line 135
    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0
.end method

.method private static clamp(F)F
    .registers 3

    .line 486
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method private static done()V
    .registers 1

    .line 247
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    .line 248
    sput-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z

    .line 249
    sput-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    .line 250
    sput-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 251
    invoke-static {}, Ldev/flexy/controlcenter/RowDrop;->endScrub()V

    .line 252
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 253
    if-eqz v0, :cond_15

    .line 254
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 256
    :cond_15
    return-void
.end method

.method private static finish()V
    .registers 4

    .line 215
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->nc()Landroid/view/View;

    move-result-object v0

    .line 217
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_19

    sget-boolean v1, Ldev/flexy/controlcenter/FingerSwitch;->commit:Z

    if-eqz v1, :cond_19

    .line 218
    sput-boolean v2, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 219
    if-eqz v0, :cond_15

    .line 220
    invoke-static {v0, v2}, Ldev/flexy/controlcenter/FingerSwitch;->showNc(Landroid/view/View;Z)V

    .line 222
    :cond_15
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->done()V

    goto :goto_4f

    .line 223
    :cond_19
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    if-ne v1, v3, :cond_33

    .line 225
    sput-boolean v2, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 226
    if-eqz v0, :cond_27

    .line 227
    const v1, 0x44898000    # 1100.0f

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FingerSwitch;->ncTime(Landroid/view/View;F)V

    .line 229
    :cond_27
    sput-boolean v3, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    .line 230
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSince:J

    .line 231
    invoke-static {v3}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    goto :goto_4f

    .line 232
    :cond_33
    sget-boolean v1, Ldev/flexy/controlcenter/FingerSwitch;->commit:Z

    if-eqz v1, :cond_45

    .line 233
    sput-boolean v2, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 234
    sput-boolean v3, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    .line 235
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSince:J

    .line 236
    invoke-static {v3}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    goto :goto_4f

    .line 238
    :cond_45
    sput-boolean v2, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 239
    if-eqz v0, :cond_4c

    .line 240
    invoke-static {v0, v2}, Ldev/flexy/controlcenter/FingerSwitch;->showNc(Landroid/view/View;Z)V

    .line 242
    :cond_4c
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->done()V

    .line 244
    :goto_4f
    return-void
.end method

.method static forceCcOpen(Landroid/view/View;)V
    .registers 10

    .line 313
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fProg:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    if-nez v0, :cond_60

    .line 314
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 315
    const-string v2, "prog"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fProg:Ljava/lang/reflect/Field;

    .line 316
    const-string v2, "progV"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fProgV:Ljava/lang/reflect/Field;

    .line 317
    const-string v2, "segAt"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fSegAt:Ljava/lang/reflect/Field;

    .line 318
    const-string v2, "pullNew"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fPullNew:Ljava/lang/reflect/Field;

    .line 319
    const-string v2, "catchUp"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fCatchUp:Ljava/lang/reflect/Field;

    .line 320
    const-string v2, "openShowNs"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fOpenShow:Ljava/lang/reflect/Field;

    .line 321
    const-string v2, "expansion"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fExp:Ljava/lang/reflect/Field;

    .line 322
    sget-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fProg:Ljava/lang/reflect/Field;

    sget-object v3, Ldev/flexy/controlcenter/FingerSwitch;->fProgV:Ljava/lang/reflect/Field;

    sget-object v4, Ldev/flexy/controlcenter/FingerSwitch;->fSegAt:Ljava/lang/reflect/Field;

    sget-object v5, Ldev/flexy/controlcenter/FingerSwitch;->fPullNew:Ljava/lang/reflect/Field;

    sget-object v6, Ldev/flexy/controlcenter/FingerSwitch;->fCatchUp:Ljava/lang/reflect/Field;

    sget-object v7, Ldev/flexy/controlcenter/FingerSwitch;->fOpenShow:Ljava/lang/reflect/Field;

    sget-object v8, Ldev/flexy/controlcenter/FingerSwitch;->fExp:Ljava/lang/reflect/Field;

    filled-new-array/range {v2 .. v8}, [Ljava/lang/reflect/Field;

    move-result-object v0

    move v2, v1

    :goto_54
    const/4 v3, 0x7

    if-ge v2, v3, :cond_60

    aget-object v3, v0, v2

    .line 323
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 322
    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    .line 326
    :cond_60
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fExp:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    .line 327
    const v2, 0x3f7d70a4    # 0.99f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_6e

    .line 328
    return-void

    .line 330
    :cond_6e
    sget-object v2, Ldev/flexy/controlcenter/FingerSwitch;->fProg:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 331
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fProgV:Ljava/lang/reflect/Field;

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 332
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fSegAt:Ljava/lang/reflect/Field;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, p0, v2, v3}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 333
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fPullNew:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 334
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fCatchUp:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 335
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fOpenShow:Ljava/lang/reflect/Field;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, p0, v1, v2}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V
    :try_end_91
    .catchall {:try_start_0 .. :try_end_91} :catchall_92

    .line 338
    goto :goto_93

    .line 336
    :catchall_92
    move-exception p0

    .line 339
    :goto_93
    return-void
.end method

.method private static frame()V
    .registers 5

    .line 194
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    div-float/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v2, 0x442f0000    # 700.0f

    mul-float/2addr v0, v2

    .line 195
    sget v2, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    div-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x43e10000    # 450.0f

    mul-float/2addr v1, v2

    .line 196
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->nc()Landroid/view/View;

    move-result-object v2

    .line 197
    sget v3, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_31

    .line 198
    invoke-static {v0}, Ldev/flexy/controlcenter/RowDrop;->scrub(F)V

    .line 199
    if-eqz v2, :cond_42

    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    if-eqz v0, :cond_42

    .line 200
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/FingerSwitch;->ncTime(Landroid/view/View;F)V

    goto :goto_42

    .line 202
    :cond_31
    sget v3, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_42

    .line 203
    invoke-static {v1}, Ldev/flexy/controlcenter/RowDrop;->scrub(F)V

    .line 204
    if-eqz v2, :cond_42

    sget-boolean v1, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    if-eqz v1, :cond_42

    .line 205
    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FingerSwitch;->ncTime(Landroid/view/View;F)V

    .line 208
    :cond_42
    :goto_42
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 209
    if-eqz v0, :cond_4b

    .line 210
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 212
    :cond_4b
    return-void
.end method

.method private static inShare()F
    .registers 2

    .line 355
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/FingerSwitch;->clamp(F)F

    move-result v0

    return v0
.end method

.method private static nc()Landroid/view/View;
    .registers 3

    .line 476
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "dev.flexy.controlcenter.NotifCenter"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "self"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 477
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 478
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 479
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

    .line 480
    :catchall_22
    move-exception v1

    .line 481
    return-object v0
.end method

.method static ncBackdrop()F
    .registers 3

    .line 375
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    if-ne v0, v1, :cond_10

    .line 376
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    if-eqz v0, :cond_c

    goto :goto_f

    :cond_c
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    sub-float/2addr v2, v0

    :goto_f
    return v2

    .line 378
    :cond_10
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1d

    .line 379
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    if-eqz v0, :cond_1a

    goto :goto_1c

    :cond_1a
    sget v2, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    :goto_1c
    return v2

    .line 381
    :cond_1d
    return v2
.end method

.method private static ncFields(Landroid/view/View;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 413
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fT:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_5

    .line 414
    return-void

    .line 416
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 417
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fT:Ljava/lang/reflect/Field;

    .line 418
    const-string v0, "lastFrame"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fLast:Ljava/lang/reflect/Field;

    .line 419
    const-string v0, "shown"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fShown:Ljava/lang/reflect/Field;

    .line 420
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "show"

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/FingerSwitch;->mShow:Ljava/lang/reflect/Method;

    .line 421
    const/4 p0, 0x4

    new-array v0, p0, [Ljava/lang/reflect/AccessibleObject;

    sget-object v1, Ldev/flexy/controlcenter/FingerSwitch;->fT:Ljava/lang/reflect/Field;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Ldev/flexy/controlcenter/FingerSwitch;->fLast:Ljava/lang/reflect/Field;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    sget-object v4, Ldev/flexy/controlcenter/FingerSwitch;->fShown:Ljava/lang/reflect/Field;

    aput-object v4, v0, v1

    const/4 v1, 0x3

    sget-object v4, Ldev/flexy/controlcenter/FingerSwitch;->mShow:Ljava/lang/reflect/Method;

    aput-object v4, v0, v1

    :goto_48
    if-ge v2, p0, :cond_52

    aget-object v1, v0, v2

    .line 422
    invoke-virtual {v1, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 421
    add-int/lit8 v2, v2, 0x1

    goto :goto_48

    .line 424
    :cond_52
    return-void
.end method

.method static ncStatus()F
    .registers 2

    .line 386
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 387
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->outShare()F

    move-result v0

    return v0

    .line 389
    :cond_a
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_14

    .line 390
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->inShare()F

    move-result v0

    return v0

    .line 392
    :cond_14
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private static ncTime(Landroid/view/View;F)V
    .registers 4

    .line 441
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->ncFields(Landroid/view/View;)V

    .line 442
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fShown:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 443
    const/4 v0, 0x1

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FingerSwitch;->showNc(Landroid/view/View;Z)V

    .line 445
    :cond_f
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fT:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 446
    sget-object p1, Ldev/flexy/controlcenter/FingerSwitch;->fLast:Ljava/lang/reflect/Field;

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p0, v0, v1}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V

    .line 447
    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->above(Landroid/view/View;)V

    .line 448
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    .line 451
    goto :goto_28

    .line 449
    :catchall_22
    move-exception p0

    .line 450
    const-string p1, "finger switch nc time"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 452
    :goto_28
    return-void
.end method

.method static ncUpdate()Z
    .registers 2

    .line 399
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    if-nez v0, :cond_6

    .line 400
    const/4 v0, 0x0

    return v0

    .line 402
    :cond_6
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->nc()Landroid/view/View;

    move-result-object v0

    .line 403
    const/4 v1, 0x1

    if-eqz v0, :cond_10

    .line 404
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FingerSwitch;->showNc(Landroid/view/View;Z)V

    .line 406
    :cond_10
    return v1
.end method

.method static onSplit(I)V
    .registers 4

    .line 260
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    if-eqz v0, :cond_3f

    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    if-eqz v0, :cond_3f

    const/4 v0, 0x1

    if-eq p0, v0, :cond_c

    goto :goto_3f

    .line 263
    :cond_c
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->nc()Landroid/view/View;

    move-result-object p0

    .line 264
    if-eqz p0, :cond_3b

    .line 266
    :try_start_12
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2e

    .line 269
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "shown"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 270
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 271
    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    .line 272
    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FingerSwitch;->showNc(Landroid/view/View;Z)V

    .line 273
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->keepFlat(Landroid/view/View;)V

    .line 275
    :cond_2e
    const v0, 0x44898000    # 1100.0f

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FingerSwitch;->ncTime(Landroid/view/View;F)V
    :try_end_34
    .catchall {:try_start_12 .. :try_end_34} :catchall_35

    .line 278
    goto :goto_3b

    .line 276
    :catchall_35
    move-exception p0

    .line 277
    const-string v0, "finger switch split"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 280
    :cond_3b
    :goto_3b
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->done()V

    .line 281
    return-void

    .line 261
    :cond_3f
    :goto_3f
    return-void
.end method

.method private static outShare()F
    .registers 2

    .line 359
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    const/high16 v1, 0x3f000000    # 0.5f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/FingerSwitch;->clamp(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    return v1
.end method

.method private static sample(Landroid/view/MotionEvent;)V
    .registers 5

    .line 284
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    sget-object v2, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    array-length v2, v2

    rem-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    aput v2, v0, v1

    .line 285
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    sget-object v2, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    array-length v2, v2

    rem-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 286
    sget p0, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    .line 287
    return-void
.end method

.method private static showNc(Landroid/view/View;Z)V
    .registers 5

    .line 428
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->ncFields(Landroid/view/View;)V

    .line 429
    if-eqz p1, :cond_e

    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->fShown:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 430
    return-void

    .line 432
    :cond_e
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->mShow:Ljava/lang/reflect/Method;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz p1, :cond_20

    sget p1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const v2, 0x3c23d70a    # 0.01f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_22

    :cond_20
    sget p1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    :goto_22
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    .line 435
    goto :goto_34

    .line 433
    :catchall_2e
    move-exception p0

    .line 434
    const-string p1, "finger switch show"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 436
    :goto_34
    return-void
.end method

.method static startToNc(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;F)Z
    .registers 6

    .line 93
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v1, 0x0

    if-nez v0, :cond_30

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_30

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-eqz v0, :cond_10

    goto :goto_30

    .line 96
    :cond_10
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->nc()Landroid/view/View;

    move-result-object v0

    .line 97
    if-nez v0, :cond_17

    .line 98
    return v1

    .line 101
    :cond_17
    const/4 v2, 0x2

    :try_start_18
    invoke-static {v2, p0, p1, p2}, Ldev/flexy/controlcenter/FingerSwitch;->begin(ILandroid/view/View;Landroid/view/MotionEvent;F)V

    .line 102
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 103
    invoke-static {v0, p0}, Ldev/flexy/controlcenter/FingerSwitch;->showNc(Landroid/view/View;Z)V

    .line 104
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->frame()V
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_25

    .line 105
    return p0

    .line 106
    :catchall_25
    move-exception p0

    .line 107
    const-string p1, "finger switch to nc"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 108
    sput v1, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    .line 109
    sput-boolean v1, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 110
    return v1

    .line 94
    :cond_30
    :goto_30
    return v1
.end method

.method static startToQs(Landroid/view/View;Landroid/view/MotionEvent;F)Z
    .registers 6

    .line 72
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 73
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    const/4 v2, 0x0

    if-nez v1, :cond_31

    if-eqz v0, :cond_31

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_31

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_17

    goto :goto_31

    .line 77
    :cond_17
    :try_start_17
    invoke-static {v1, p0, p1, p2}, Ldev/flexy/controlcenter/FingerSwitch;->begin(ILandroid/view/View;Landroid/view/MotionEvent;F)V

    .line 78
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreNow()V

    .line 79
    sput-boolean v1, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 80
    invoke-static {v2}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    .line 81
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->frame()V
    :try_end_25
    .catchall {:try_start_17 .. :try_end_25} :catchall_26

    .line 82
    return v1

    .line 83
    :catchall_26
    move-exception p0

    .line 84
    const-string p1, "finger switch to qs"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 85
    sput v2, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    .line 86
    sput-boolean v2, Ldev/flexy/controlcenter/FingerSwitch;->keepNc:Z

    .line 87
    return v2

    .line 74
    :cond_31
    :goto_31
    return v2
.end method

.method static touch(Landroid/view/MotionEvent;)V
    .registers 6

    .line 143
    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z

    if-nez v0, :cond_5

    .line 144
    return-void

    .line 146
    :cond_5
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 147
    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->sample(Landroid/view/MotionEvent;)V

    .line 148
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->sign:F

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result p0

    sget v2, Ldev/flexy/controlcenter/FingerSwitch;->startX:F

    sub-float/2addr p0, v2

    mul-float/2addr v1, p0

    sget p0, Ldev/flexy/controlcenter/FingerSwitch;->travel:F

    div-float/2addr v1, p0

    invoke-static {v1}, Ldev/flexy/controlcenter/FingerSwitch;->clamp(F)F

    move-result p0

    sput p0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    .line 149
    const/4 p0, 0x1

    if-eq v0, p0, :cond_25

    const/4 v1, 0x3

    if-ne v0, v1, :cond_5f

    .line 150
    :cond_25
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->sign:F

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->velocity()F

    move-result v2

    mul-float/2addr v1, v2

    .line 151
    const/high16 v2, 0x3f000000    # 0.5f

    sget v3, Ldev/flexy/controlcenter/FingerSwitch;->travel:F

    mul-float/2addr v3, v2

    .line 152
    const/4 v2, 0x0

    if-ne v0, p0, :cond_48

    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->p:F

    const v4, 0x3eb33333    # 0.35f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_43

    neg-float v0, v3

    cmpl-float v0, v1, v0

    if-lez v0, :cond_48

    goto :goto_47

    :cond_43
    cmpl-float v0, v1, v3

    if-lez v0, :cond_48

    :goto_47
    goto :goto_49

    :cond_48
    move p0, v2

    :goto_49
    sput-boolean p0, Ldev/flexy/controlcenter/FingerSwitch;->commit:Z

    .line 153
    sput-boolean v2, Ldev/flexy/controlcenter/FingerSwitch;->tracking:Z

    .line 155
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->travel:F

    div-float/2addr p0, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    div-float/2addr p0, v0

    sput p0, Ldev/flexy/controlcenter/FingerSwitch;->rate:F

    .line 156
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/FingerSwitch;->lastMs:J

    .line 158
    :cond_5f
    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->frame()V

    .line 159
    return-void
.end method

.method private static velocity()F
    .registers 11

    .line 291
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    sget-object v1, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 292
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_e

    .line 293
    return v2

    .line 295
    :cond_e
    sget v1, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    sget-object v4, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    array-length v4, v4

    rem-int/2addr v1, v4

    .line 296
    nop

    .line 297
    move v5, v1

    move v4, v3

    :goto_19
    if-ge v4, v0, :cond_36

    .line 298
    sget v5, Ldev/flexy/controlcenter/FingerSwitch;->samples:I

    sub-int/2addr v5, v3

    sub-int/2addr v5, v4

    sget-object v6, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    array-length v6, v6

    rem-int/2addr v5, v6

    .line 299
    sget-object v6, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    aget-wide v7, v6, v1

    sget-object v6, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    aget-wide v9, v6, v5

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x50

    cmp-long v6, v7, v9

    if-ltz v6, :cond_33

    .line 300
    goto :goto_36

    .line 297
    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 303
    :cond_36
    :goto_36
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    aget-wide v3, v0, v1

    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->RT:[J

    aget-wide v6, v0, v5

    sub-long/2addr v3, v6

    .line 304
    const-wide/16 v6, 0x0

    cmp-long v0, v3, v6

    if-gtz v0, :cond_46

    goto :goto_55

    :cond_46
    sget-object v0, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    aget v0, v0, v1

    sget-object v1, Ldev/flexy/controlcenter/FingerSwitch;->RX:[F

    aget v1, v1, v5

    sub-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    long-to-float v1, v3

    div-float v2, v0, v1

    :goto_55
    return v2
.end method

.method static waiting()Z
    .registers 1

    .line 54
    sget v0, Ldev/flexy/controlcenter/FingerSwitch;->dir:I

    if-eqz v0, :cond_a

    sget-boolean v0, Ldev/flexy/controlcenter/FingerSwitch;->waitSplit:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method
