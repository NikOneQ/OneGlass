.class Ldev/flexy/controlcenter/LegacyQs$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "LegacyQs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/LegacyQs;->hookSlideFallback(Ljava/lang/ClassLoader;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 218
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5

    .prologue
    .line 227
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/LegacyQs;->adapterSlid:Z

    if-nez v0, :cond_13

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_13

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/Float;

    if-nez v0, :cond_14

    .line 235
    :cond_13
    :goto_13
    return-void

    .line 231
    :cond_14
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    # invokes: Ldev/flexy/controlcenter/LegacyQs;->draggedSlide(Ljava/lang/Object;F)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/LegacyQs;->access$000(Ljava/lang/Object;F)V
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_24} :catch_25

    goto :goto_13

    .line 232
    :catch_25
    move-exception v0

    .line 233
    const-string v1, "slide fallback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    .prologue
    .line 221
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/LegacyQs;->adapterSlid:Z

    .line 222
    return-void
.end method
