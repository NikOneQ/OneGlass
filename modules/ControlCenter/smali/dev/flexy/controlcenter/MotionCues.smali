.class final Ldev/flexy/controlcenter/MotionCues;
.super Ljava/lang/Object;
.source "MotionCues.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/MotionCues$Dots;
    }
.end annotation


# static fields
.field static final AUTO:I = 0x2

.field static final OFF:I = 0x0

.field static final ON:I = 0x1

.field private static final PREFS:Ljava/lang/String; = "oneglass_motion_cues"

.field private static final SENSOR:Landroid/hardware/SensorEventListener;

.field private static avg:F

.field private static calmSince:J

.field private static ctx:Landroid/content/Context;

.field private static dots:Ldev/flexy/controlcenter/MotionCues$Dots;

.field private static h:Landroid/os/Handler;

.field private static lastTick:J

.field private static listening:Z

.field private static loaded:Z

.field private static mode:I

.field private static moving:Z

.field private static receiver:Z

.field private static screenOn:Z

.field private static shown:Z

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 33
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    .line 35
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    .line 234
    new-instance v0, Ldev/flexy/controlcenter/MotionCues$15;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MotionCues$15;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 2

    .line 27
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/MotionCues;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    return-void
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 27
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 27
    sput-boolean p0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    return p0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    return-void
.end method

.method static synthetic access$300()Z
    .registers 1

    .line 27
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    return v0
.end method

.method static synthetic access$400()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->listen()V

    return-void
.end method

.method static synthetic access$500()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->unlisten()V

    return-void
.end method

.method static synthetic access$600()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->showDots()V

    return-void
.end method

.method static synthetic access$700()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->hideDots()V

    return-void
.end method

.method static synthetic access$800(FFF)V
    .registers 3

    .line 27
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/MotionCues;->onAccel(FFF)V

    return-void
.end method

.method private static apply()V
    .registers 2

    .line 205
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->h:Landroid/os/Handler;

    if-nez v0, :cond_5

    .line 206
    return-void

    .line 208
    :cond_5
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->h:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$14;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$14;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 230
    return-void
.end method

.method private static hideDots()V
    .registers 2

    .line 367
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    if-eqz v0, :cond_1b

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    if-nez v0, :cond_9

    goto :goto_1b

    .line 370
    :cond_9
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    .line 372
    :try_start_c
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    sget-object v1, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_14

    .line 375
    goto :goto_1a

    .line 373
    :catchall_14
    move-exception v0

    .line 374
    const-string v1, "motion cues: remove"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 376
    :goto_1a
    return-void

    .line 368
    :cond_1b
    :goto_1b
    return-void
.end method

.method private static listen()V
    .registers 4

    .line 250
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    if-nez v0, :cond_2e

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_2e

    .line 253
    :cond_9
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 254
    if-nez v0, :cond_17

    const/4 v1, 0x0

    goto :goto_1d

    :cond_17
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 255
    :goto_1d
    if-nez v1, :cond_20

    .line 256
    return-void

    .line 258
    :cond_20
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    .line 259
    const-wide/16 v0, 0x0

    sput-wide v0, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    .line 260
    return-void

    .line 251
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 6

    .line 104
    new-instance v0, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Menu;-><init>()V

    invoke-virtual {v0, p0, p1}, Ldev/flexy/controlcenter/Menu;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 105
    const-string v0, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u0432 \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\u0435"

    const-string v1, "Automatically in a vehicle"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$11;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$11;-><init>()V

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$12;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$12;-><init>()V

    const-string v3, "motion"

    invoke-virtual {p1, v3, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 117
    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v1, "On"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$9;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$9;-><init>()V

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$10;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$10;-><init>()V

    invoke-virtual {p1, v3, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 128
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v1, "Off"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$7;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$7;-><init>()V

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$8;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$8;-><init>()V

    invoke-virtual {p1, v3, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 139
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;

    .line 140
    return-void
.end method

.method static mode()I
    .registers 3

    .line 145
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->loaded:Z

    if-nez v0, :cond_23

    .line 147
    :try_start_4
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 148
    if-eqz v0, :cond_1c

    .line 149
    const-string v1, "oneglass_motion_cues"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mode"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    .line 150
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->loaded:Z
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1d

    .line 154
    :cond_1c
    goto :goto_23

    .line 152
    :catchall_1d
    move-exception v0

    .line 153
    const-string v1, "motion cues: load"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 156
    :cond_23
    :goto_23
    sget v0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    return v0
.end method

.method static module(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 9

    .line 78
    new-instance v7, Ldev/flexy/controlcenter/ToggleModule;

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$5;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$5;-><init>()V

    new-instance v3, Ldev/flexy/controlcenter/MotionCues$6;

    invoke-direct {v3}, Ldev/flexy/controlcenter/MotionCues$6;-><init>()V

    const-string v5, "motion"

    const-string v6, "motion"

    const v4, -0xf57b01

    move-object v0, v7

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/ToggleModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Bool;Ldev/flexy/controlcenter/Fn$ModuleAction;ILjava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ldev/flexy/controlcenter/MotionCues$4;

    invoke-direct {p0}, Ldev/flexy/controlcenter/MotionCues$4;-><init>()V

    .line 88
    invoke-virtual {v7, p0}, Ldev/flexy/controlcenter/ToggleModule;->stateText(Ldev/flexy/controlcenter/Fn$Str;)Ldev/flexy/controlcenter/ToggleModule;

    move-result-object p0

    new-instance v0, Ldev/flexy/controlcenter/MotionCues$3;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MotionCues$3;-><init>()V

    .line 95
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/ToggleModule;->onHold(Ldev/flexy/controlcenter/Fn$ModuleAction;)Ldev/flexy/controlcenter/ToggleModule;

    move-result-object p0

    .line 78
    return-object p0
.end method

.method private static onAccel(FFF)V
    .registers 12

    .line 274
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 275
    sget-wide v2, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_10

    const v2, 0x3ca3d70a    # 0.02f

    goto :goto_1f

    :cond_10
    sget-wide v2, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3dcccccd    # 0.1f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 276
    :goto_1f
    sput-wide v0, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    .line 278
    nop

    .line 279
    nop

    .line 280
    nop

    .line 282
    const/4 v3, 0x0

    :try_start_25
    sget-object v6, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    if-eqz v6, :cond_30

    sget-object v6, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    goto :goto_31

    :cond_30
    const/4 v6, 0x0

    .line 283
    :goto_31
    if-eqz v6, :cond_38

    .line 284
    invoke-virtual {v6}, Landroid/view/Display;->getRotation()I

    move-result v6
    :try_end_37
    .catchall {:try_start_25 .. :try_end_37} :catchall_3a

    goto :goto_39

    .line 283
    :cond_38
    move v6, v3

    .line 288
    :goto_39
    goto :goto_3c

    .line 286
    :catchall_3a
    move-exception v6

    .line 287
    move v6, v3

    .line 289
    :goto_3c
    packed-switch v6, :pswitch_data_bc

    move v6, p0

    move v7, p1

    goto :goto_4d

    .line 299
    :pswitch_42
    nop

    .line 300
    neg-float v6, p0

    .line 301
    move v7, v6

    move v6, p1

    goto :goto_4d

    .line 295
    :pswitch_47
    neg-float v6, p0

    .line 296
    neg-float v7, p1

    .line 297
    goto :goto_4d

    .line 291
    :pswitch_4a
    neg-float v6, p1

    .line 292
    nop

    .line 293
    move v7, p0

    .line 305
    :goto_4d
    mul-float/2addr p0, p0

    mul-float/2addr p1, p1

    add-float/2addr p0, p1

    mul-float/2addr p2, p2

    add-float/2addr p0, p2

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    .line 306
    sget p1, Ldev/flexy/controlcenter/MotionCues;->mode:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_ad

    .line 308
    sget p1, Ldev/flexy/controlcenter/MotionCues;->avg:F

    sget p2, Ldev/flexy/controlcenter/MotionCues;->avg:F

    sub-float/2addr p0, p2

    const/high16 p2, 0x40800000    # 4.0f

    div-float p2, v2, p2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr p0, p2

    add-float/2addr p1, p0

    sput p1, Ldev/flexy/controlcenter/MotionCues;->avg:F

    .line 309
    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    if-nez p0, :cond_86

    sget p0, Ldev/flexy/controlcenter/MotionCues;->avg:F

    const p1, 0x3e99999a    # 0.3f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_86

    .line 310
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    .line 311
    sput-wide v4, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    .line 312
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    goto :goto_ad

    .line 313
    :cond_86
    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    if-eqz p0, :cond_ad

    .line 314
    sget p0, Ldev/flexy/controlcenter/MotionCues;->avg:F

    const p1, 0x3e0f5c29    # 0.14f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_ab

    .line 315
    sget-wide p0, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    cmp-long p0, p0, v4

    if-nez p0, :cond_9c

    .line 316
    sput-wide v0, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    goto :goto_ad

    .line 317
    :cond_9c
    sget-wide p0, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x3a98

    cmp-long p0, v0, p0

    if-lez p0, :cond_ad

    .line 318
    sput-boolean v3, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    .line 319
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    goto :goto_ad

    .line 322
    :cond_ab
    sput-wide v4, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    .line 326
    :cond_ad
    :goto_ad
    sget-object p0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    if-eqz p0, :cond_ba

    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    if-eqz p0, :cond_ba

    .line 327
    sget-object p0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-virtual {p0, v6, v7, v2}, Ldev/flexy/controlcenter/MotionCues$Dots;->feed(FFF)V

    .line 329
    :cond_ba
    return-void

    nop

    :pswitch_data_bc
    .packed-switch 0x1
        :pswitch_4a
        :pswitch_47
        :pswitch_42
    .end packed-switch
.end method

.method static register()V
    .registers 8

    .line 56
    :try_start_0
    new-instance v7, Ldev/flexy/controlcenter/Modules$Info;

    const-string v1, "motion"

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$1;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$1;-><init>()V

    const-string v3, "motion"

    sget-object v4, Ldev/flexy/controlcenter/Modules;->S1x1:[[I

    const-string v6, "motion"

    const/4 v5, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/Modules$Info;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Str;Ljava/lang/String;[[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ldev/flexy/controlcenter/MotionCues$2;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MotionCues$2;-><init>()V

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/Modules;->register(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Factory;)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    .line 69
    goto :goto_23

    .line 67
    :catchall_1d
    move-exception v0

    .line 68
    const-string v1, "motion cues: register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 71
    :goto_23
    :try_start_23
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->start()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    .line 74
    goto :goto_2d

    .line 72
    :catchall_27
    move-exception v0

    .line 73
    const-string v1, "motion cues: start"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 75
    :goto_2d
    return-void
.end method

.method static set(I)V
    .registers 4

    .line 160
    sput p0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    .line 161
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->loaded:Z

    .line 163
    const/4 v0, 0x0

    :try_start_6
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    .line 164
    if-eqz v1, :cond_1f

    .line 165
    const-string v2, "oneglass_motion_cues"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 166
    const-string v2, "mode"

    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_20

    .line 170
    :cond_1f
    goto :goto_26

    .line 168
    :catchall_20
    move-exception p0

    .line 169
    const-string v1, "motion cues: save"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 171
    :goto_26
    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    .line 172
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/MotionCues;->avg:F

    .line 173
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    .line 174
    return-void
.end method

.method private static showDots()V
    .registers 11

    .line 334
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    if-nez v0, :cond_75

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_75

    .line 337
    :cond_9
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_19

    .line 338
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    .line 340
    :cond_19
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    if-nez v0, :cond_26

    .line 341
    new-instance v0, Ldev/flexy/controlcenter/MotionCues$Dots;

    sget-object v1, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/MotionCues$Dots;-><init>(Landroid/content/Context;)V

    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    .line 343
    :cond_26
    const/16 v0, 0x7e1

    const/16 v1, 0x7df

    const/16 v2, 0x7d6

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    .line 344
    const/4 v1, 0x0

    :goto_31
    const/4 v2, 0x3

    if-ge v1, v2, :cond_74

    aget v9, v0, v1

    .line 346
    :try_start_36
    new-instance v10, Landroid/view/WindowManager$LayoutParams;

    const v7, 0x1000338

    const/4 v8, -0x3

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v3, v10

    move v6, v9

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 354
    iput v2, v10, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 355
    const-string v2, "OneGlassMotionCues"

    invoke-virtual {v10, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 356
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    sget-object v3, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-interface {v2, v3, v10}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    .line 358
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/MotionCues$Dots;->fadeIn()V
    :try_end_59
    .catchall {:try_start_36 .. :try_end_59} :catchall_5a

    .line 359
    return-void

    .line 360
    :catchall_5a
    move-exception v2

    .line 361
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "motion cues: window "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 344
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    .line 364
    :cond_74
    return-void

    .line 335
    :cond_75
    :goto_75
    return-void
.end method

.method private static start()V
    .registers 4

    .line 177
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 178
    if-eqz v0, :cond_50

    sget-boolean v1, Ldev/flexy/controlcenter/MotionCues;->receiver:Z

    if-eqz v1, :cond_b

    goto :goto_50

    .line 181
    :cond_b
    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    .line 182
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Ldev/flexy/controlcenter/MotionCues;->h:Landroid/os/Handler;

    .line 183
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/MotionCues;->receiver:Z

    .line 184
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 185
    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 186
    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 187
    new-instance v3, Ldev/flexy/controlcenter/MotionCues$13;

    invoke-direct {v3}, Ldev/flexy/controlcenter/MotionCues$13;-><init>()V

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 195
    :try_start_32
    const-string v2, "power"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 196
    if-eqz v0, :cond_45

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_45

    :cond_43
    const/4 v0, 0x0

    goto :goto_46

    :cond_45
    :goto_45
    move v0, v1

    :goto_46
    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z
    :try_end_48
    .catchall {:try_start_32 .. :try_end_48} :catchall_49

    .line 199
    goto :goto_4c

    .line 197
    :catchall_49
    move-exception v0

    .line 198
    sput-boolean v1, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    .line 200
    :goto_4c
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    .line 201
    return-void

    .line 179
    :cond_50
    :goto_50
    return-void
.end method

.method private static unlisten()V
    .registers 2

    .line 263
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    if-eqz v0, :cond_1e

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_1e

    .line 266
    :cond_9
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    .line 267
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 268
    if-eqz v0, :cond_1d

    .line 269
    sget-object v1, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 271
    :cond_1d
    return-void

    .line 264
    :cond_1e
    :goto_1e
    return-void
.end method
