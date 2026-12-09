.class final Ldev/flexy/controlcenter/NcSwitch;
.super Ljava/lang/Object;
.source "NcSwitch.java"


# static fields
.field private static drive:Landroid/animation/ValueAnimator;

.field static dropPending:Z

.field private static replayUntil:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static driveSlide()Z
    .registers 3

    .line 170
    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->slider()[Ljava/lang/Object;

    move-result-object v0

    .line 171
    if-nez v0, :cond_8

    .line 172
    const/4 v0, 0x0

    return v0

    .line 174
    :cond_8
    invoke-static {}, Ldev/flexy/controlcenter/TileDrop;->dropIn()V

    .line 175
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Ldev/flexy/controlcenter/NcSwitch;->finish([Ljava/lang/Object;FZF)V

    .line 176
    return v2
.end method

.method static dropToQs()Z
    .registers 2

    .line 20
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 21
    const/4 v1, 0x0

    if-eqz v0, :cond_18

    invoke-static {v0}, Ldev/flexy/controlcenter/NcLayout;->bigScreen(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_18

    .line 24
    :cond_e
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreNow()V

    .line 25
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/NcSwitch;->dropPending:Z

    .line 26
    invoke-static {v1}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    .line 27
    return v0

    .line 22
    :cond_18
    :goto_18
    return v1
.end method

.method static finish([Ljava/lang/Object;FZF)V
    .registers 9

    .line 155
    const/4 p3, 0x3

    aget-object p3, p0, p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    .line 156
    const/4 v0, 0x0

    if-eqz p2, :cond_e

    move p2, p3

    goto :goto_f

    :cond_e
    move p2, v0

    .line 157
    :goto_f
    sget-object v1, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_18

    .line 158
    sget-object v1, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 160
    :cond_18
    sub-float v1, p2, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    div-float/2addr v1, p3

    .line 161
    const/4 p3, 0x2

    new-array p3, p3, [F

    const/4 v3, 0x0

    aput p1, p3, v3

    const/4 p1, 0x1

    aput p2, p3, p1

    invoke-static {p3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    sput-object p1, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    .line 162
    sget-object p1, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    float-to-double p2, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    const-wide v3, 0x4077c00000000000L    # 380.0

    mul-double/2addr p2, v3

    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    const-wide/16 v3, 0x8c

    invoke-static {v3, v4, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 163
    sget-object p1, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/PathInterpolator;

    const p3, 0x3e4ccccd    # 0.2f

    invoke-direct {p2, p3, v0, p3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 164
    sget-object p1, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    new-instance p2, Ldev/flexy/controlcenter/NcSwitch$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Ldev/flexy/controlcenter/NcSwitch$$ExternalSyntheticLambda0;-><init>([Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 165
    sget-object p0, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    .line 166
    return-void
.end method

.method static helperState()Ljava/lang/String;
    .registers 10

    .line 182
    :try_start_0
    const-class v0, Ldev/flexy/controlcenter/PanelSwitch;

    const-string v1, "helper"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 183
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 184
    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 185
    if-nez v0, :cond_1b

    .line 186
    const-string v0, "no helper"

    return-object v0

    .line 188
    :cond_1b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 189
    const-string v4, "currentState"

    const-string v5, "stateOnDown"

    const-string v6, "stateToChange"

    const-string v7, "draggedFraction"

    const-string v8, "onceOverSlide"

    const-string v9, "overSlideAmount"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    move v5, v2

    :goto_31
    const/4 v6, 0x6

    if-ge v5, v6, :cond_66

    aget-object v6, v4, v5
    :try_end_36
    .catchall {:try_start_0 .. :try_end_36} :catchall_81

    .line 191
    :try_start_36
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 192
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 193
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_58
    .catchall {:try_start_36 .. :try_end_58} :catchall_59

    .line 196
    goto :goto_63

    .line 194
    :catchall_59
    move-exception v7

    .line 195
    :try_start_5a
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "=? "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    :goto_63
    add-int/lit8 v5, v5, 0x1

    goto :goto_31

    .line 198
    :cond_66
    const-string v0, "drive="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    if-eqz v4, :cond_79

    sget-object v4, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_79

    move v2, v1

    :cond_79
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 199
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_80
    .catchall {:try_start_5a .. :try_end_80} :catchall_81

    return-object v0

    .line 200
    :catchall_81
    move-exception v0

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "helper state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$finish$0([Ljava/lang/Object;Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 164
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    invoke-static {p0, v0, p1}, Ldev/flexy/controlcenter/NcSwitch;->slideTo([Ljava/lang/Object;FZ)V

    return-void
.end method

.method static replayOpen()V
    .registers 4

    .line 41
    sget-boolean v0, Ldev/flexy/controlcenter/NcSwitch;->dropPending:Z

    if-nez v0, :cond_5

    .line 42
    return-void

    .line 44
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NcSwitch;->dropPending:Z

    .line 45
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x2bc

    add-long/2addr v0, v2

    sput-wide v0, Ldev/flexy/controlcenter/NcSwitch;->replayUntil:J

    .line 46
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 47
    if-nez v0, :cond_18

    .line 48
    return-void

    .line 51
    :cond_18
    invoke-static {}, Ldev/flexy/controlcenter/RowDrop;->start()V

    .line 52
    return-void
.end method

.method static replaying()Z
    .registers 4

    .line 36
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/NcSwitch;->replayUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method static slideTo([Ljava/lang/Object;FZ)V
    .registers 6

    .line 146
    const/4 v0, 0x3

    :try_start_1
    aget-object v0, p0, v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 147
    const/4 v1, 0x1

    aget-object v1, p0, v1

    check-cast v1, Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    neg-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 v0, 0x2

    aget-object p0, p0, v0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p1, p0, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_2e

    .line 150
    goto :goto_34

    .line 148
    :catchall_2e
    move-exception p0

    .line 149
    const-string p1, "nc switch slide"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 151
    :goto_34
    return-void
.end method

.method static slider()[Ljava/lang/Object;
    .registers 10

    .line 110
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Ldev/flexy/controlcenter/PanelSwitch;

    const-string v2, "helper"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 111
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 112
    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 113
    if-nez v1, :cond_19

    .line 114
    return-object v0

    .line 116
    :cond_19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 117
    const-string v5, "com.android.systemui.shade.PanelSlideEventHandler$Direction"

    .line 118
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    .line 117
    invoke-static {v5, v3, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 120
    const-string v6, "LEFT"

    invoke-static {v5, v6}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v6

    .line 121
    const-string v7, "slide"

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v8, v5, v9}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v7, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 122
    const-string v7, "getMaxSlideDistance"

    new-array v8, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 123
    const-string v7, "currentState"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 124
    invoke-virtual {v7, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 125
    const-string v8, "stateOnDown"

    invoke-virtual {v4, v8}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 126
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 127
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    .line 128
    const/4 v8, 0x0

    cmpg-float v8, v3, v8

    if-lez v8, :cond_84

    if-eq v7, v2, :cond_6d

    goto :goto_84

    .line 131
    :cond_6d
    invoke-virtual {v4, v1, v7}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 132
    sget-object v2, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_7b

    .line 133
    sget-object v2, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 134
    sput-object v0, Ldev/flexy/controlcenter/NcSwitch;->drive:Landroid/animation/ValueAnimator;

    .line 136
    :cond_7b
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v1, v5, v6, v2}, [Ljava/lang/Object;

    move-result-object v0
    :try_end_83
    .catchall {:try_start_1 .. :try_end_83} :catchall_85

    return-object v0

    .line 129
    :cond_84
    :goto_84
    return-object v0

    .line 137
    :catchall_85
    move-exception v1

    .line 138
    const-string v2, "nc switch slider"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 139
    return-object v0
.end method

.method static toQs(Landroid/view/View;)V
    .registers 18

    .line 55
    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->dropToQs()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 56
    return-void

    .line 58
    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreNow()V

    .line 60
    const/4 v1, 0x0

    :try_start_b
    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->running()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 61
    return-void

    .line 63
    :cond_12
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 64
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 65
    if-lez v0, :cond_b3

    if-lez v2, :cond_b3

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canSlide()Z

    move-result v3

    if-nez v3, :cond_2e

    goto/16 :goto_b3

    .line 69
    :cond_2e
    const/4 v3, 0x2

    new-array v3, v3, [F

    .line 70
    int-to-float v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    invoke-static {v4, v0, v2, v3}, Ldev/flexy/controlcenter/PanelSwitch;->safePoint(FII[F)V

    .line 71
    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, v0, v2

    aget v4, v3, v1

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 73
    const/4 v14, 0x1

    aget v10, v3, v14

    move-wide v5, v12

    move-wide v7, v12

    move v9, v2

    invoke-static/range {v5 .. v10}, Ldev/flexy/controlcenter/PanelSwitch;->begin(JJFF)Z

    move-result v4

    if-nez v4, :cond_5c

    .line 74
    invoke-static {v1}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    .line 75
    return-void

    .line 77
    :cond_5c
    nop

    .line 78
    nop

    .line 79
    move v4, v1

    move v5, v2

    move v15, v14

    :goto_61
    const/16 v6, 0xa

    if-gt v15, v6, :cond_95

    if-nez v4, :cond_95

    .line 80
    const v4, 0x3cf5c28f    # 0.03f

    mul-float/2addr v4, v0

    int-to-float v5, v15

    mul-float/2addr v4, v5

    sub-float v16, v2, v4

    .line 81
    int-to-long v4, v15

    const-wide/16 v6, 0x8

    mul-long/2addr v4, v6

    add-long v6, v12, v4

    aget v10, v3, v14

    const/4 v11, 0x0

    const/4 v8, 0x2

    move-wide v4, v12

    move/from16 v9, v16

    invoke-static/range {v4 .. v11}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v4
    :try_end_80
    .catchall {:try_start_b .. :try_end_80} :catchall_b7

    .line 83
    const/4 v5, 0x0

    :try_start_81
    invoke-static {v4, v5, v5}, Ldev/flexy/controlcenter/PanelSwitch;->intercept(Landroid/view/MotionEvent;FF)Z

    move-result v5
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_8f

    .line 85
    :try_start_85
    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 86
    nop

    .line 79
    add-int/lit8 v15, v15, 0x1

    move v4, v5

    move/from16 v5, v16

    goto :goto_61

    .line 85
    :catchall_8f
    move-exception v0

    move-object v2, v0

    invoke-virtual {v4}, Landroid/view/MotionEvent;->recycle()V

    .line 86
    throw v2

    .line 88
    :cond_95
    if-nez v4, :cond_a6

    .line 89
    aget v0, v3, v14

    invoke-static {v1, v5, v0}, Ldev/flexy/controlcenter/PanelSwitch;->cancel(ZFF)V

    .line 92
    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->driveSlide()Z

    move-result v0

    if-nez v0, :cond_a5

    .line 93
    invoke-static {v1}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    .line 95
    :cond_a5
    return-void

    .line 97
    :cond_a6
    invoke-static {}, Ldev/flexy/controlcenter/TileDrop;->dropIn()V

    .line 98
    aget v2, v3, v14

    const v3, -0x3fd9999a    # -2.6f

    mul-float/2addr v3, v0

    invoke-static {v5, v2, v3, v0}, Ldev/flexy/controlcenter/PanelSpring;->releaseProgrammatic(FFFF)V

    .line 102
    goto :goto_c0

    .line 66
    :cond_b3
    :goto_b3
    invoke-static {v1}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z
    :try_end_b6
    .catchall {:try_start_85 .. :try_end_b6} :catchall_b7

    .line 67
    return-void

    .line 99
    :catchall_b7
    move-exception v0

    .line 100
    const-string v2, "nc switch"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    invoke-static {v1}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z

    .line 103
    :goto_c0
    return-void
.end method
