.class final Ldev/flexy/controlcenter/SimSignal$Listener;
.super Landroid/telephony/TelephonyCallback;
.source "SimSignal.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$SignalStrengthsListener;
.implements Landroid/telephony/TelephonyCallback$ServiceStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/SimSignal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Listener"
.end annotation


# instance fields
.field private final sub:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .prologue
    .line 109
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 110
    iput p1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    .line 111
    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 6

    .prologue
    const/4 v3, -0x1

    const/4 v0, 0x0

    .line 135
    if-eqz p1, :cond_b

    .line 136
    :try_start_4
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-nez v1, :cond_b

    const/4 v0, 0x1

    .line 137
    :cond_b
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    # getter for: Ldev/flexy/controlcenter/SimSignal;->subA:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$000()I

    move-result v2

    if-ne v1, v2, :cond_37

    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    if-eq v1, v3, :cond_37

    .line 138
    # getter for: Ldev/flexy/controlcenter/SimSignal;->serviceA:Z
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$200()Z

    move-result v1

    if-ne v0, v1, :cond_1e

    .line 149
    :cond_1d
    :goto_1d
    return-void

    .line 139
    :cond_1e
    # setter for: Ldev/flexy/controlcenter/SimSignal;->serviceA:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/SimSignal;->access$202(Z)Z

    .line 140
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    const/4 v2, 0x0

    # getter for: Ldev/flexy/controlcenter/SimSignal;->levelA:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$100()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2, v0}, Ldev/flexy/controlcenter/Controls;->simSignalChanged(IIZ)V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_2f} :catch_30

    goto :goto_1d

    .line 146
    :catch_30
    move-exception v0

    .line 147
    const-string v1, "sim service state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1d

    .line 141
    :cond_37
    :try_start_37
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    # getter for: Ldev/flexy/controlcenter/SimSignal;->subB:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$300()I

    move-result v2

    if-ne v1, v2, :cond_1d

    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    if-eq v1, v3, :cond_1d

    .line 142
    # getter for: Ldev/flexy/controlcenter/SimSignal;->serviceB:Z
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$500()Z

    move-result v1

    if-eq v0, v1, :cond_1d

    .line 143
    # setter for: Ldev/flexy/controlcenter/SimSignal;->serviceB:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/SimSignal;->access$502(Z)Z

    .line 144
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    const/4 v2, 0x0

    # getter for: Ldev/flexy/controlcenter/SimSignal;->levelB:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$400()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2, v0}, Ldev/flexy/controlcenter/Controls;->simSignalChanged(IIZ)V
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_5a} :catch_30

    goto :goto_1d
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    const/4 v3, -0x1

    .line 116
    if-eqz p1, :cond_12

    const/4 v0, 0x0

    const/4 v1, 0x4

    :try_start_6
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 117
    :cond_12
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    # getter for: Ldev/flexy/controlcenter/SimSignal;->subA:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$000()I

    move-result v2

    if-ne v1, v2, :cond_39

    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    if-eq v1, v3, :cond_39

    .line 118
    # getter for: Ldev/flexy/controlcenter/SimSignal;->levelA:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$100()I

    move-result v1

    if-ne v0, v1, :cond_25

    .line 129
    :cond_24
    :goto_24
    return-void

    .line 119
    :cond_25
    # setter for: Ldev/flexy/controlcenter/SimSignal;->levelA:I
    invoke-static {v0}, Ldev/flexy/controlcenter/SimSignal;->access$102(I)I

    .line 120
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    # getter for: Ldev/flexy/controlcenter/SimSignal;->serviceA:Z
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$200()Z

    move-result v2

    invoke-static {v1, v0, v2}, Ldev/flexy/controlcenter/Controls;->simSignalChanged(IIZ)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_31} :catch_32

    goto :goto_24

    .line 126
    :catch_32
    move-exception v0

    .line 127
    const-string v1, "sim signal"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_24

    .line 121
    :cond_39
    :try_start_39
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    # getter for: Ldev/flexy/controlcenter/SimSignal;->subB:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$300()I

    move-result v2

    if-ne v1, v2, :cond_24

    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    if-eq v1, v3, :cond_24

    .line 122
    # getter for: Ldev/flexy/controlcenter/SimSignal;->levelB:I
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$400()I

    move-result v1

    if-eq v0, v1, :cond_24

    .line 123
    # setter for: Ldev/flexy/controlcenter/SimSignal;->levelB:I
    invoke-static {v0}, Ldev/flexy/controlcenter/SimSignal;->access$402(I)I

    .line 124
    iget v1, p0, Ldev/flexy/controlcenter/SimSignal$Listener;->sub:I

    # getter for: Ldev/flexy/controlcenter/SimSignal;->serviceB:Z
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->access$500()Z

    move-result v2

    invoke-static {v1, v0, v2}, Ldev/flexy/controlcenter/Controls;->simSignalChanged(IIZ)V
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_57} :catch_32

    goto :goto_24
.end method
