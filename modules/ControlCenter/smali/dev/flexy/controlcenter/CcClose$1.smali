.class Ldev/flexy/controlcenter/CcClose$1;
.super Ljava/lang/Object;
.source "CcClose.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/CcClose;->setLift(Ldev/flexy/controlcenter/CCView;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$at:J

.field final synthetic val$cc:Ldev/flexy/controlcenter/CCView;

.field final synthetic val$main:Landroid/os/Handler;


# direct methods
.method constructor <init>(JLandroid/os/Handler;Ldev/flexy/controlcenter/CCView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 173
    iput-wide p1, p0, Ldev/flexy/controlcenter/CcClose$1;->val$at:J

    iput-object p3, p0, Ldev/flexy/controlcenter/CcClose$1;->val$main:Landroid/os/Handler;

    iput-object p4, p0, Ldev/flexy/controlcenter/CcClose$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 178
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1c

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/CcClose$1;->val$at:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_1c

    .line 179
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$1;->val$main:Landroid/os/Handler;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 180
    return-void

    .line 182
    :cond_1c
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    # invokes: Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/CcClose;->access$000(Ldev/flexy/controlcenter/CCView;)V

    .line 183
    return-void
.end method
