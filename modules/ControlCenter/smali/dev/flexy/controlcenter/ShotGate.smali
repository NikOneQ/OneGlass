.class final Ldev/flexy/controlcenter/ShotGate;
.super Ljava/lang/Object;
.source "ShotGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/ShotGate$Held;
    }
.end annotation


# static fields
.field static final CAPTURE_PERMISSION:Ljava/lang/String; = "com.samsung.permission.CAPTURE"

.field static final CONTROL_WAIT_MS:J = 0x4b0L

.field static final EXECUTOR:Ljava/lang/String; = "com.samsung.android.capture.ScreenshotExecutor"

.field private static final FAILED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final HELD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ShotGate$Held;",
            ">;"
        }
    .end annotation
.end field

.field static final HOLD_MS:J = 0x384L

.field private static final MAIN:Landroid/os/Handler;

.field static final ORIGIN_QUICK_PANEL:I = 0x3

.field private static final RELEASE:Ljava/lang/Runnable;

.field private static final SEND:Ljava/lang/Runnable;

.field static final SETTLE_MS:J = 0xc8L

.field private static controlPending:Z

.field private static heldAt:J

.field private static hooked:Z

.field private static loggedCollapse:Z

.field private static loggedControl:Z

.field private static loggedHold:Z

.field private static loggedRelease:Z

.field private static shadeController:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    .line 77
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->shadeController:Ljava/lang/ref/WeakReference;

    .line 216
    invoke-static {}, Ldev/flexy/controlcenter/ShotGate$$Lambda$4;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->RELEASE:Ljava/lang/Runnable;

    .line 267
    invoke-static {}, Ldev/flexy/controlcenter/ShotGate$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    .line 305
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->FAILED:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    return-void
.end method

.method static synthetic access$000(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 1

    .prologue
    .line 47
    invoke-static {p0}, Ldev/flexy/controlcenter/ShotGate;->hold(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 47
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static collapseNow()V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 192
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->shadeController:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 194
    if-eqz v0, :cond_29

    .line 196
    :try_start_9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "instantCollapseShade"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1c} :catch_23

    .line 197
    const/4 v0, 0x1

    .line 202
    :goto_1d
    if-nez v0, :cond_22

    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 208
    :cond_22
    return-void

    .line 198
    :catch_23
    move-exception v0

    .line 199
    const-string v2, "shot: instantCollapseShade"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_29
    move v0, v1

    goto :goto_1d
.end method

.method static controlCenterShown()Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 160
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_7

    .line 162
    :cond_6
    :goto_6
    return v0

    .line 161
    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v1

    .line 162
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v0, 0x1

    goto :goto_6
.end method

.method private static failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .prologue
    .line 308
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->FAILED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 309
    :cond_b
    return-void
.end method

.method static fromControl()V
    .registers 4

    .prologue
    .line 248
    const/4 v0, 0x1

    :try_start_1
    sput-boolean v0, Ldev/flexy/controlcenter/ShotGate;->controlPending:Z

    .line 249
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 250
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 256
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2b

    .line 257
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 258
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 265
    :goto_2a
    return-void

    .line 260
    :cond_2b
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2e} :catch_2f

    goto :goto_2a

    .line 262
    :catch_2f
    move-exception v0

    .line 263
    const-string v1, "shot: control"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2a
.end method

.method private static hold(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 166
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_d

    .line 188
    :cond_c
    :goto_c
    return-void

    .line 167
    :cond_d
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-ne v0, v5, :cond_c

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    instance-of v0, v0, Landroid/os/Message;

    if-eqz v0, :cond_c

    .line 168
    invoke-static {}, Ldev/flexy/controlcenter/ShotGate;->controlCenterShown()Z

    move-result v0

    if-nez v0, :cond_28

    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 169
    :cond_28
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    check-cast v0, Landroid/os/Message;

    invoke-static {v0}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    .line 170
    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    new-instance v2, Ldev/flexy/controlcenter/ShotGate$Held;

    iget-object v3, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    iget-object v4, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v0}, Ldev/flexy/controlcenter/ShotGate$Held;-><init>(Ljava/lang/reflect/Member;Ljava/lang/Object;Landroid/os/Message;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 177
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v5, :cond_63

    .line 179
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/ShotGate;->heldAt:J

    .line 180
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->RELEASE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 181
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->RELEASE:Ljava/lang/Runnable;

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 183
    :cond_63
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_6e

    .line 184
    invoke-static {}, Ldev/flexy/controlcenter/ShotGate;->releaseSoon()V

    goto :goto_c

    .line 186
    :cond_6e
    invoke-static {}, Ldev/flexy/controlcenter/ShotGate;->collapseNow()V

    goto :goto_c
.end method

.method private static hookHandler(Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 113
    sget-boolean v0, Ldev/flexy/controlcenter/ShotGate;->hooked:Z

    if-eqz v0, :cond_6

    .line 154
    :goto_5
    return-void

    .line 114
    :cond_6
    const/4 v0, 0x0

    .line 115
    const-string v1, "mHandler"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 116
    instance-of v2, v1, Landroid/os/Handler;

    if-eqz v2, :cond_6d

    .line 118
    :try_start_11
    const-class v2, Landroid/os/Handler;

    const-string v3, "mCallback"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 119
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 120
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 121
    instance-of v2, v1, Landroid/os/Handler$Callback;

    if-eqz v2, :cond_29

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_28} :catch_67

    move-result-object v0

    :cond_29
    move-object v1, v0

    .line 126
    :goto_2a
    if-nez v1, :cond_5d

    .line 129
    :try_start_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "$$ExternalSyntheticLambda0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 130
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 129
    invoke-static {v0, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 131
    const-class v2, Landroid/os/Handler$Callback;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_59} :catch_ac

    move-result v2

    if-eqz v2, :cond_ae

    :goto_5c
    move-object v1, v0

    .line 135
    :cond_5d
    :goto_5d
    if-nez v1, :cond_6f

    .line 136
    sput-boolean v4, Ldev/flexy/controlcenter/ShotGate;->hooked:Z

    .line 137
    const-string v0, "shot: TakeScreenshotService\'s handler not found, screenshots are not held"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_5

    .line 122
    :catch_67
    move-exception v1

    .line 123
    const-string v2, "shot: handler callback"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6d
    move-object v1, v0

    goto :goto_2a

    .line 140
    :cond_6f
    sput-boolean v4, Ldev/flexy/controlcenter/ShotGate;->hooked:Z

    .line 142
    const-string v0, "handleMessage"

    new-instance v2, Ldev/flexy/controlcenter/ShotGate$1;

    invoke-direct {v2}, Ldev/flexy/controlcenter/ShotGate$1;-><init>()V

    invoke-static {v1, v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    .line 152
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shot: screenshot requests watched ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 132
    :catch_ac
    move-exception v0

    goto :goto_5d

    :cond_ae
    move-object v0, v1

    goto :goto_5c
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 4

    .prologue
    .line 92
    :try_start_0
    const-string v0, "com.android.systemui.shade.ShadeControllerImpl"

    const/4 v1, 0x0

    .line 93
    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "shot: shade controller"

    invoke-static {}, Ldev/flexy/controlcenter/ShotGate$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    .line 94
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    .line 92
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_14} :catch_29

    .line 102
    :goto_14
    :try_start_14
    const-string v0, "com.android.systemui.screenshot.TakeScreenshotService"

    const/4 v1, 0x0

    .line 103
    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "shot: service"

    invoke-static {}, Ldev/flexy/controlcenter/ShotGate$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    .line 105
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    .line 102
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_28} :catch_30

    .line 109
    :goto_28
    return-void

    .line 96
    :catch_29
    move-exception v0

    .line 97
    const-string v1, "shot: no ShadeControllerImpl"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14

    .line 106
    :catch_30
    move-exception v0

    .line 107
    const-string v1, "shot: no TakeScreenshotService, screenshots are not held"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_28
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 95
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ShotGate;->shadeController:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 105
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/ShotGate;->hookHandler(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$static$2()V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 218
    :try_start_1
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 238
    :cond_9
    :goto_9
    return-void

    .line 219
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Ldev/flexy/controlcenter/ShotGate;->heldAt:J

    sub-long/2addr v2, v4

    .line 220
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    const/4 v2, 0x0

    new-array v2, v2, [Ldev/flexy/controlcenter/ShotGate$Held;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ldev/flexy/controlcenter/ShotGate$Held;

    .line 221
    sget-object v2, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 227
    array-length v3, v0

    move v2, v1

    :goto_23
    if-ge v2, v3, :cond_9

    aget-object v1, v0, v2
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_27} :catch_41

    .line 229
    :try_start_27
    iget-object v4, v1, Ldev/flexy/controlcenter/ShotGate$Held;->method:Ljava/lang/reflect/Member;

    iget-object v5, v1, Ldev/flexy/controlcenter/ShotGate$Held;->callback:Ljava/lang/Object;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    iget-object v1, v1, Ldev/flexy/controlcenter/ShotGate$Held;->msg:Landroid/os/Message;

    aput-object v1, v6, v7

    invoke-static {v4, v5, v6}, Lde/robv/android/xposed/XposedBridge;->invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_36} :catch_3a

    .line 227
    :goto_36
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_23

    .line 231
    :catch_3a
    move-exception v1

    .line 232
    :try_start_3b
    const-string v4, "shot: release"

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_40} :catch_41

    goto :goto_36

    .line 235
    :catch_41
    move-exception v0

    .line 236
    const-string v1, "shot: release"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method

.method static synthetic lambda$static$3(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .prologue
    .line 276
    :try_start_0
    const-string v0, "com.samsung.permission.CAPTURE"

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 280
    :goto_5
    return-void

    .line 277
    :catch_6
    move-exception v0

    .line 278
    const-string v1, "shot: send"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method static synthetic lambda$static$4()V
    .registers 4

    .prologue
    .line 269
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/ShotGate;->controlPending:Z

    if-nez v0, :cond_5

    .line 287
    :cond_4
    :goto_4
    return-void

    .line 270
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/ShotGate;->controlPending:Z

    .line 271
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 272
    if-eqz v0, :cond_4

    .line 273
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.android.capture.ScreenshotExecutor"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "capturedOrigin"

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 274
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ShotGate$$Lambda$3;->lambdaFactory$(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/Runnable;

    move-result-object v0

    .line 281
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 282
    if-eqz v1, :cond_31

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_29} :catch_2a

    goto :goto_4

    .line 284
    :catch_2a
    move-exception v0

    .line 285
    const-string v1, "shot: send"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 283
    :cond_31
    :try_start_31
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_34} :catch_2a

    goto :goto_4
.end method

.method static onExpansion(F)V
    .registers 5

    .prologue
    .line 293
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_6

    .line 303
    :cond_5
    :goto_5
    return-void

    .line 295
    :cond_6
    :try_start_6
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->HELD:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-static {}, Ldev/flexy/controlcenter/ShotGate;->releaseSoon()V

    .line 296
    :cond_11
    sget-boolean v0, Ldev/flexy/controlcenter/ShotGate;->controlPending:Z

    if-eqz v0, :cond_5

    .line 297
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 298
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->SEND:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_25} :catch_26

    goto :goto_5

    .line 300
    :catch_26
    move-exception v0

    .line 301
    const-string v1, "shot: closed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ShotGate;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method private static releaseSoon()V
    .registers 4

    .prologue
    .line 211
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->RELEASE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 212
    sget-object v0, Ldev/flexy/controlcenter/ShotGate;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/ShotGate;->RELEASE:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 213
    return-void
.end method
