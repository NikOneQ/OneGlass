.class final Ldev/flexy/controlcenter/Signal$Listener;
.super Landroid/telephony/TelephonyCallback;
.source "Signal.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$SignalStrengthsListener;
.implements Landroid/telephony/TelephonyCallback$ServiceStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Signal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Listener"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/Signal$1;)V
    .registers 2

    .prologue
    .line 33
    invoke-direct {p0}, Ldev/flexy/controlcenter/Signal$Listener;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 4

    .prologue
    .line 53
    if-eqz p1, :cond_13

    .line 54
    :try_start_2
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x1

    .line 55
    :goto_9
    sget-boolean v1, Ldev/flexy/controlcenter/Controls;->inService:Z

    if-eq v0, v1, :cond_12

    .line 56
    sput-boolean v0, Ldev/flexy/controlcenter/Controls;->inService:Z

    .line 57
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->signalChanged()V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_12} :catch_15

    .line 62
    :cond_12
    :goto_12
    return-void

    .line 54
    :cond_13
    const/4 v0, 0x0

    goto :goto_9

    .line 59
    :catch_15
    move-exception v0

    .line 60
    const-string v1, "service state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .registers 4

    .prologue
    .line 39
    if-eqz p1, :cond_10

    :try_start_2
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v0

    .line 40
    :goto_6
    sget v1, Ldev/flexy/controlcenter/Controls;->cellLevel:I

    if-eq v0, v1, :cond_f

    .line 41
    sput v0, Ldev/flexy/controlcenter/Controls;->cellLevel:I

    .line 42
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->signalChanged()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_f} :catch_12

    .line 47
    :cond_f
    :goto_f
    return-void

    .line 39
    :cond_10
    const/4 v0, 0x0

    goto :goto_6

    .line 44
    :catch_12
    move-exception v0

    .line 45
    const-string v1, "signal"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method
