.class final Ldev/flexy/controlcenter/NcFollow;
.super Ljava/lang/Object;
.source "NcFollow.java"


# static fields
.field private static final RT:[J

.field private static final RX:[F

.field private static active:Z

.field private static drop:Z

.field private static offX:F

.field private static offY:F

.field private static samples:I

.field private static slider:[Ljava/lang/Object;

.field private static startX:F

.field private static taken:Z

.field private static vt:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 23
    const/4 v0, 0x6

    new-array v1, v0, [F

    sput-object v1, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    .line 24
    new-array v0, v0, [J

    sput-object v0, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method private static field(Landroid/view/View;Ljava/lang/String;)F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 202
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 203
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result p0

    return p0
.end method

.method private static notifCenter()Landroid/view/View;
    .registers 3

    .line 191
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "dev.flexy.controlcenter.NotifCenter"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "self"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 192
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 193
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 194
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

    .line 195
    :catchall_22
    move-exception v1

    .line 196
    return-object v0
.end method

.method private static offsets(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 4

    .line 208
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 209
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 210
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p0

    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v1, v1

    sub-float/2addr p0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr p0, v1

    sput p0, Ldev/flexy/controlcenter/NcFollow;->offX:F

    .line 211
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-float v0, v0

    sub-float/2addr p0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p0, p1

    sput p0, Ldev/flexy/controlcenter/NcFollow;->offY:F

    .line 212
    return-void
.end method

.method private static rawVelocity()F
    .registers 11

    .line 216
    sget v0, Ldev/flexy/controlcenter/NcFollow;->samples:I

    sget-object v1, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 217
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_e

    .line 218
    return v2

    .line 220
    :cond_e
    sget v1, Ldev/flexy/controlcenter/NcFollow;->samples:I

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    sget-object v4, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    array-length v4, v4

    rem-int/2addr v1, v4

    .line 221
    nop

    .line 222
    move v5, v1

    move v4, v3

    :goto_19
    if-ge v4, v0, :cond_37

    .line 223
    sget v5, Ldev/flexy/controlcenter/NcFollow;->samples:I

    sub-int/2addr v5, v3

    sub-int/2addr v5, v4

    sget-object v6, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    array-length v6, v6

    rem-int/2addr v5, v6

    .line 224
    nop

    .line 225
    sget-object v6, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    aget-wide v7, v6, v1

    sget-object v6, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    aget-wide v9, v6, v5

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x64

    cmp-long v6, v7, v9

    if-ltz v6, :cond_34

    .line 226
    goto :goto_37

    .line 222
    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 229
    :cond_37
    :goto_37
    sget-object v0, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    aget-wide v3, v0, v1

    sget-object v0, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    aget-wide v6, v0, v5

    sub-long/2addr v3, v6

    .line 230
    const-wide/16 v6, 0x0

    cmp-long v0, v3, v6

    if-gtz v0, :cond_47

    goto :goto_56

    :cond_47
    sget-object v0, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    aget v0, v0, v5

    sget-object v2, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    aget v1, v2, v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    long-to-float v1, v3

    div-float v2, v0, v1

    :goto_56
    return v2
.end method

.method private static reset()V
    .registers 2

    .line 151
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/NcFollow;->active:Z

    .line 152
    sput-boolean v0, Ldev/flexy/controlcenter/NcFollow;->drop:Z

    .line 153
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    .line 154
    sget-object v1, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_13

    .line 155
    sget-object v1, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    .line 156
    sput-object v0, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    .line 158
    :cond_13
    return-void
.end method

.method static route(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    .line 164
    sget-boolean v0, Ldev/flexy/controlcenter/NcFollow;->active:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 165
    return v1

    .line 167
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_10

    .line 168
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->reset()V

    .line 169
    return v1

    .line 171
    :cond_10
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->notifCenter()Landroid/view/View;

    move-result-object v0

    .line 172
    if-nez v0, :cond_1a

    .line 173
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->reset()V

    .line 174
    return v1

    .line 176
    :cond_1a
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 178
    const/4 v2, 0x2

    :try_start_1f
    new-array v3, v2, [I

    .line 179
    new-array v2, v2, [I

    .line 180
    invoke-virtual {p0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 181
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 182
    aget p0, v3, v1

    aget v1, v2, v1

    sub-int/2addr p0, v1

    int-to-float p0, p0

    const/4 v1, 0x1

    aget v3, v3, v1

    aget v1, v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    invoke-virtual {p1, p0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 183
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/NcFollow;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_3d
    .catchall {:try_start_1f .. :try_end_3d} :catchall_41

    .line 185
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 183
    return p0

    .line 185
    :catchall_41
    move-exception p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 186
    throw p0
.end method

.method static start(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 14

    .line 33
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "downX"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/NcFollow;->field(Landroid/view/View;Ljava/lang/String;)F

    move-result v1

    .line 34
    const-string v2, "downY"

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/NcFollow;->field(Landroid/view/View;Ljava/lang/String;)F

    move-result v2

    .line 35
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v3, v1

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v4

    mul-float/2addr v3, v4

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    const/4 v4, 0x1

    if-gez v3, :cond_1f

    move v3, v4

    goto :goto_20

    :cond_1f
    move v3, v0

    .line 36
    :goto_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v1

    invoke-static {p0, p1, v5}, Ldev/flexy/controlcenter/FingerSwitch;->startToQs(Landroid/view/View;Landroid/view/MotionEvent;F)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_35

    .line 38
    sput-boolean v4, Ldev/flexy/controlcenter/NcFollow;->active:Z

    .line 39
    sput-boolean v4, Ldev/flexy/controlcenter/NcFollow;->drop:Z

    .line 40
    sput-boolean v0, Ldev/flexy/controlcenter/NcFollow;->taken:Z

    .line 41
    sput-object v6, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    .line 42
    return-void

    .line 44
    :cond_35
    if-eqz v3, :cond_3e

    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->dropToQs()Z

    move-result v5

    if-eqz v5, :cond_3e

    .line 46
    return-void

    .line 48
    :cond_3e
    if-eqz v3, :cond_d9

    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->running()Z

    move-result v3

    if-eqz v3, :cond_48

    goto/16 :goto_d9

    .line 52
    :cond_48
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcFollow;->offsets(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 53
    invoke-static {}, Ldev/flexy/controlcenter/NcLayout;->restoreNow()V

    .line 54
    sput-boolean v4, Ldev/flexy/controlcenter/NcFollow;->active:Z

    .line 55
    sput-boolean v0, Ldev/flexy/controlcenter/NcFollow;->taken:Z

    .line 56
    sput-object v6, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    .line 57
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v5, v1

    sub-float/2addr v3, v5

    sput v3, Ldev/flexy/controlcenter/NcFollow;->startX:F

    .line 58
    sput v0, Ldev/flexy/controlcenter/NcFollow;->samples:I

    .line 59
    sget-object v3, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    if-eqz v3, :cond_6b

    .line 60
    sget-object v3, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->recycle()V

    .line 62
    :cond_6b
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    .line 63
    sget-object v3, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v3, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 65
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v3, v5

    add-float/2addr v1, v3

    .line 66
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sub-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 67
    const/4 v3, 0x2

    new-array v3, v3, [I

    .line 68
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 69
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canSlide()Z

    move-result v5

    if-eqz v5, :cond_bc

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    aget v5, v3, v0

    int-to-float v5, v5

    sub-float v10, v1, v5

    aget v1, v3, v4

    int-to-float v1, v1

    sub-float v11, v2, v1

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/PanelSwitch;->begin(JJFF)Z

    move-result v1

    if-eqz v1, :cond_bc

    .line 70
    sget v1, Ldev/flexy/controlcenter/NcFollow;->offX:F

    sget v2, Ldev/flexy/controlcenter/NcFollow;->offY:F

    invoke-static {p1, v1, v2}, Ldev/flexy/controlcenter/PanelSwitch;->intercept(Landroid/view/MotionEvent;FF)Z

    move-result p1

    sput-boolean p1, Ldev/flexy/controlcenter/NcFollow;->taken:Z

    .line 72
    :cond_bc
    sget-boolean p1, Ldev/flexy/controlcenter/NcFollow;->taken:Z

    if-nez p1, :cond_c6

    .line 73
    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->slider()[Ljava/lang/Object;

    move-result-object p1

    sput-object p1, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    .line 75
    :cond_c6
    sget-boolean p1, Ldev/flexy/controlcenter/NcFollow;->taken:Z

    if-nez p1, :cond_d5

    sget-object p1, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    if-eqz p1, :cond_cf

    goto :goto_d5

    .line 78
    :cond_cf
    sput-boolean v0, Ldev/flexy/controlcenter/NcFollow;->active:Z

    .line 79
    invoke-static {p0}, Ldev/flexy/controlcenter/NcSwitch;->toQs(Landroid/view/View;)V

    goto :goto_d8

    .line 76
    :cond_d5
    :goto_d5
    invoke-static {}, Ldev/flexy/controlcenter/TileDrop;->dropIn()V

    .line 85
    :goto_d8
    goto :goto_e8

    .line 49
    :cond_d9
    :goto_d9
    invoke-static {p0}, Ldev/flexy/controlcenter/NcSwitch;->toQs(Landroid/view/View;)V
    :try_end_dc
    .catchall {:try_start_1 .. :try_end_dc} :catchall_dd

    .line 50
    return-void

    .line 81
    :catchall_dd
    move-exception p1

    .line 82
    const-string v1, "nc follow"

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    sput-boolean v0, Ldev/flexy/controlcenter/NcFollow;->active:Z

    .line 84
    invoke-static {p0}, Ldev/flexy/controlcenter/NcSwitch;->toQs(Landroid/view/View;)V

    .line 86
    :goto_e8
    return-void
.end method

.method static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 13

    .line 90
    sget-boolean v0, Ldev/flexy/controlcenter/NcFollow;->active:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 91
    return v1

    .line 93
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 94
    if-nez v0, :cond_10

    .line 96
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->reset()V

    .line 97
    return v1

    .line 99
    :cond_10
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq v0, v3, :cond_19

    if-ne v0, v2, :cond_17

    goto :goto_19

    :cond_17
    move v4, v1

    goto :goto_1a

    :cond_19
    :goto_19
    move v4, v3

    .line 100
    :goto_1a
    sget-boolean v5, Ldev/flexy/controlcenter/NcFollow;->drop:Z

    if-eqz v5, :cond_2e

    .line 102
    :try_start_1e
    invoke-static {p1}, Ldev/flexy/controlcenter/FingerSwitch;->touch(Landroid/view/MotionEvent;)V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    .line 105
    goto :goto_28

    .line 103
    :catchall_22
    move-exception p0

    .line 104
    const-string p1, "nc follow drop"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 106
    :goto_28
    if-eqz v4, :cond_2d

    .line 107
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->reset()V

    .line 109
    :cond_2d
    return v3

    .line 112
    :cond_2e
    :try_start_2e
    sget-object v5, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    if-eqz v5, :cond_37

    .line 113
    sget-object v5, Ldev/flexy/controlcenter/NcFollow;->vt:Landroid/view/VelocityTracker;

    invoke-virtual {v5, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 115
    :cond_37
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/NcFollow;->offsets(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 116
    sget-boolean v5, Ldev/flexy/controlcenter/NcFollow;->taken:Z

    if-eqz v5, :cond_47

    .line 117
    sget p0, Ldev/flexy/controlcenter/NcFollow;->offX:F

    sget v0, Ldev/flexy/controlcenter/NcFollow;->offY:F

    invoke-static {p1, p0, v0}, Ldev/flexy/controlcenter/PanelSpring;->touch(Landroid/view/MotionEvent;FF)V

    goto/16 :goto_f3

    .line 118
    :cond_47
    sget-object v5, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    if-eqz v5, :cond_e2

    .line 121
    sget-object v5, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    aget-object v2, v5, v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 122
    sget v5, Ldev/flexy/controlcenter/NcFollow;->startX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    sub-float/2addr v5, v6

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v6

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 123
    sget-object v7, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    sget v8, Ldev/flexy/controlcenter/NcFollow;->samples:I

    sget-object v9, Ldev/flexy/controlcenter/NcFollow;->RX:[F

    array-length v9, v9

    rem-int/2addr v8, v9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v9

    aput v9, v7, v8

    .line 124
    sget-object v7, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    sget v8, Ldev/flexy/controlcenter/NcFollow;->samples:I

    sget-object v9, Ldev/flexy/controlcenter/NcFollow;->RT:[J

    array-length v9, v9

    rem-int/2addr v8, v9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v9

    aput-wide v9, v7, v8

    .line 125
    sget p1, Ldev/flexy/controlcenter/NcFollow;->samples:I

    add-int/2addr p1, v3

    sput p1, Ldev/flexy/controlcenter/NcFollow;->samples:I

    .line 126
    cmpl-float p1, v5, v6

    if-lez p1, :cond_9d

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr v2, p1

    invoke-static {p0}, Ldev/flexy/controlcenter/NcFollow;->travel(Landroid/view/View;)F

    move-result p1

    div-float p1, v5, p1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float/2addr p1, v2

    add-float v6, v2, p1

    .line 127
    :cond_9d
    if-nez v4, :cond_a5

    .line 128
    sget-object p0, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    invoke-static {p0, v6, v3}, Ldev/flexy/controlcenter/NcSwitch;->slideTo([Ljava/lang/Object;FZ)V

    goto :goto_f2

    .line 130
    :cond_a5
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->rawVelocity()F

    move-result p1

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v2

    mul-float/2addr p1, v2

    .line 131
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 132
    const/high16 v7, 0x42dc0000    # 110.0f

    mul-float/2addr v2, v7

    .line 133
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p0, p0

    .line 134
    if-ne v0, v3, :cond_dc

    cmpl-float v0, v5, v2

    if-lez v0, :cond_d3

    const v0, -0x41666666    # -0.3f

    mul-float/2addr p0, v0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_dc

    goto :goto_db

    :cond_d3
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p0, v0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_dc

    :goto_db
    move v1, v3

    .line 136
    :cond_dc
    sget-object p0, Ldev/flexy/controlcenter/NcFollow;->slider:[Ljava/lang/Object;

    invoke-static {p0, v6, v1, p1}, Ldev/flexy/controlcenter/NcSwitch;->finish([Ljava/lang/Object;FZF)V

    goto :goto_f2

    .line 138
    :cond_e2
    const/4 p0, 0x2

    if-ne v0, p0, :cond_f2

    sget p0, Ldev/flexy/controlcenter/NcFollow;->offX:F

    sget v0, Ldev/flexy/controlcenter/NcFollow;->offY:F

    invoke-static {p1, p0, v0}, Ldev/flexy/controlcenter/PanelSwitch;->intercept(Landroid/view/MotionEvent;FF)Z

    move-result p0

    if-eqz p0, :cond_f2

    .line 139
    sput-boolean v3, Ldev/flexy/controlcenter/NcFollow;->taken:Z
    :try_end_f1
    .catchall {:try_start_2e .. :try_end_f1} :catchall_f4

    goto :goto_f3

    .line 138
    :cond_f2
    :goto_f2
    nop

    .line 143
    :goto_f3
    goto :goto_fa

    .line 141
    :catchall_f4
    move-exception p0

    .line 142
    const-string p1, "nc follow touch"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 144
    :goto_fa
    if-eqz v4, :cond_ff

    .line 145
    invoke-static {}, Ldev/flexy/controlcenter/NcFollow;->reset()V

    .line 147
    :cond_ff
    return v3
.end method

.method private static travel(Landroid/view/View;)F
    .registers 5

    .line 235
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p0, p0

    .line 237
    :try_start_9
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 238
    if-eqz v0, :cond_35

    .line 239
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "frameX"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 240
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 241
    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 242
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 243
    const/4 v3, 0x0

    aget v2, v2, v3

    int-to-float v2, v2

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v0
    :try_end_2b
    .catchall {:try_start_9 .. :try_end_2b} :catchall_36

    add-float/2addr v2, v0

    sub-float v0, p0, v2

    .line 244
    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_35

    .line 245
    return v0

    .line 250
    :cond_35
    goto :goto_37

    .line 248
    :catchall_36
    move-exception v0

    .line 251
    :goto_37
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    return p0
.end method
