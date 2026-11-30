.class final Ldev/flexy/controlcenter/PageTick;
.super Ljava/lang/Object;
.source "PageTick.java"


# static fields
.field static final PULSE_AMPLITUDE:I = 0xaa

.field static final PULSE_MS:J = 0xfL

.field private static final TOUCH:Landroid/os/VibrationAttributes;

.field private static effect:Landroid/os/VibrationEffect;

.field private static prepared:Z

.field private static vibrator:Landroid/os/Vibrator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x12

    .line 25
    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->TOUCH:Landroid/os/VibrationAttributes;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static prepare(Landroid/content/Context;)V
    .registers 4

    .line 55
    const-class v0, Landroid/os/VibratorManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    if-eqz v0, :cond_f

    .line 56
    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    if-nez v0, :cond_1b

    .line 57
    const-class v0, Landroid/os/Vibrator;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/os/Vibrator;

    :cond_1b
    if-eqz v0, :cond_60

    .line 58
    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p0

    if-nez p0, :cond_24

    goto :goto_60

    :cond_24
    const/4 p0, 0x2

    .line 60
    filled-new-array {p0}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->areAllEffectsSupported([I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_39

    .line 62
    invoke-static {p0}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 63
    const-string p0, "the vibrator\'s tick"

    goto :goto_55

    .line 64
    :cond_39
    invoke-virtual {v0}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result p0

    const-wide/16 v1, 0xf

    if-eqz p0, :cond_4c

    const/16 p0, 0xaa

    .line 65
    invoke-static {v1, v2, p0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 66
    const-string p0, "15 ms at 170"

    goto :goto_55

    :cond_4c
    const/4 p0, -0x1

    .line 68
    invoke-static {v1, v2, p0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 69
    const-string p0, "15 ms"

    .line 71
    :goto_55
    sput-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    .line 72
    const-string v0, "page tick: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    :cond_60
    :goto_60
    return-void
.end method

.method static tick(Landroid/view/View;)V
    .registers 4

    .line 35
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->prepared:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    .line 36
    sput-boolean v0, Ldev/flexy/controlcenter/PageTick;->prepared:Z

    .line 37
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->prepare(Landroid/content/Context;)V

    .line 39
    :cond_e
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_1c

    sget-object v1, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    if-eqz v1, :cond_1c

    .line 40
    sget-object v2, Ldev/flexy/controlcenter/PageTick;->TOUCH:Landroid/os/VibrationAttributes;

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    :cond_1c
    const/4 v0, 0x4

    .line 47
    :try_start_1d
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_20

    :catchall_20
    return-void
.end method
