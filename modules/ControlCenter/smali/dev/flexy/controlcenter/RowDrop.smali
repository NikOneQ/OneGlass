.class final Ldev/flexy/controlcenter/RowDrop;
.super Ljava/lang/Object;
.source "RowDrop.java"


# static fields
.field private static final END:F = 1100.0f

.field private static final LEAD:F = 90.0f

.field private static final STARTS:[F

.field private static final TICK:Landroid/view/Choreographer$FrameCallback;

.field private static active:Z

.field private static byProg:Z

.field private static bySlide:Z

.field private static clock:Z

.field private static fAlpha:Ljava/lang/reflect/Field;

.field private static fDy:Ljava/lang/reflect/Field;

.field private static fExp:Ljava/lang/reflect/Field;

.field private static fHidden:Ljava/lang/reflect/Field;

.field private static fPages:Ljava/lang/reflect/Field;

.field private static fProg:Ljava/lang/reflect/Field;

.field private static fRecW:Ljava/lang/reflect/Field;

.field private static fRow:Ljava/lang/reflect/Field;

.field private static fScale:Ljava/lang/reflect/Field;

.field private static lastTick:J

.field private static scrubT:F

.field private static scrubbing:Z

.field private static startAt:J

.field private static steady:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 13
    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_10

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    .line 23
    new-instance v0, Ldev/flexy/controlcenter/RowDrop$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/RowDrop$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->TICK:Landroid/view/Choreographer$FrameCallback;

    return-void

    :array_10
    .array-data 4
        0x42cd0000    # 102.5f
        0x4308cccd    # 136.8f
        0x43298000    # 169.5f
        0x434b0000    # 203.0f
        0x43614ccd    # 225.3f
        0x43764ccd    # 246.3f
        0x4384c000    # 265.5f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 12
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 12
    sput-boolean p0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    return p0
.end method

.method static active()Z
    .registers 3

    .line 91
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 92
    if-nez v0, :cond_9

    .line 93
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    return v0

    .line 96
    :cond_9
    :try_start_9
    sget-boolean v1, Ldev/flexy/controlcenter/RowDrop;->scrubbing:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    .line 97
    invoke-static {v0}, Ldev/flexy/controlcenter/FingerSwitch;->forceCcOpen(Landroid/view/View;)V

    .line 98
    sget v1, Ldev/flexy/controlcenter/RowDrop;->scrubT:F

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/RowDrop;->apply(Landroid/view/View;F)V

    .line 99
    return v2

    .line 101
    :cond_17
    sget-boolean v1, Ldev/flexy/controlcenter/RowDrop;->active:Z

    if-eqz v1, :cond_1c

    .line 102
    return v2

    .line 104
    :cond_1c
    invoke-static {v0}, Ldev/flexy/controlcenter/RowDrop;->slide(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 105
    return v2

    .line 107
    :cond_23
    invoke-static {v0}, Ldev/flexy/controlcenter/RowDrop;->prog(Landroid/view/View;)Z

    move-result v0
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_28

    return v0

    .line 108
    :catchall_28
    move-exception v0

    .line 109
    const-string v1, "row drop"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 110
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->scrubbing:Z

    .line 111
    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->byProg:Z

    .line 112
    return v0
.end method

.method private static apply(Landroid/view/View;F)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    invoke-static {p0}, Ldev/flexy/controlcenter/RowDrop;->fields(Landroid/view/View;)V

    .line 169
    move-object v0, p0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 170
    sget-object v1, Ldev/flexy/controlcenter/RowDrop;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 171
    const-string v2, "pageDy"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 172
    const-string v2, "pageZ"

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v2, v4}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 173
    const-string v2, "pageZa"

    invoke-static {p0, v2, v4}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 174
    if-eqz v1, :cond_a5

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a5

    .line 175
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 176
    sget-object v6, Ldev/flexy/controlcenter/RowDrop;->fHidden:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4a

    .line 177
    goto :goto_37

    .line 179
    :cond_4a
    sget-object v6, Ldev/flexy/controlcenter/RowDrop;->fRow:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    sget-object v7, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    array-length v7, v7

    add-int/lit8 v7, v7, -0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 180
    sget-object v7, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    aget v6, v7, v6

    const/high16 v7, 0x42b40000    # 90.0f

    sub-float/2addr v6, v7

    sub-float v6, p1, v6

    .line 181
    sget-object v7, Ldev/flexy/controlcenter/RowDrop;->fDy:Ljava/lang/reflect/Field;

    const v8, 0x3f333333    # 0.7f

    const/high16 v9, 0x41780000    # 15.5f

    invoke-static {v6, v8, v9}, Ldev/flexy/controlcenter/RowDrop;->spring(FFF)F

    move-result v8

    const v9, 0x42473333    # 49.8f

    mul-float/2addr v8, v9

    mul-float/2addr v8, v0

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 182
    sget-object v7, Ldev/flexy/controlcenter/RowDrop;->fScale:Ljava/lang/reflect/Field;

    const v8, 0x3f59999a    # 0.85f

    const/high16 v9, 0x41140000    # 9.25f

    invoke-static {v6, v8, v9}, Ldev/flexy/controlcenter/RowDrop;->spring(FFF)F

    move-result v8

    const v9, 0x3de353f8    # 0.111f

    mul-float/2addr v8, v9

    add-float/2addr v8, v4

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 183
    sget-object v7, Ldev/flexy/controlcenter/RowDrop;->fAlpha:Ljava/lang/reflect/Field;

    const/high16 v8, 0x41d80000    # 27.0f

    cmpg-float v9, v6, v8

    if-gtz v9, :cond_96

    move v6, v3

    goto :goto_a1

    :cond_96
    sub-float/2addr v6, v8

    neg-float v6, v6

    div-float/2addr v6, v8

    float-to-double v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v6, v8

    sub-float v6, v4, v6

    :goto_a1
    invoke-virtual {v7, v5, v6}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 184
    goto :goto_37

    .line 186
    :cond_a5
    sget-object p1, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    if-eqz p1, :cond_af

    .line 187
    sget-object p1, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    const/4 v0, -0x1

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 189
    :cond_af
    return-void
.end method

.method static endScrub()V
    .registers 3

    .line 73
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->scrubbing:Z

    if-nez v0, :cond_5

    .line 74
    return-void

    .line 76
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->scrubbing:Z

    .line 77
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 78
    if-eqz v0, :cond_1b

    .line 80
    :try_start_e
    invoke-static {v0}, Ldev/flexy/controlcenter/RowDrop;->rest(Landroid/view/View;)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    .line 83
    goto :goto_18

    .line 81
    :catchall_12
    move-exception v1

    .line 82
    const-string v2, "row drop rest"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    :goto_18
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 86
    :cond_1b
    return-void
.end method

.method private static fields(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 267
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fPages:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_5

    .line 268
    return-void

    .line 270
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "pages"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fPages:Ljava/lang/reflect/Field;

    .line 271
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fPages:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 272
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-string v0, "dev.flexy.controlcenter.Module"

    const/4 v2, 0x0

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 273
    const-string v0, "row"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fRow:Ljava/lang/reflect/Field;

    .line 274
    const-string v0, "editDy"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fDy:Ljava/lang/reflect/Field;

    .line 275
    const-string v0, "editScale"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fScale:Ljava/lang/reflect/Field;

    .line 276
    const-string v0, "editAlpha"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fAlpha:Ljava/lang/reflect/Field;

    .line 277
    const-string v0, "hidden"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/RowDrop;->fHidden:Ljava/lang/reflect/Field;

    .line 279
    :try_start_4e
    const-class p0, Ldev/flexy/controlcenter/CCView;

    const-string v0, "recW"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    .line 280
    sget-object p0, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_5d
    .catchall {:try_start_4e .. :try_end_5d} :catchall_5e

    .line 283
    goto :goto_62

    .line 281
    :catchall_5e
    move-exception p0

    .line 282
    const/4 p0, 0x0

    sput-object p0, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    .line 284
    :goto_62
    sget-object p0, Ldev/flexy/controlcenter/RowDrop;->fRow:Ljava/lang/reflect/Field;

    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fDy:Ljava/lang/reflect/Field;

    sget-object v3, Ldev/flexy/controlcenter/RowDrop;->fScale:Ljava/lang/reflect/Field;

    sget-object v4, Ldev/flexy/controlcenter/RowDrop;->fAlpha:Ljava/lang/reflect/Field;

    sget-object v5, Ldev/flexy/controlcenter/RowDrop;->fHidden:Ljava/lang/reflect/Field;

    filled-new-array {p0, v0, v3, v4, v5}, [Ljava/lang/reflect/Field;

    move-result-object p0

    :goto_70
    const/4 v0, 0x5

    if-ge v2, v0, :cond_7b

    aget-object v0, p0, v2

    .line 285
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 284
    add-int/lit8 v2, v2, 0x1

    goto :goto_70

    .line 287
    :cond_7b
    return-void
.end method

.method static frame(Landroid/view/View;)V
    .registers 14

    .line 210
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    if-eqz v0, :cond_125

    if-nez p0, :cond_8

    goto/16 :goto_125

    .line 214
    :cond_8
    const/4 v0, 0x0

    :try_start_9
    invoke-static {p0}, Ldev/flexy/controlcenter/RowDrop;->fields(Landroid/view/View;)V

    .line 215
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 216
    sget-boolean v3, Ldev/flexy/controlcenter/RowDrop;->clock:Z

    const/4 v4, 0x1

    if-nez v3, :cond_3b

    .line 217
    sget-wide v5, Ldev/flexy/controlcenter/RowDrop;->lastTick:J

    sub-long v5, v1, v5

    const-wide/16 v7, 0x28

    cmp-long v3, v5, v7

    if-gez v3, :cond_23

    sget v3, Ldev/flexy/controlcenter/RowDrop;->steady:I

    add-int/2addr v3, v4

    goto :goto_24

    :cond_23
    move v3, v0

    :goto_24
    sput v3, Ldev/flexy/controlcenter/RowDrop;->steady:I

    .line 218
    sput-wide v1, Ldev/flexy/controlcenter/RowDrop;->lastTick:J

    .line 219
    sget v3, Ldev/flexy/controlcenter/RowDrop;->steady:I

    const/4 v5, 0x2

    if-ge v3, v5, :cond_37

    sget-wide v5, Ldev/flexy/controlcenter/RowDrop;->startAt:J

    sub-long v5, v1, v5

    const-wide/16 v7, 0x258

    cmp-long v3, v5, v7

    if-lez v3, :cond_3b

    .line 220
    :cond_37
    sput-boolean v4, Ldev/flexy/controlcenter/RowDrop;->clock:Z

    .line 221
    sput-wide v1, Ldev/flexy/controlcenter/RowDrop;->startAt:J

    .line 224
    :cond_3b
    sget-boolean v3, Ldev/flexy/controlcenter/RowDrop;->clock:Z

    const/4 v5, 0x0

    if-eqz v3, :cond_45

    sget-wide v6, Ldev/flexy/controlcenter/RowDrop;->startAt:J

    sub-long/2addr v1, v6

    long-to-float v1, v1

    goto :goto_46

    :cond_45
    move v1, v5

    .line 225
    :goto_46
    move-object v2, p0

    check-cast v2, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    .line 226
    sget-object v3, Ldev/flexy/controlcenter/RowDrop;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 228
    const-string v6, "pageDy"

    invoke-static {p0, v6, v5}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 229
    const-string v6, "pageZ"

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {p0, v6, v7}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 230
    const-string v6, "pageZa"

    invoke-static {p0, v6, v7}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 231
    sget-object v6, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    sget-object v8, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    array-length v8, v8

    sub-int/2addr v8, v4

    aget v6, v6, v8

    const v8, 0x44898000    # 1100.0f

    add-float/2addr v6, v8

    cmpl-float v6, v1, v6

    if-ltz v6, :cond_78

    move v6, v4

    goto :goto_79

    :cond_78
    move v6, v0

    .line 232
    :goto_79
    if-eqz v3, :cond_10a

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_10a

    .line 233
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 234
    sget-object v9, Ldev/flexy/controlcenter/RowDrop;->fHidden:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v8}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9e

    .line 235
    goto :goto_8b

    .line 237
    :cond_9e
    if-eqz v6, :cond_b0

    .line 238
    sget-object v9, Ldev/flexy/controlcenter/RowDrop;->fDy:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v8, v5}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 239
    sget-object v9, Ldev/flexy/controlcenter/RowDrop;->fScale:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v8, v7}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 240
    sget-object v9, Ldev/flexy/controlcenter/RowDrop;->fAlpha:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v8, v7}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 241
    goto :goto_8b

    .line 243
    :cond_b0
    sget-object v9, Ldev/flexy/controlcenter/RowDrop;->fRow:Ljava/lang/reflect/Field;

    invoke-virtual {v9, v8}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v9

    sget-object v10, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    array-length v10, v10

    sub-int/2addr v10, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v0, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 244
    sget-object v10, Ldev/flexy/controlcenter/RowDrop;->STARTS:[F

    aget v9, v10, v9

    const/high16 v10, 0x42b40000    # 90.0f

    sub-float/2addr v9, v10

    sub-float v9, v1, v9

    .line 245
    sget-object v10, Ldev/flexy/controlcenter/RowDrop;->fDy:Ljava/lang/reflect/Field;

    const v11, 0x3f333333    # 0.7f

    const/high16 v12, 0x41780000    # 15.5f

    invoke-static {v9, v11, v12}, Ldev/flexy/controlcenter/RowDrop;->spring(FFF)F

    move-result v11

    const v12, 0x42473333    # 49.8f

    mul-float/2addr v11, v12

    mul-float/2addr v11, v2

    invoke-virtual {v10, v8, v11}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 246
    sget-object v10, Ldev/flexy/controlcenter/RowDrop;->fScale:Ljava/lang/reflect/Field;

    const v11, 0x3f59999a    # 0.85f

    const/high16 v12, 0x41140000    # 9.25f

    invoke-static {v9, v11, v12}, Ldev/flexy/controlcenter/RowDrop;->spring(FFF)F

    move-result v11

    const v12, 0x3de353f8    # 0.111f

    mul-float/2addr v11, v12

    add-float/2addr v11, v7

    invoke-virtual {v10, v8, v11}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 247
    sget-object v10, Ldev/flexy/controlcenter/RowDrop;->fAlpha:Ljava/lang/reflect/Field;

    const/high16 v11, 0x41d80000    # 27.0f

    cmpg-float v12, v9, v11

    if-gtz v12, :cond_fb

    move v9, v5

    goto :goto_106

    :cond_fb
    sub-float/2addr v9, v11

    neg-float v9, v9

    div-float/2addr v9, v11

    float-to-double v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    double-to-float v9, v11

    sub-float v9, v7, v9

    :goto_106
    invoke-virtual {v10, v8, v9}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 248
    goto :goto_8b

    .line 250
    :cond_10a
    if-eqz v6, :cond_10e

    .line 251
    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    .line 256
    :cond_10e
    sget-object v1, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_118

    .line 257
    sget-object v1, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    const/4 v2, -0x1

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 259
    :cond_118
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_11b
    .catchall {:try_start_9 .. :try_end_11b} :catchall_11c

    .line 263
    goto :goto_124

    .line 260
    :catchall_11c
    move-exception p0

    .line 261
    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    .line 262
    const-string v0, "row drop"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 264
    :goto_124
    return-void

    .line 211
    :cond_125
    :goto_125
    return-void
.end method

.method private static prog(Landroid/view/View;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fProg:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    if-nez v0, :cond_27

    .line 146
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "prog"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fProg:Ljava/lang/reflect/Field;

    .line 147
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fProg:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 148
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "expansion"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/RowDrop;->fExp:Ljava/lang/reflect/Field;

    .line 149
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fExp:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 151
    :cond_27
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fProg:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0

    .line 152
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x0

    if-nez v2, :cond_56

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->active()Z

    move-result v2

    if-nez v2, :cond_56

    sget-object v2, Ldev/flexy/controlcenter/RowDrop;->fExp:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-lez v2, :cond_56

    cmpl-float v2, v0, v4

    if-lez v2, :cond_56

    const v2, 0x3f7fbe77    # 0.999f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_56

    .line 153
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_56

    move v2, v1

    goto :goto_57

    :cond_56
    move v2, v3

    .line 154
    :goto_57
    if-eqz v2, :cond_62

    .line 155
    sput-boolean v1, Ldev/flexy/controlcenter/RowDrop;->byProg:Z

    .line 156
    const/high16 v2, 0x442f0000    # 700.0f

    mul-float/2addr v0, v2

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/RowDrop;->apply(Landroid/view/View;F)V

    .line 157
    return v1

    .line 159
    :cond_62
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->byProg:Z

    if-eqz v0, :cond_6b

    .line 160
    sput-boolean v3, Ldev/flexy/controlcenter/RowDrop;->byProg:Z

    .line 161
    invoke-static {p0}, Ldev/flexy/controlcenter/RowDrop;->rest(Landroid/view/View;)V

    .line 163
    :cond_6b
    return v3
.end method

.method private static rest(Landroid/view/View;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 192
    invoke-static {p0}, Ldev/flexy/controlcenter/RowDrop;->fields(Landroid/view/View;)V

    .line 193
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 194
    if-eqz v0, :cond_3f

    .line 195
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 196
    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 197
    sget-object v3, Ldev/flexy/controlcenter/RowDrop;->fDy:Ljava/lang/reflect/Field;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 198
    sget-object v3, Ldev/flexy/controlcenter/RowDrop;->fScale:Ljava/lang/reflect/Field;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 199
    sget-object v3, Ldev/flexy/controlcenter/RowDrop;->fAlpha:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 200
    goto :goto_21

    .line 201
    :cond_3e
    goto :goto_11

    .line 203
    :cond_3f
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_49

    .line 204
    sget-object v0, Ldev/flexy/controlcenter/RowDrop;->fRecW:Ljava/lang/reflect/Field;

    const/4 v1, -0x1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 206
    :cond_49
    return-void
.end method

.method static scrub(F)V
    .registers 2

    .line 68
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->scrubbing:Z

    .line 69
    sput p0, Ldev/flexy/controlcenter/RowDrop;->scrubT:F

    .line 70
    return-void
.end method

.method private static slide(Landroid/view/View;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_19

    instance-of v0, p0, Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_19

    invoke-static {}, Ldev/flexy/controlcenter/FingerSwitch;->active()Z

    move-result v0

    if-nez v0, :cond_19

    .line 125
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_19

    move v0, v2

    goto :goto_1a

    :cond_19
    move v0, v3

    .line 126
    :goto_1a
    if-eqz v0, :cond_3e

    .line 127
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->bySlide:Z

    if-nez v0, :cond_32

    .line 128
    const-string v0, "pageDy"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 129
    const-string v0, "pageZ"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 130
    const-string v0, "pageZa"

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/RowDrop;->snap(Landroid/view/View;Ljava/lang/String;F)V

    .line 132
    :cond_32
    sput-boolean v2, Ldev/flexy/controlcenter/RowDrop;->bySlide:Z

    .line 133
    check-cast p0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageShare()F

    move-result v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->rowsAt(Ldev/flexy/controlcenter/CCView;F)V

    .line 134
    return v2

    .line 136
    :cond_3e
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->bySlide:Z

    if-eqz v0, :cond_47

    .line 137
    sput-boolean v3, Ldev/flexy/controlcenter/RowDrop;->bySlide:Z

    .line 138
    invoke-static {p0}, Ldev/flexy/controlcenter/RowDrop;->rest(Landroid/view/View;)V

    .line 140
    :cond_47
    return v3
.end method

.method private static snap(Landroid/view/View;Ljava/lang/String;F)V
    .registers 6

    .line 291
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 292
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 293
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 294
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "snap"

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 295
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 296
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 299
    goto :goto_30

    .line 297
    :catchall_2f
    move-exception p0

    .line 300
    :goto_30
    return-void
.end method

.method private static spring(FFF)F
    .registers 11

    .line 304
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    .line 305
    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 307
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 308
    float-to-double v2, p2

    mul-float p0, p1, p1

    float-to-double v4, p0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    .line 309
    neg-float p0, p1

    mul-float/2addr p0, p2

    float-to-double v4, p0

    mul-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    neg-double v4, v4

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-float/2addr p1, p2

    float-to-double p0, p1

    div-double/2addr p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr p0, v0

    add-double/2addr v6, p0

    mul-double/2addr v4, v6

    double-to-float p0, v4

    return p0
.end method

.method static start()V
    .registers 2

    .line 45
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/RowDrop;->clock:Z

    .line 46
    sput v0, Ldev/flexy/controlcenter/RowDrop;->steady:I

    .line 47
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/RowDrop;->lastTick:J

    .line 48
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/RowDrop;->startAt:J

    .line 49
    sget-boolean v0, Ldev/flexy/controlcenter/RowDrop;->active:Z

    .line 50
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/RowDrop;->active:Z

    .line 51
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v1

    .line 52
    if-eqz v1, :cond_1f

    .line 53
    invoke-static {v1}, Ldev/flexy/controlcenter/RowDrop;->frame(Landroid/view/View;)V

    .line 55
    :cond_1f
    if-nez v0, :cond_2a

    .line 56
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/RowDrop;->TICK:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 58
    :cond_2a
    return-void
.end method
