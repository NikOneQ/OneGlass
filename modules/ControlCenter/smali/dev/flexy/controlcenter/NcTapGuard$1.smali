.class Ldev/flexy/controlcenter/NcTapGuard$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "NcTapGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NcTapGuard;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 8

    .line 31
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FoldTouch;->ncShown()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 32
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 33
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 34
    # getter for: Ldev/flexy/controlcenter/NcTapGuard;->lastLog:J
    invoke-static {}, Ldev/flexy/controlcenter/NcTapGuard;->access$000()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long p1, v2, v4

    if-lez p1, :cond_22

    .line 35
    # setter for: Ldev/flexy/controlcenter/NcTapGuard;->lastLog:J
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NcTapGuard;->access$002(J)J

    .line 36
    const-string p1, "notification center: One UI\'s click on its hidden notification dropped"

    invoke-static {p1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 41
    :cond_22
    goto :goto_29

    .line 39
    :catchall_23
    move-exception p1

    .line 40
    const-string v0, "notification center: tap guard"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 42
    :goto_29
    return-void
.end method
