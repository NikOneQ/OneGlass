.class final Ldev/flexy/controlcenter/PageTick;
.super Ljava/lang/Object;
.source "PageTick.java"


# static fields
.field static final CLICK_AMPLITUDE:I = 0x78

.field static final CLICK_MS:J = 0xcL

.field private static final MAIN:Landroid/os/Handler;

.field private static final PHYSICAL:Landroid/os/VibrationAttributes;

.field static final SAME_TOUCH_MS:J = 0x1eL

.field private static final SETTINGS:Landroid/net/Uri;

.field static final TAP_MS:J = 0x8L

.field static final TICK_AMPLITUDE:I = 0x5a

.field static final TICK_MS:J = 0x6L

.field static final TURN_AMPLITUDE:[I

.field static final TURN_MS:[J

.field private static final VALUES:Landroid/net/Uri;

.field private static amplitude:Z

.field private static app:Landroid/content/Context;

.field private static effect:Landroid/os/VibrationEffect;

.field private static failed:Z

.field private static lastTurn:J

.field private static on:Z

.field private static strength:I

.field private static style:I

.field private static touchToo:Z

.field private static vibrator:Landroid/os/Vibrator;

.field private static vibratorChecked:Z


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 37
    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_4c

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->TURN_MS:[J

    .line 38
    const/16 v0, 0x3c

    const/16 v1, 0x19

    const/16 v2, 0x28

    const/16 v3, 0x4b

    const/16 v4, 0x64

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->TURN_AMPLITUDE:[I

    .line 47
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->SETTINGS:Landroid/net/Uri;

    .line 48
    nop

    .line 49
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->VALUES:Landroid/net/Uri;

    .line 51
    nop

    .line 52
    const/16 v0, 0x22

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->PHYSICAL:Landroid/os/VibrationAttributes;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->MAIN:Landroid/os/Handler;

    .line 59
    const-wide/16 v0, -0x1e

    sput-wide v0, Ldev/flexy/controlcenter/PageTick;->lastTurn:J

    .line 61
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PageTick;->on:Z

    .line 62
    const/4 v1, 0x0

    sput v1, Ldev/flexy/controlcenter/PageTick;->style:I

    .line 63
    sput v4, Ldev/flexy/controlcenter/PageTick;->strength:I

    .line 64
    sput-boolean v0, Ldev/flexy/controlcenter/PageTick;->touchToo:Z

    return-void

    :array_4c
    .array-data 8
        0x6
        0x6
        0x8
        0x8
        0xa
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 35
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->load()V

    return-void
.end method

.method static synthetic access$100()I
    .registers 1

    .line 35
    sget v0, Ldev/flexy/controlcenter/PageTick;->style:I

    return v0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .line 35
    sput p0, Ldev/flexy/controlcenter/PageTick;->style:I

    return p0
.end method

.method static synthetic access$200()I
    .registers 1

    .line 35
    sget v0, Ldev/flexy/controlcenter/PageTick;->strength:I

    return v0
.end method

.method static synthetic access$202(I)I
    .registers 1

    .line 35
    sput p0, Ldev/flexy/controlcenter/PageTick;->strength:I

    return p0
.end method

.method static synthetic access$300(Landroid/os/VibrationEffect;Landroid/view/View;)V
    .registers 2

    .line 35
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PageTick;->play(Landroid/os/VibrationEffect;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$400()Landroid/net/Uri;
    .registers 1

    .line 35
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->VALUES:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$500()Z
    .registers 1

    .line 35
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->on:Z

    return v0
.end method

.method static synthetic access$502(Z)Z
    .registers 1

    .line 35
    sput-boolean p0, Ldev/flexy/controlcenter/PageTick;->on:Z

    return p0
.end method

.method static synthetic access$600()Z
    .registers 1

    .line 35
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->touchToo:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .registers 1

    .line 35
    sput-boolean p0, Ldev/flexy/controlcenter/PageTick;->touchToo:Z

    return p0
.end method

.method static synthetic access$702(Landroid/os/VibrationEffect;)Landroid/os/VibrationEffect;
    .registers 1

    .line 35
    sput-object p0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    return-object p0
.end method

.method static synthetic access$800()Landroid/os/Handler;
    .registers 1

    .line 35
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static attach(Landroid/view/View;)V
    .registers 4

    .line 72
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->app:Landroid/content/Context;

    if-eqz v0, :cond_5

    return-void

    .line 74
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 75
    if-eqz v0, :cond_10

    goto :goto_14

    :cond_10
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_14
    sput-object v0, Ldev/flexy/controlcenter/PageTick;->app:Landroid/content/Context;

    .line 76
    sget-object p0, Ldev/flexy/controlcenter/PageTick;->app:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/PageTick;->SETTINGS:Landroid/net/Uri;

    new-instance v1, Ldev/flexy/controlcenter/PageTick$1;

    sget-object v2, Ldev/flexy/controlcenter/PageTick;->MAIN:Landroid/os/Handler;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/PageTick$1;-><init>(Landroid/os/Handler;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 83
    sget-object p0, Ldev/flexy/controlcenter/PageTick;->app:Landroid/content/Context;

    new-instance v0, Ldev/flexy/controlcenter/PageTick$2;

    invoke-direct {v0}, Ldev/flexy/controlcenter/PageTick$2;-><init>()V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "dev.flexy.controlcenter.HAPTIC_TRY"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 90
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->load()V
    :try_end_3e
    .catchall {:try_start_5 .. :try_end_3e} :catchall_3f

    .line 93
    goto :goto_45

    .line 91
    :catchall_3f
    move-exception p0

    .line 92
    const-string v0, "page tick: settings not followed"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    :goto_45
    return-void
.end method

.method private static load()V
    .registers 3

    .line 187
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->app:Landroid/content/Context;

    .line 188
    if-nez v0, :cond_5

    return-void

    .line 189
    :cond_5
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ldev/flexy/controlcenter/PageTick$3;

    invoke-direct {v2, v0}, Ldev/flexy/controlcenter/PageTick$3;-><init>(Landroid/content/Context;)V

    const-string v0, "ControlCenterHaptics"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 215
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 216
    return-void
.end method

.method static make(II)Landroid/os/VibrationEffect;
    .registers 10

    .line 163
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->vibrator()Landroid/os/Vibrator;

    .line 164
    const/16 v0, 0xc8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0xa

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 165
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->amplitude:Z

    const/4 v1, -0x1

    const-wide/16 v2, 0x6

    const-wide/16 v4, 0xc

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-nez v0, :cond_2c

    .line 166
    if-ne p0, v7, :cond_22

    move-wide v2, v4

    goto :goto_27

    .line 167
    :cond_22
    if-ne p0, v6, :cond_25

    goto :goto_27

    :cond_25
    const-wide/16 v2, 0x8

    .line 168
    :goto_27
    invoke-static {v2, v3, v1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    .line 170
    :cond_2c
    if-ne p0, v7, :cond_39

    .line 171
    const/16 p0, 0x78

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PageTick;->scaled(IF)I

    move-result p0

    invoke-static {v4, v5, p0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    .line 173
    :cond_39
    if-ne p0, v6, :cond_46

    .line 174
    const/16 p0, 0x5a

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PageTick;->scaled(IF)I

    move-result p0

    invoke-static {v2, v3, p0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    .line 176
    :cond_46
    sget-object p0, Ldev/flexy/controlcenter/PageTick;->TURN_AMPLITUDE:[I

    array-length p0, p0

    new-array v0, p0, [I

    .line 177
    const/4 v2, 0x0

    :goto_4c
    if-ge v2, p0, :cond_5b

    sget-object v3, Ldev/flexy/controlcenter/PageTick;->TURN_AMPLITUDE:[I

    aget v3, v3, v2

    invoke-static {v3, p1}, Ldev/flexy/controlcenter/PageTick;->scaled(IF)I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4c

    .line 178
    :cond_5b
    sget-object p0, Ldev/flexy/controlcenter/PageTick;->TURN_MS:[J

    invoke-static {p0, v0, v1}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0
.end method

.method private static play(Landroid/os/VibrationEffect;Landroid/view/View;)V
    .registers 4

    .line 117
    invoke-static {}, Ldev/flexy/controlcenter/PageTick;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    .line 118
    if-eqz v0, :cond_1b

    if-eqz p0, :cond_1b

    .line 120
    :try_start_8
    sget-object v1, Ldev/flexy/controlcenter/PageTick;->PHYSICAL:Landroid/os/VibrationAttributes;

    invoke-virtual {v0, p0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_e

    .line 121
    return-void

    .line 122
    :catchall_e
    move-exception p0

    .line 123
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->failed:Z

    if-nez v0, :cond_1b

    .line 124
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/PageTick;->failed:Z

    .line 125
    const-string v0, "page tick: vibrate failed, the view\'s haptic instead"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    :cond_1b
    if-nez p1, :cond_1e

    return-void

    .line 131
    :cond_1e
    const/4 p0, 0x4

    :try_start_1f
    invoke-virtual {p1, p0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    .line 134
    goto :goto_24

    .line 132
    :catchall_23
    move-exception p0

    .line 135
    :goto_24
    return-void
.end method

.method private static scaled(IF)I
    .registers 2

    .line 182
    int-to-float p0, p0

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 p1, 0xff

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static tick(Landroid/view/View;)V
    .registers 2

    .line 98
    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->attach(Landroid/view/View;)V

    .line 99
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->on:Z

    if-eqz v0, :cond_a

    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->turn(Landroid/view/View;)V

    .line 100
    :cond_a
    return-void
.end method

.method static touch(Landroid/view/View;)V
    .registers 2

    .line 104
    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->attach(Landroid/view/View;)V

    .line 105
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->on:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->touchToo:Z

    if-eqz v0, :cond_e

    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->turn(Landroid/view/View;)V

    .line 106
    :cond_e
    return-void
.end method

.method private static turn(Landroid/view/View;)V
    .registers 7

    .line 109
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 110
    sget-wide v2, Ldev/flexy/controlcenter/PageTick;->lastTurn:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1e

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    return-void

    .line 111
    :cond_f
    sput-wide v0, Ldev/flexy/controlcenter/PageTick;->lastTurn:J

    .line 112
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    if-nez v0, :cond_1f

    sget v0, Ldev/flexy/controlcenter/PageTick;->style:I

    sget v1, Ldev/flexy/controlcenter/PageTick;->strength:I

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/PageTick;->make(II)Landroid/os/VibrationEffect;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 113
    :cond_1f
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/PageTick;->play(Landroid/os/VibrationEffect;Landroid/view/View;)V

    .line 114
    return-void
.end method

.method private static vibrator()Landroid/os/Vibrator;
    .registers 3

    .line 138
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->vibratorChecked:Z

    if-eqz v0, :cond_7

    sget-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    return-object v0

    .line 139
    :cond_7
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->app:Landroid/content/Context;

    .line 140
    const/4 v1, 0x0

    if-nez v0, :cond_d

    return-object v1

    .line 141
    :cond_d
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/PageTick;->vibratorChecked:Z

    .line 143
    nop

    .line 144
    :try_start_11
    const-class v2, Landroid/os/VibratorManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/VibratorManager;

    .line 145
    if-eqz v2, :cond_20

    invoke-virtual {v2}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v2

    goto :goto_21

    :cond_20
    move-object v2, v1

    .line 146
    :goto_21
    if-nez v2, :cond_2c

    const-class v2, Landroid/os/Vibrator;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/os/Vibrator;

    .line 147
    :cond_2c
    if-eqz v2, :cond_63

    invoke-virtual {v2}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v0

    if-nez v0, :cond_35

    goto :goto_63

    .line 151
    :cond_35
    invoke-virtual {v2}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/PageTick;->amplitude:Z

    .line 152
    sput-object v2, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page tick: vibrator"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Ldev/flexy/controlcenter/PageTick;->amplitude:Z

    if-eqz v1, :cond_4f

    const-string v1, " with"

    goto :goto_51

    :cond_4f
    const-string v1, " without"

    :goto_51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " amplitude control, physical emulation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 157
    goto :goto_6f

    .line 148
    :cond_63
    :goto_63
    const-string v0, "page tick: no vibrator, the view\'s haptic instead"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_68
    .catchall {:try_start_11 .. :try_end_68} :catchall_69

    .line 149
    return-object v1

    .line 155
    :catchall_69
    move-exception v0

    .line 156
    const-string v1, "page tick: no vibrator"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 158
    :goto_6f
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    return-object v0
.end method
