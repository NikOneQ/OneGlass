.class Ldev/flexy/controlcenter/NotifCenter$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/NotifCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 253
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 254
    if-eqz v0, :cond_19

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 255
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->reload()V
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$200(Ldev/flexy/controlcenter/NotifCenter;)V

    .line 256
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    goto :goto_1f

    .line 257
    :cond_19
    if-eqz v0, :cond_1f

    .line 258
    const/4 v1, 0x1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->stale:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$302(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 260
    :cond_1f
    :goto_1f
    return-void
.end method
