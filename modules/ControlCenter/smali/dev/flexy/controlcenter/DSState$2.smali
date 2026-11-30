.class Ldev/flexy/controlcenter/DSState$2;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "DSState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/DSState;->install()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 115
    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTorchModeChanged(Ljava/lang/String;Z)V
    .registers 5

    .prologue
    .line 128
    if-eqz p1, :cond_10

    :try_start_2
    # invokes: Ldev/flexy/controlcenter/DSState;->torchId()Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    # invokes: Ldev/flexy/controlcenter/DSState;->available(Z)V
    invoke-static {v0}, Ldev/flexy/controlcenter/DSState;->access$200(Z)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_11

    .line 132
    :cond_10
    :goto_10
    return-void

    .line 129
    :catch_11
    move-exception v0

    .line 130
    const-string v1, "ds: torch changed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method

.method public onTorchModeUnavailable(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 119
    if-eqz p1, :cond_10

    :try_start_2
    # invokes: Ldev/flexy/controlcenter/DSState;->torchId()Ljava/lang/String;
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x0

    # invokes: Ldev/flexy/controlcenter/DSState;->available(Z)V
    invoke-static {v0}, Ldev/flexy/controlcenter/DSState;->access$200(Z)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_10} :catch_11

    .line 123
    :cond_10
    :goto_10
    return-void

    .line 120
    :catch_11
    move-exception v0

    .line 121
    const-string v1, "ds: torch unavailable"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method
