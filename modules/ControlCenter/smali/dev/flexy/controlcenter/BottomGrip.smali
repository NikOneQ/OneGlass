.class final Ldev/flexy/controlcenter/BottomGrip;
.super Ljava/lang/Object;
.source "BottomGrip.java"


# static fields
.field private static display:I

.field private static failed:Z

.field private static monitor:Ljava/lang/Object;

.field private static receiver:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/BottomGrip;->display:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method static dispose()V
    .registers 5

    .line 79
    const-string v0, "dispose"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Ldev/flexy/controlcenter/BottomGrip;->receiver:Ljava/lang/Object;

    if-eqz v2, :cond_1a

    sget-object v2, Ldev/flexy/controlcenter/BottomGrip;->receiver:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sget-object v3, Ldev/flexy/controlcenter/BottomGrip;->receiver:Ljava/lang/Object;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1b

    .line 82
    :cond_1a
    goto :goto_1c

    .line 80
    :catchall_1b
    move-exception v2

    .line 84
    :goto_1c
    :try_start_1c
    sget-object v2, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    if-eqz v2, :cond_33

    sget-object v2, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catchall {:try_start_1c .. :try_end_33} :catchall_34

    .line 87
    :cond_33
    goto :goto_35

    .line 85
    :catchall_34
    move-exception v0

    .line 88
    :goto_35
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/BottomGrip;->receiver:Ljava/lang/Object;

    .line 89
    sput-object v0, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    .line 90
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/BottomGrip;->display:I

    .line 91
    return-void
.end method

.method static install(Landroid/view/View;)V
    .registers 8

    .line 31
    sget-boolean v0, Ldev/flexy/controlcenter/BottomGrip;->failed:Z

    if-nez v0, :cond_a3

    if-eqz p0, :cond_a3

    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_e

    goto/16 :goto_a3

    .line 34
    :cond_e
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    .line 35
    sget-object v1, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    if-eqz v1, :cond_1f

    sget v1, Ldev/flexy/controlcenter/BottomGrip;->display:I

    if-ne v0, v1, :cond_1f

    .line 36
    return-void

    .line 38
    :cond_1f
    invoke-static {}, Ldev/flexy/controlcenter/BottomGrip;->dispose()V

    .line 40
    :try_start_22
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    .line 41
    const-string v1, "com.android.systemui.shared.system.InputMonitorCompat"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 42
    const-string v3, "com.android.systemui.shared.system.InputChannelCompat$InputEventListener"

    invoke-static {v3, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 43
    const-class v3, Ljava/lang/String;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    const-string v4, "cc-bottom-grip"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 44
    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v4

    new-instance v5, Ldev/flexy/controlcenter/BottomGrip$1;

    invoke-direct {v5}, Ldev/flexy/controlcenter/BottomGrip$1;-><init>()V

    invoke-static {p0, v4, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    .line 65
    const-string v4, "getInputReceiver"

    const-class v5, Landroid/os/Looper;

    const-class v6, Landroid/view/Choreographer;

    filled-new-array {v5, v6, v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 66
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v4

    filled-new-array {v2, v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 67
    sput-object v3, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    .line 68
    sput-object p0, Ldev/flexy/controlcenter/BottomGrip;->receiver:Ljava/lang/Object;

    .line 69
    sput v0, Ldev/flexy/controlcenter/BottomGrip;->display:I

    .line 70
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bottom grip: watching display "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_98
    .catchall {:try_start_22 .. :try_end_98} :catchall_99

    .line 74
    goto :goto_a2

    .line 71
    :catchall_99
    move-exception p0

    .line 72
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/BottomGrip;->failed:Z

    .line 73
    const-string v0, "bottom grip: no gesture monitor"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 75
    :goto_a2
    return-void

    .line 32
    :cond_a3
    :goto_a3
    return-void
.end method

.method static pilfer()V
    .registers 5

    .line 96
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mInputMonitor"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 97
    sget-object v1, Ldev/flexy/controlcenter/BottomGrip;->monitor:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "pilferPointers"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_25

    .line 101
    goto :goto_2b

    .line 99
    :catchall_25
    move-exception v0

    .line 100
    const-string v1, "bottom grip: pilfer"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 102
    :goto_2b
    return-void
.end method
