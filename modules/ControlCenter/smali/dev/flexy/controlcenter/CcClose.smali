.class final Ldev/flexy/controlcenter/CcClose;
.super Ljava/lang/Object;
.source "CcClose.java"


# static fields
.field private static final TUCK_PT:F = 70.0f

.field private static anim:Landroid/animation/ValueAnimator;

.field private static base:F

.field private static fAlpha:Ljava/lang/reflect/Field;

.field private static fClosing:Ljava/lang/reflect/Field;

.field private static fDragging:Ljava/lang/reflect/Field;

.field private static fDy:Ljava/lang/reflect/Field;

.field private static fEditing:Ljava/lang/reflect/Field;

.field private static fHidden:Ljava/lang/reflect/Field;

.field private static fLongDone:Ljava/lang/reflect/Field;

.field private static fPage:Ljava/lang/reflect/Field;

.field private static fPages:Ljava/lang/reflect/Field;

.field private static fPaging:Ljava/lang/reflect/Field;

.field private static fRecW:Ljava/lang/reflect/Field;

.field private static fRow:Ljava/lang/reflect/Field;

.field private static fScale:Ljava/lang/reflect/Field;

.field private static fSlop:Ljava/lang/reflect/Field;

.field private static fVelocity:Ljava/lang/reflect/Field;

.field private static lift:F

.field private static out:Z

.field private static owner:Ldev/flexy/controlcenter/CCView;

.field private static sent:Z

.field private static tracking:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .line 21
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V

    return-void
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/CCView;F)V
    .registers 2

    .line 21
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/CcClose;->setLift(Ldev/flexy/controlcenter/CCView;F)V

    return-void
.end method

.method static synthetic access$200()Z
    .registers 1

    .line 21
    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->out:Z

    return v0
.end method

.method static active()Z
    .registers 2

    .line 68
    sget v0, Ldev/flexy/controlcenter/CcClose;->lift:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1b

    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    if-nez v0, :cond_1b

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_19

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    :goto_1c
    return v0
.end method

.method private static apply(Ldev/flexy/controlcenter/CCView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 246
    sget v0, Ldev/flexy/controlcenter/CcClose;->lift:F

    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->k()F

    move-result v1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CcClose;->rows(Ldev/flexy/controlcenter/CCView;FF)V

    .line 247
    return-void
.end method

.method static collapseNow()V
    .registers 5

    .line 206
    :try_start_0
    const-class v0, Ldev/flexy/controlcenter/ShotGate;

    const-string v1, "shadeController"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 207
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 208
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 209
    if-nez v0, :cond_14

    :goto_13
    goto :goto_1b

    :cond_14
    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    goto :goto_13

    .line 210
    :goto_1b
    if-eqz v1, :cond_30

    .line 211
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "instantCollapseShade"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_31

    .line 212
    return-void

    .line 216
    :cond_30
    goto :goto_37

    .line 214
    :catchall_31
    move-exception v0

    .line 215
    const-string v1, "collapse now"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 217
    :goto_37
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 218
    return-void
.end method

.method private static disallow(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .line 323
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 326
    goto :goto_5

    .line 324
    :catchall_4
    move-exception p0

    .line 327
    :goto_5
    return-void
.end method

.method static down(Ldev/flexy/controlcenter/CCView;)V
    .registers 2

    .line 76
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_24

    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->out:Z

    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->owner:Ldev/flexy/controlcenter/CCView;

    if-ne p0, v0, :cond_24

    .line 77
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 78
    sget v0, Ldev/flexy/controlcenter/CcClose;->lift:F

    sput v0, Ldev/flexy/controlcenter/CcClose;->base:F

    .line 79
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    .line 80
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->disallow(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_3a

    .line 81
    :cond_24
    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->out:Z

    if-nez v0, :cond_3a

    .line 82
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/CcClose;->base:F

    .line 83
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_37

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-nez v0, :cond_3a

    :cond_37
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    .line 87
    :cond_3a
    :goto_3a
    goto :goto_41

    .line 85
    :catchall_3b
    move-exception p0

    .line 86
    const-string v0, "cc close down"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 88
    :goto_41
    return-void
.end method

.method private static f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 360
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 361
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 362
    return-object p0
.end method

.method static fade()F
    .registers 3

    .line 63
    sget v0, Ldev/flexy/controlcenter/CcClose;->lift:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    if-gtz v0, :cond_b

    return v1

    .line 64
    :cond_b
    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->k()F

    move-result v0

    const v2, 0x3f666666    # 0.9f

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float/2addr v1, v0

    return v1
.end method

.method private static fields(Ldev/flexy/controlcenter/CCView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 335
    sget-object p0, Ldev/flexy/controlcenter/CcClose;->fPages:Ljava/lang/reflect/Field;

    if-eqz p0, :cond_5

    return-void

    .line 336
    :cond_5
    const-class p0, Ldev/flexy/controlcenter/CCView;

    .line 337
    const-string v0, "pages"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fPages:Ljava/lang/reflect/Field;

    .line 338
    const-string v0, "page"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fPage:Ljava/lang/reflect/Field;

    .line 339
    const-string v0, "editing"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fEditing:Ljava/lang/reflect/Field;

    .line 340
    const-string v0, "longDone"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fLongDone:Ljava/lang/reflect/Field;

    .line 341
    const-string v0, "closing"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fClosing:Ljava/lang/reflect/Field;

    .line 342
    const-string v0, "velocity"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fVelocity:Ljava/lang/reflect/Field;

    .line 343
    const-string v0, "touchSlop"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fSlop:Ljava/lang/reflect/Field;

    .line 344
    const-string v0, "dragging"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fDragging:Ljava/lang/reflect/Field;

    .line 345
    const-string v0, "paging"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fPaging:Ljava/lang/reflect/Field;

    .line 347
    :try_start_4f
    const-string v0, "recW"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;
    :try_end_57
    .catchall {:try_start_4f .. :try_end_57} :catchall_58

    .line 350
    goto :goto_5c

    .line 348
    :catchall_58
    move-exception v0

    .line 349
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    .line 351
    :goto_5c
    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-string v1, "dev.flexy.controlcenter.Module"

    invoke-static {v1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 352
    const-string v0, "row"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fRow:Ljava/lang/reflect/Field;

    .line 353
    const-string v0, "editDy"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fDy:Ljava/lang/reflect/Field;

    .line 354
    const-string v0, "editScale"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fScale:Ljava/lang/reflect/Field;

    .line 355
    const-string v0, "editAlpha"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->fAlpha:Ljava/lang/reflect/Field;

    .line 356
    const-string v0, "hidden"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CcClose;->f(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/CcClose;->fHidden:Ljava/lang/reflect/Field;

    .line 357
    return-void
.end method

.method static frame(Landroid/view/View;)Z
    .registers 4

    .line 143
    instance-of v0, p0, Ldev/flexy/controlcenter/CCView;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->active()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_2c

    .line 144
    :cond_c
    check-cast p0, Ldev/flexy/controlcenter/CCView;

    .line 146
    :try_start_e
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->fields(Ldev/flexy/controlcenter/CCView;)V

    .line 147
    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->sent:Z

    if-eqz v0, :cond_20

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_20

    .line 148
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V

    .line 149
    return v1

    .line 151
    :cond_20
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->apply(Ldev/flexy/controlcenter/CCView;)V
    :try_end_23
    .catchall {:try_start_e .. :try_end_23} :catchall_25

    .line 152
    const/4 p0, 0x1

    return p0

    .line 153
    :catchall_25
    move-exception p0

    .line 154
    const-string v0, "cc close frame"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 155
    return v1

    .line 143
    :cond_2c
    :goto_2c
    return v1
.end method

.method private static k()F
    .registers 3

    .line 57
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->owner:Ldev/flexy/controlcenter/CCView;

    .line 58
    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_17

    :cond_6
    sget v2, Ldev/flexy/controlcenter/CcClose;->lift:F

    invoke-static {v0}, Ldev/flexy/controlcenter/CcClose;->travel(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    div-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :goto_17
    return v1
.end method

.method static move(Ldev/flexy/controlcenter/CCView;FF)Z
    .registers 7

    .line 93
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->fields(Ldev/flexy/controlcenter/CCView;)V

    .line 94
    sget-boolean v1, Ldev/flexy/controlcenter/CcClose;->out:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    return v2

    .line 95
    :cond_a
    sget-boolean v1, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    if-nez v1, :cond_6b

    .line 96
    sget-object v1, Ldev/flexy/controlcenter/CcClose;->fSlop:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    int-to-float v1, v1

    .line 97
    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fPage:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    if-nez v3, :cond_61

    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fEditing:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fLongDone:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fClosing:Ljava/lang/reflect/Field;

    .line 98
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fDragging:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fPaging:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    neg-float v3, v1

    cmpg-float v3, p2, v3

    if-gez v3, :cond_61

    neg-float v3, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, v3, p1

    if-gtz p1, :cond_54

    goto :goto_61

    .line 101
    :cond_54
    sput-boolean v2, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    .line 102
    sput-object p0, Ldev/flexy/controlcenter/CcClose;->owner:Ldev/flexy/controlcenter/CCView;

    .line 103
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->disallow(Ldev/flexy/controlcenter/CCView;)V

    .line 104
    sget p1, Ldev/flexy/controlcenter/CcClose;->base:F

    sub-float/2addr p1, v1

    sput p1, Ldev/flexy/controlcenter/CcClose;->base:F

    goto :goto_6b

    .line 99
    :cond_61
    :goto_61
    sget p0, Ldev/flexy/controlcenter/CcClose;->base:F

    const/high16 p1, 0x3f000000    # 0.5f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_6a

    move v0, v2

    :cond_6a
    return v0

    .line 106
    :cond_6b
    :goto_6b
    sput-object p0, Ldev/flexy/controlcenter/CcClose;->owner:Ldev/flexy/controlcenter/CCView;

    .line 107
    sget p1, Ldev/flexy/controlcenter/CcClose;->base:F

    sub-float/2addr p1, p2

    .line 108
    const/4 p2, 0x0

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_76

    goto :goto_83

    :cond_76
    neg-float p1, p1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p2

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr p2, v1

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/CcClose;->rubber(FF)F

    move-result p1

    neg-float p1, p1

    :goto_83
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/CcClose;->setLift(Ldev/flexy/controlcenter/CCView;F)V

    .line 109
    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V
    :try_end_89
    .catchall {:try_start_1 .. :try_end_89} :catchall_8a

    .line 110
    return v2

    .line 111
    :catchall_8a
    move-exception p0

    .line 112
    const-string p1, "cc close move"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 113
    sput-boolean v0, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    .line 114
    return v0
.end method

.method private static reset(Ldev/flexy/controlcenter/CCView;)V
    .registers 8

    .line 291
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_19

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_19

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->owner:Ldev/flexy/controlcenter/CCView;

    if-ne p0, v0, :cond_19

    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->out:Z

    if-eqz v0, :cond_19

    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->sent:Z

    if-nez v0, :cond_19

    return-void

    .line 292
    :cond_19
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_22

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 293
    :cond_22
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    .line 294
    sget v0, Ldev/flexy/controlcenter/CcClose;->lift:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_34

    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->out:Z

    if-eqz v0, :cond_32

    goto :goto_34

    :cond_32
    move v0, v2

    goto :goto_35

    :cond_34
    :goto_34
    const/4 v0, 0x1

    .line 295
    :goto_35
    sput v1, Ldev/flexy/controlcenter/CcClose;->lift:F

    .line 296
    sput v1, Ldev/flexy/controlcenter/CcClose;->base:F

    .line 297
    sput-boolean v2, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    .line 298
    sput-boolean v2, Ldev/flexy/controlcenter/CcClose;->out:Z

    .line 299
    sput-boolean v2, Ldev/flexy/controlcenter/CcClose;->sent:Z

    .line 300
    if-eqz v0, :cond_9a

    if-nez p0, :cond_44

    goto :goto_9a

    .line 302
    :cond_44
    :try_start_44
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->fields(Ldev/flexy/controlcenter/CCView;)V

    .line 303
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 304
    if-eqz v0, :cond_82

    .line 305
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_55
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 306
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_65
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_81

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 307
    sget-object v5, Ldev/flexy/controlcenter/CcClose;->fDy:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4, v1}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 308
    sget-object v5, Ldev/flexy/controlcenter/CcClose;->fScale:Ljava/lang/reflect/Field;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 309
    sget-object v5, Ldev/flexy/controlcenter/CcClose;->fAlpha:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 310
    goto :goto_65

    .line 311
    :cond_81
    goto :goto_55

    .line 313
    :cond_82
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_8c

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    const/4 v1, -0x1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 314
    :cond_8c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 315
    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V
    :try_end_92
    .catchall {:try_start_44 .. :try_end_92} :catchall_93

    .line 318
    goto :goto_99

    .line 316
    :catchall_93
    move-exception p0

    .line 317
    const-string v0, "cc close reset"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 319
    :goto_99
    return-void

    .line 300
    :cond_9a
    :goto_9a
    return-void
.end method

.method private static rows(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 273
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 274
    if-eqz v0, :cond_90

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_90

    .line 275
    :cond_12
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 276
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v2

    .line 277
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v4

    add-float/2addr v3, v4

    .line 278
    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v1

    sub-float v4, v2, v4

    .line 279
    const/4 v5, 0x0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_85

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 280
    sget-object v6, Ldev/flexy/controlcenter/CcClose;->fHidden:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_46

    goto :goto_33

    .line 281
    :cond_46
    sget-object v6, Ldev/flexy/controlcenter/CcClose;->fRow:Ljava/lang/reflect/Field;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    add-float/2addr v6, v2

    sub-float/2addr v6, p1

    .line 282
    const/high16 v7, 0x3f000000    # 0.5f

    cmpg-float v7, p1, v7

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    if-gtz v7, :cond_5a

    goto :goto_6d

    :cond_5a
    sub-float v6, v4, v6

    const/high16 v7, 0x428c0000    # 70.0f

    mul-float/2addr v7, v1

    div-float/2addr v6, v7

    const v7, 0x3e19999a    # 0.15f

    mul-float/2addr v7, p2

    add-float/2addr v6, v7

    invoke-static {v9, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 283
    :goto_6d
    sget-object v6, Ldev/flexy/controlcenter/CcClose;->fDy:Ljava/lang/reflect/Field;

    neg-float v7, p1

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 284
    sget-object v6, Ldev/flexy/controlcenter/CcClose;->fScale:Ljava/lang/reflect/Field;

    const v7, 0x3df5c28f    # 0.12f

    mul-float/2addr v7, v8

    sub-float v7, v9, v7

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 285
    sget-object v6, Ldev/flexy/controlcenter/CcClose;->fAlpha:Ljava/lang/reflect/Field;

    sub-float/2addr v9, v8

    invoke-virtual {v6, v5, v9}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V

    .line 286
    goto :goto_33

    .line 287
    :cond_85
    sget-object p1, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    if-eqz p1, :cond_8f

    sget-object p1, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    const/4 p2, -0x1

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 288
    :cond_8f
    return-void

    .line 274
    :cond_90
    :goto_90
    return-void
.end method

.method static rowsAt(Ldev/flexy/controlcenter/CCView;F)V
    .registers 6

    .line 255
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->fields(Ldev/flexy/controlcenter/CCView;)V

    .line 256
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 257
    if-eqz v0, :cond_63

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_63

    .line 258
    :cond_14
    nop

    .line 259
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 260
    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fHidden:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c

    sget-object v3, Ldev/flexy/controlcenter/CcClose;->fRow:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 261
    :cond_3c
    goto :goto_20

    .line 262
    :cond_3d
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 263
    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    const/high16 v2, 0x42980000    # 76.0f

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    .line 264
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 265
    sub-float/2addr v0, p1

    mul-float/2addr v1, v0

    invoke-static {p0, v1, v0}, Ldev/flexy/controlcenter/CcClose;->rows(Ldev/flexy/controlcenter/CCView;FF)V
    :try_end_62
    .catchall {:try_start_0 .. :try_end_62} :catchall_64

    .line 268
    goto :goto_6a

    .line 257
    :cond_63
    :goto_63
    return-void

    .line 266
    :catchall_64
    move-exception p0

    .line 267
    const-string p1, "cc rows at"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 269
    :goto_6a
    return-void
.end method

.method private static rubber(FF)F
    .registers 4

    .line 331
    mul-float v0, p0, p1

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    mul-float/2addr p0, v1

    add-float/2addr p1, p0

    div-float/2addr v0, p1

    return v0
.end method

.method private static setLift(Ldev/flexy/controlcenter/CCView;F)V
    .registers 5

    .line 162
    sput p1, Ldev/flexy/controlcenter/CcClose;->lift:F

    .line 163
    sget-boolean p1, Ldev/flexy/controlcenter/CcClose;->out:Z

    if-eqz p1, :cond_39

    sget-boolean p1, Ldev/flexy/controlcenter/CcClose;->sent:Z

    if-nez p1, :cond_39

    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->k()F

    move-result p1

    const v0, 0x3f7fbe77    # 0.999f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_39

    .line 164
    const/4 p1, 0x1

    sput-boolean p1, Ldev/flexy/controlcenter/CcClose;->sent:Z

    .line 166
    :try_start_18
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->fClosing:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_1e

    .line 169
    goto :goto_1f

    .line 167
    :catchall_1e
    move-exception p1

    .line 170
    :goto_1f
    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->collapseNow()V

    .line 171
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 172
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {p1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 173
    new-instance v2, Ldev/flexy/controlcenter/CcClose$1;

    invoke-direct {v2, v0, v1, p1, p0}, Ldev/flexy/controlcenter/CcClose$1;-><init>(JLandroid/os/Handler;Ldev/flexy/controlcenter/CCView;)V

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 187
    :cond_39
    :try_start_39
    sget-object p1, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    if-eqz p1, :cond_43

    sget-object p1, Ldev/flexy/controlcenter/CcClose;->fRecW:Ljava/lang/reflect/Field;

    const/4 v0, -0x1

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_43
    .catchall {:try_start_39 .. :try_end_43} :catchall_44

    .line 190
    :cond_43
    goto :goto_45

    .line 188
    :catchall_44
    move-exception p1

    .line 191
    :goto_45
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 193
    const/4 p0, 0x0

    :try_start_49
    invoke-static {p0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    .line 196
    goto :goto_4e

    .line 194
    :catchall_4d
    move-exception p0

    .line 197
    :goto_4e
    return-void
.end method

.method private static springTo(Ldev/flexy/controlcenter/CCView;FFZ)V
    .registers 8

    .line 221
    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    sget-object v0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 222
    :cond_9
    sput-boolean p3, Ldev/flexy/controlcenter/CcClose;->out:Z

    .line 223
    sput-object p0, Ldev/flexy/controlcenter/CcClose;->owner:Ldev/flexy/controlcenter/CCView;

    .line 224
    sget v0, Ldev/flexy/controlcenter/CcClose;->lift:F

    .line 225
    sub-float v1, p1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_24

    .line 226
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/CcClose;->setLift(Ldev/flexy/controlcenter/CCView;F)V

    .line 227
    if-nez p3, :cond_23

    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V

    .line 228
    :cond_23
    return-void

    .line 230
    :cond_24
    const/4 p3, 0x2

    new-array p3, p3, [F

    fill-array-data p3, :array_5a

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p3

    sput-object p3, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    .line 231
    neg-float p2, p2

    div-float/2addr p2, v1

    const/high16 p3, 0x42200000    # 40.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, -0x3de00000    # -40.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 232
    sget-object p3, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    const v1, 0x3eb033ac

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p3, v1, v2, p2}, Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V

    .line 233
    nop

    .line 234
    sget-object p2, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    new-instance p3, Ldev/flexy/controlcenter/CcClose$2;

    invoke-direct {p3, p0, v0, p1}, Ldev/flexy/controlcenter/CcClose$2;-><init>(Ldev/flexy/controlcenter/CCView;FF)V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 242
    sget-object p0, Ldev/flexy/controlcenter/CcClose;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    .line 243
    return-void

    nop

    :array_5a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static travel(Ldev/flexy/controlcenter/CCView;)F
    .registers 6

    .line 38
    nop

    .line 40
    const/4 v0, 0x0

    :try_start_2
    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->fields(Ldev/flexy/controlcenter/CCView;)V

    .line 41
    sget-object v1, Ldev/flexy/controlcenter/CcClose;->fPages:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 42
    if-eqz v1, :cond_51

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_51

    .line 43
    nop

    .line 44
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 45
    sget-object v4, Ldev/flexy/controlcenter/CcClose;->fHidden:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3d

    sget-object v4, Ldev/flexy/controlcenter/CcClose;->fRow:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 46
    :cond_3d
    goto :goto_21

    .line 47
    :cond_3e
    int-to-float v1, v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0
    :try_end_4d
    .catchall {:try_start_2 .. :try_end_4d} :catchall_52

    const/high16 v2, 0x42980000    # 76.0f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    .line 51
    :cond_51
    goto :goto_53

    .line 49
    :catchall_52
    move-exception v1

    .line 52
    :goto_53
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr p0, v1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static up(Ldev/flexy/controlcenter/CCView;Z)V
    .registers 8

    .line 120
    sget-boolean v0, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    if-nez v0, :cond_5

    return-void

    .line 121
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/CcClose;->tracking:Z

    .line 123
    nop

    .line 124
    const/4 v1, 0x0

    :try_start_a
    sget-object v2, Ldev/flexy/controlcenter/CcClose;->fVelocity:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/VelocityTracker;

    .line 125
    if-eqz v2, :cond_1e

    .line 126
    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 127
    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v2

    goto :goto_1f

    .line 125
    :cond_1e
    move v2, v1

    .line 129
    :goto_1f
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    .line 130
    sget v4, Ldev/flexy/controlcenter/CcClose;->lift:F

    const v5, 0x3dcac083    # 0.099f

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    .line 131
    if-nez p1, :cond_51

    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->travel(Ldev/flexy/controlcenter/CCView;)F

    move-result p1

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr p1, v5

    cmpl-float p1, v4, p1

    if-gez p1, :cond_4f

    const/high16 p1, 0x43fa0000    # 500.0f

    mul-float/2addr p1, v3

    .line 132
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p1, v4}, Ljava/lang/Math;->max(FF)F

    move-result p1

    neg-float p1, p1

    cmpg-float p1, v2, p1

    if-gez p1, :cond_51

    sget p1, Ldev/flexy/controlcenter/CcClose;->lift:F

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v3, v4

    cmpl-float p1, p1, v3

    if-lez p1, :cond_51

    :cond_4f
    const/4 p1, 0x1

    goto :goto_52

    :cond_51
    move p1, v0

    .line 134
    :goto_52
    if-eqz p1, :cond_5c

    invoke-static {p0}, Ldev/flexy/controlcenter/CcClose;->travel(Ldev/flexy/controlcenter/CCView;)F

    move-result v3

    const/high16 v4, 0x3fa00000    # 1.25f

    mul-float/2addr v3, v4

    goto :goto_5d

    :cond_5c
    move v3, v1

    :goto_5d
    if-eqz p1, :cond_63

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :cond_63
    invoke-static {p0, v3, v2, p1}, Ldev/flexy/controlcenter/CcClose;->springTo(Ldev/flexy/controlcenter/CCView;FFZ)V
    :try_end_66
    .catchall {:try_start_a .. :try_end_66} :catchall_67

    .line 138
    goto :goto_70

    .line 135
    :catchall_67
    move-exception p1

    .line 136
    const-string v2, "cc close up"

    invoke-static {v2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 137
    invoke-static {p0, v1, v1, v0}, Ldev/flexy/controlcenter/CcClose;->springTo(Ldev/flexy/controlcenter/CCView;FFZ)V

    .line 139
    :goto_70
    return-void
.end method
