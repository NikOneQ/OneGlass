.class Ldev/flexy/controlcenter/NotifCenter$5;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->installHooks(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 509
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .line 512
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->self:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/NotifCenter;

    .line 513
    if-eqz v0, :cond_23

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->stack:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$1000()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_23

    .line 514
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 516
    :cond_23
    return-void
.end method
