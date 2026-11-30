.class Ldev/flexy/controlcenter/PopNotif$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "PopNotif.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PopNotif;->installHooks(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 207
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .prologue
    .line 215
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/PopNotif;->resetting:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$002(Z)Z

    .line 217
    :try_start_4
    # getter for: Ldev/flexy/controlcenter/PopNotif;->active:Z
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$100()Z

    move-result v0

    if-eqz v0, :cond_21

    # getter for: Ldev/flexy/controlcenter/PopNotif;->moving:Z
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$200()Z

    move-result v0

    if-nez v0, :cond_21

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_21

    .line 218
    # invokes: Ldev/flexy/controlcenter/PopNotif;->target()F
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$400()F

    move-result v0

    # setter for: Ldev/flexy/controlcenter/PopNotif;->x:F
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$302(F)F

    .line 219
    # invokes: Ldev/flexy/controlcenter/PopNotif;->push()V
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$500()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_21} :catch_22

    .line 224
    :cond_21
    :goto_21
    return-void

    .line 221
    :catch_22
    move-exception v0

    .line 222
    const-string v1, "after reset"

    # invokes: Ldev/flexy/controlcenter/PopNotif;->fail(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/PopNotif;->access$600(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_21
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    .prologue
    .line 210
    const/4 v0, 0x1

    # setter for: Ldev/flexy/controlcenter/PopNotif;->resetting:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$002(Z)Z

    .line 211
    return-void
.end method
