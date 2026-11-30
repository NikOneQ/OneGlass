.class Ldev/flexy/controlcenter/ShotGate$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "ShotGate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/ShotGate;->hookHandler(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 143
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .prologue
    .line 147
    :try_start_0
    # invokes: Ldev/flexy/controlcenter/ShotGate;->hold(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/ShotGate;->access$000(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 151
    :goto_3
    return-void

    .line 148
    :catch_4
    move-exception v0

    .line 149
    const-string v1, "shot: hold"

    # invokes: Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ShotGate;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
