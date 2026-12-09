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


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/CCView;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Ldev/flexy/controlcenter/CcClose$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    iput-wide p2, p0, Ldev/flexy/controlcenter/CcClose$1;->val$at:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 176
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/CcClose$1;->val$at:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_1d

    .line 177
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    const-wide/16 v1, 0x96

    invoke-virtual {v0, p0, v1, v2}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 178
    return-void

    .line 180
    :cond_1d
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$1;->val$cc:Ldev/flexy/controlcenter/CCView;

    # invokes: Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/CcClose;->access$000(Ldev/flexy/controlcenter/CCView;)V

    .line 181
    return-void
.end method
