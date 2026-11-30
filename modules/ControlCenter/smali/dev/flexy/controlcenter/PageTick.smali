.class final Ldev/flexy/controlcenter/PageTick;
.super Ljava/lang/Object;
.source "PageTick.java"


# static fields
.field private static final DETENT:Landroid/os/VibrationAttributes;

.field static final PULSE_AMPLITUDE:I = 0xdc

.field static final PULSE_MS:J = 0x14L

.field private static effect:Landroid/os/VibrationEffect;

.field private static failed:Z

.field private static prepared:Z

.field private static vibrator:Landroid/os/Vibrator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    nop

    .line 27
    const/16 v0, 0x22

    invoke-static {v0}, Landroid/os/VibrationAttributes;->createForUsage(I)Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/PageTick;->DETENT:Landroid/os/VibrationAttributes;

    .line 26
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method private static prepare(Landroid/content/Context;)V
    .registers 5

    .line 66
    nop

    .line 67
    const-class v0, Landroid/os/VibratorManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    .line 68
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v0

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 69
    :goto_11
    if-nez v0, :cond_1c

    const-class v0, Landroid/os/Vibrator;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/os/Vibrator;

    .line 70
    :cond_1c
    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_5e

    .line 74
    :cond_25
    invoke-virtual {v0}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result p0

    .line 75
    nop

    .line 76
    if-eqz p0, :cond_2f

    const/16 v1, 0xdc

    goto :goto_30

    :cond_2f
    const/4 v1, -0x1

    .line 75
    :goto_30
    const-wide/16 v2, 0x14

    invoke-static {v2, v3, v1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 77
    sput-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page tick: 20 ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p0, :cond_4a

    const-string p0, " at 220"

    goto :goto_4c

    :cond_4a
    const-string p0, ""

    :goto_4c
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", physical emulation"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 80
    return-void

    .line 71
    :cond_5e
    :goto_5e
    const-string p0, "page tick: no vibrator, the view\'s haptic instead"

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 72
    return-void
.end method

.method static tick(Landroid/view/View;)V
    .registers 5

    .line 37
    sget-boolean v0, Ldev/flexy/controlcenter/PageTick;->prepared:Z

    const/4 v1, 0x1

    if-nez v0, :cond_15

    .line 38
    sput-boolean v1, Ldev/flexy/controlcenter/PageTick;->prepared:Z

    .line 40
    :try_start_7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/PageTick;->prepare(Landroid/content/Context;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_f

    .line 43
    goto :goto_15

    .line 41
    :catchall_f
    move-exception v0

    .line 42
    const-string v2, "page tick: no vibrator"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 45
    :cond_15
    :goto_15
    sget-object v0, Ldev/flexy/controlcenter/PageTick;->vibrator:Landroid/os/Vibrator;

    .line 46
    sget-object v2, Ldev/flexy/controlcenter/PageTick;->effect:Landroid/os/VibrationEffect;

    .line 47
    if-eqz v0, :cond_2f

    if-eqz v2, :cond_2f

    .line 49
    :try_start_1d
    sget-object v3, Ldev/flexy/controlcenter/PageTick;->DETENT:Landroid/os/VibrationAttributes;

    invoke-virtual {v0, v2, v3}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/os/VibrationAttributes;)V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_23

    .line 50
    return-void

    .line 51
    :catchall_23
    move-exception v0

    .line 52
    sget-boolean v2, Ldev/flexy/controlcenter/PageTick;->failed:Z

    if-nez v2, :cond_2f

    .line 53
    sput-boolean v1, Ldev/flexy/controlcenter/PageTick;->failed:Z

    .line 54
    const-string v2, "page tick: vibrate failed, the view\'s haptic instead"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 59
    :cond_2f
    :try_start_2f
    invoke-virtual {p0, v1}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    .line 62
    goto :goto_34

    .line 60
    :catchall_33
    move-exception p0

    .line 63
    :goto_34
    return-void
.end method
