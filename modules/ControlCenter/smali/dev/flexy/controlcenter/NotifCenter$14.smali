.class Ldev/flexy/controlcenter/NotifCenter$14;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->watchControlCenter(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$until:J


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;J)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3688
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-wide p2, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$until:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 3691
    nop

    .line 3693
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 3696
    goto :goto_8

    .line 3694
    :catchall_6
    move-exception v0

    .line 3695
    const/4 v0, 0x0

    .line 3697
    :goto_8
    if-eqz v0, :cond_15

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    .line 3698
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->replayControlCenter()V
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$3500()V

    goto :goto_26

    .line 3699
    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$until:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_26

    .line 3700
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-wide v1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$until:J

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->watchControlCenter(J)V
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$3600(Ldev/flexy/controlcenter/NotifCenter;J)V

    .line 3702
    :cond_26
    :goto_26
    return-void
.end method
