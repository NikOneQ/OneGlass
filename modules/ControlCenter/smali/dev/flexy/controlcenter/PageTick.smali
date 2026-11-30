.class final Ldev/flexy/controlcenter/PageTick;
.super Ljava/lang/Object;
.source "PageTick.java"


# static fields
.field private static final PHYSICAL:Landroid/os/VibrationAttributes;

.field static final TAP_MS:J = 0x8L

.field static final TURN_AMPLITUDE:[I

.field static final TURN_MS:[J

.field private static effect:Landroid/os/VibrationEffect;

.field private static failed:Z

.field private static prepared:Z

.field private static vibrator:Landroid/os/Vibrator;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 24
    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_22

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->TURN_MS:[J

    .line 25
    const/16 v0, 0x3c

    const/16 v1, 0x19

    const/16 v2, 0x28

    const/16 v3, 0x4b

    const/16 v4, 0x64

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->TURN_AMPLITUDE:[I

    .line 29
    nop

    .line 30
    const/16 v0, 0x22

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->PHYSICAL:Landroid/os/VibrationAttributes;

    .line 29
    return-void

    :array_22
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

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method private static prepare(Landroid/content/Context;)V
    .registers 5

    .line 69
    nop

    .line 70
    const-class v0, Landroid/os/VibratorManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    .line 71
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v0

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 72
    :goto_11
    if-nez v0, :cond_1c

    const-class v0, Landroid/os/Vibrator;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/os/Vibrator;

    .line 73
    :cond_1c
    if-eqz v0, :cond_62

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_62

    .line 78
    :cond_25
    invoke-virtual {v0}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result p0

    const/4 v1, -0x1

    if-eqz p0, :cond_39

    .line 79
    sget-object p0, Ldev/flexy/controlcenter/PageTick;->TURN_MS:[J

    sget-object v2, Ldev/flexy/controlcenter/PageTick;->TURN_AMPLITUDE:[I

    invoke-static {p0, v2, v1}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 80
    const-string p0, "page turn, 38 ms rising to 100"

    goto :goto_43

    .line 82
    :cond_39
    const-wide/16 v2, 0x8

    invoke-static {v2, v3, v1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 83
    const-string p0, "8 ms tap (no amplitude control)"

    .line 85
    :goto_43
    sput-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page tick: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", physical emulation"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 87
    return-void

    .line 74
    :cond_62
    :goto_62
    const-string p0, "page tick: no vibrator, the view\'s haptic instead"

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 75
    return-void
.end method

.method static tick(Landroid/view/View;)V
    .registers 5

    .line 40
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->prepared:Z

    const/4 v1, 0x1

    if-nez v0, :cond_15

    .line 41
    sput-boolean v1, Ldev/flexy/controlcenter/PageTick;->prepared:Z

    .line 43
    :try_start_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->prepare(Landroid/content/Context;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_f

    .line 46
    goto :goto_15

    .line 44
    :catchall_f
    move-exception v0

    .line 45
    const-string v2, "page tick: no vibrator"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    :cond_15
    :goto_15
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    .line 49
    sget-object v2, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 50
    if-eqz v0, :cond_2f

    if-eqz v2, :cond_2f

    .line 52
    :try_start_1d
    sget-object v3, Ldev/flexy/controlcenter/PageTick;->PHYSICAL:Landroid/os/VibrationAttributes;

    invoke-virtual {v0, v2, v3}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_23

    .line 53
    return-void

    .line 54
    :catchall_23
    move-exception v0

    .line 55
    sget-boolean v2, Ldev/flexy/controlcenter/PageTick;->failed:Z

    if-nez v2, :cond_2f

    .line 56
    sput-boolean v1, Ldev/flexy/controlcenter/PageTick;->failed:Z

    .line 57
    const-string v1, "page tick: vibrate failed, the view\'s haptic instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 62
    :cond_2f
    const/4 v0, 0x4

    :try_start_30
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    .line 65
    goto :goto_35

    .line 63
    :catchall_34
    move-exception p0

    .line 66
    :goto_35
    return-void
.end method
