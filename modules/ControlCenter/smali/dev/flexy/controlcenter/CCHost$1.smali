.class Ldev/flexy/controlcenter/CCHost$1;
.super Landroid/content/BroadcastReceiver;
.source "CCHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/CCHost;->watch(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 820
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .prologue
    .line 824
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 827
    const-string v0, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    # getter for: Ldev/flexy/controlcenter/CCHost;->shown:Z
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->access$000()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 828
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_46

    .line 833
    # getter for: Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->access$100()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 834
    if-eqz v0, :cond_2a

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->fits(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_2d

    :cond_2a
    invoke-static {v1}, Ldev/flexy/controlcenter/Backdrop;->forget(Ljava/lang/String;)V

    .line 835
    :cond_2d
    # getter for: Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->access$300()Landroid/os/Handler;

    move-result-object v0

    # getter for: Ldev/flexy/controlcenter/CCHost;->RECAPTURE:Ljava/lang/Runnable;
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->access$200()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 836
    # getter for: Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->access$300()Landroid/os/Handler;

    move-result-object v0

    # getter for: Ldev/flexy/controlcenter/CCHost;->RECAPTURE:Ljava/lang/Runnable;
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->access$200()Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 847
    :goto_45
    return-void

    .line 837
    :cond_46
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 840
    invoke-static {v1}, Ldev/flexy/controlcenter/Backdrop;->forgetScreen(Ljava/lang/String;)V
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_51} :catch_52

    goto :goto_45

    .line 844
    :catch_52
    move-exception v0

    .line 845
    const-string v1, "backdrop forget"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_45

    .line 842
    :cond_59
    :try_start_59
    invoke-static {v1}, Ldev/flexy/controlcenter/Backdrop;->forget(Ljava/lang/String;)V
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_5c} :catch_52

    goto :goto_45
.end method
