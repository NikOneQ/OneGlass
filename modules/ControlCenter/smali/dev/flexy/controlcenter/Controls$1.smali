.class Ldev/flexy/controlcenter/Controls$1;
.super Ljava/lang/Object;
.source "Controls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Controls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 73
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/Controls;->hiddenPosted:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Controls;->access$002(Z)Z

    .line 75
    :try_start_4
    # getter for: Ldev/flexy/controlcenter/Controls;->visible:Z
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$100()Z

    move-result v0

    if-nez v0, :cond_16

    # getter for: Ldev/flexy/controlcenter/Controls;->dirty:Z
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$200()Z

    move-result v0

    if-eqz v0, :cond_16

    # getter for: Ldev/flexy/controlcenter/Controls;->main:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$300()Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_17

    .line 90
    :cond_16
    :goto_16
    return-void

    .line 76
    :cond_17
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 77
    # getter for: Ldev/flexy/controlcenter/Controls;->hiddenReadAt:J
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$400()J

    move-result-wide v2

    const-wide/16 v4, 0x3a98

    add-long/2addr v2, v4

    sub-long/2addr v2, v0

    .line 78
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_3c

    .line 79
    const/4 v0, 0x1

    # setter for: Ldev/flexy/controlcenter/Controls;->hiddenPosted:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Controls;->access$002(Z)Z

    .line 80
    # getter for: Ldev/flexy/controlcenter/Controls;->main:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$300()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_34} :catch_35

    goto :goto_16

    .line 87
    :catch_35
    move-exception v0

    .line 88
    const-string v1, "controls hidden read"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16

    .line 84
    :cond_3c
    :try_start_3c
    # invokes: Ldev/flexy/controlcenter/Controls;->screenOn()Z
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$500()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 85
    # setter for: Ldev/flexy/controlcenter/Controls;->hiddenReadAt:J
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Controls;->access$402(J)J

    .line 86
    # invokes: Ldev/flexy/controlcenter/Controls;->schedule()V
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->access$600()V
    :try_end_48
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_48} :catch_35

    goto :goto_16
.end method
