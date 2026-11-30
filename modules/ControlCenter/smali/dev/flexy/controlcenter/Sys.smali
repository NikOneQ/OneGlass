.class final Ldev/flexy/controlcenter/Sys;
.super Ljava/lang/Object;
.source "Sys.java"


# static fields
.field static final ACCESS_POINTS:Ljava/lang/String; = "com.android.systemui.statusbar.connectivity.AccessPointControllerImpl"

.field static final BLUETOOTH:Ljava/lang/String; = "com.android.systemui.statusbar.policy.BluetoothControllerImpl"

.field static final BLUETOOTH_SEC:Ljava/lang/String; = "com.android.systemui.statusbar.policy.SBluetoothControllerImpl"

.field static final CAST:Ljava/lang/String; = "com.android.systemui.statusbar.policy.CastControllerImpl"

.field static final FLASHLIGHT:Ljava/lang/String; = "com.android.systemui.statusbar.policy.SecFlashlightControllerImpl"

.field static final FLASHLIGHT_AOSP:Ljava/lang/String; = "com.android.systemui.statusbar.policy.FlashlightControllerImpl"

.field private static final FOUND:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field static final GLOBAL_ACTIONS:Ljava/lang/String; = "com.android.systemui.globalactions.GlobalActionsComponent"

.field static final HOTSPOT:Ljava/lang/String; = "com.android.systemui.statusbar.policy.HotspotControllerImpl"

.field static final KEYGUARD_STATE:Ljava/lang/String; = "com.android.systemui.statusbar.policy.KeyguardStateControllerImpl"

.field private static final LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NOT_FOUND:Ljava/lang/Object;

.field private static final OBJECTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field static final SAMSUNG_GLOBAL_ACTIONS:Ljava/lang/String; = "com.android.systemui.globalactions.presentation.view.SamsungGlobalActionsDialog"

.field static final TILE:Ljava/lang/String; = "com.android.systemui.qs.tileimpl.QSTileImpl"

.field private static final TILES_BY_CLASS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TILES_BY_SPEC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field static final ZEN:Ljava/lang/String; = "com.android.systemui.statusbar.policy.ZenModeControllerImpl"

.field static final ZEN_MODES:Ljava/lang/String; = "com.android.settingslib.notification.modes.ZenModesBackend"

.field private static volatile loader:Ljava/lang/ClassLoader;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Sys;->OBJECTS:Ljava/util/Map;

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Sys;->TILES_BY_CLASS:Ljava/util/Map;

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Sys;->LOGGED:Ljava/util/Set;

    .line 340
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Sys;->FOUND:Ljava/util/HashMap;

    .line 342
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Sys;->NOT_FOUND:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method private static accepts(Ljava/lang/Class;Ljava/lang/Object;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 385
    if-nez p1, :cond_d

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_b

    .line 389
    :cond_a
    :goto_a
    return v0

    :cond_b
    move v0, v1

    .line 385
    goto :goto_a

    .line 386
    :cond_d
    invoke-virtual {p0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 387
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_1b

    move v0, v1

    goto :goto_a

    .line 388
    :cond_1b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 389
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_27

    const-class v3, Ljava/lang/Integer;

    if-eq v2, v3, :cond_5f

    :cond_27
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_2f

    const-class v3, Ljava/lang/Boolean;

    if-eq v2, v3, :cond_5f

    :cond_2f
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_37

    const-class v3, Ljava/lang/Long;

    if-eq v2, v3, :cond_5f

    :cond_37
    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_3f

    const-class v3, Ljava/lang/Float;

    if-eq v2, v3, :cond_5f

    :cond_3f
    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_47

    const-class v3, Ljava/lang/Double;

    if-eq v2, v3, :cond_5f

    :cond_47
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_4f

    const-class v3, Ljava/lang/Short;

    if-eq v2, v3, :cond_5f

    :cond_4f
    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_57

    const-class v3, Ljava/lang/Byte;

    if-eq v2, v3, :cond_5f

    :cond_57
    sget-object v3, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p0, v3, :cond_60

    const-class v3, Ljava/lang/Character;

    if-ne v2, v3, :cond_60

    :cond_5f
    move v1, v0

    :cond_60
    move v0, v1

    goto :goto_a
.end method

.method static accessPoints()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 125
    const-string v0, "com.android.systemui.statusbar.connectivity.AccessPointControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static bluetooth()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 134
    const-string v0, "com.android.systemui.statusbar.policy.BluetoothControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 135
    if-eqz v0, :cond_9

    :goto_8
    return-object v0

    :cond_9
    const-string v0, "com.android.systemui.statusbar.policy.SBluetoothControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_8
.end method

.method static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 281
    if-nez p0, :cond_4

    .line 288
    :cond_3
    :goto_3
    return-object v0

    .line 282
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1, p2}, Ldev/flexy/controlcenter/Sys;->find(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 283
    if-eqz v1, :cond_3

    .line 285
    :try_start_e
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_11} :catch_13

    move-result-object v0

    goto :goto_3

    .line 286
    :catch_13
    move-exception v1

    .line 287
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static varargs callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 295
    const/4 v1, 0x0

    :try_start_2
    sget-object v2, Ldev/flexy/controlcenter/Sys;->loader:Ljava/lang/ClassLoader;

    invoke-static {p0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 296
    invoke-static {v1, p1, p2}, Ldev/flexy/controlcenter/Sys;->find(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 297
    if-eqz v1, :cond_13

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_12} :catch_14

    move-result-object v0

    .line 300
    :cond_13
    :goto_13
    return-object v0

    .line 298
    :catch_14
    move-exception v1

    .line 299
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13
.end method

.method static cast()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 163
    const-string v0, "com.android.systemui.statusbar.policy.CastControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static catchInstances(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 90
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 91
    invoke-static {p1}, Ldev/flexy/controlcenter/Sys$$Lambda$3;->lambdaFactory$(Ljava/lang/String;)Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v1

    invoke-static {p1, v1}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_10} :catch_11

    .line 100
    :goto_10
    return-void

    .line 97
    :catch_11
    move-exception v0

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sys: no "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method

.method static classLoader()Ljava/lang/ClassLoader;
    .registers 1

    .prologue
    .line 111
    sget-object v0, Ldev/flexy/controlcenter/Sys;->loader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method static clickTile(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 232
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 233
    if-nez v1, :cond_8

    .line 235
    :goto_7
    return v0

    .line 234
    :cond_8
    const-string v2, "click"

    new-array v3, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3, v0}, Ldev/flexy/controlcenter/Sys;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_7

    .line 235
    :cond_16
    const-string v0, "click"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Sys;->invokeNull(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    goto :goto_7
.end method

.method private static find(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 345
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 346
    array-length v4, p2

    const/4 v0, 0x0

    move v2, v0

    :goto_9
    if-ge v2, v4, :cond_27

    aget-object v0, p2, v2

    const/16 v5, 0x3b

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    if-nez v0, :cond_1e

    const-string v0, "null"

    :goto_17
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_9

    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    .line 347
    :cond_27
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 348
    sget-object v2, Ldev/flexy/controlcenter/Sys;->FOUND:Ljava/util/HashMap;

    monitor-enter v2

    .line 349
    :try_start_2e
    sget-object v0, Ldev/flexy/controlcenter/Sys;->FOUND:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 350
    if-eqz v0, :cond_45

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 351
    :goto_3c
    if-eqz v0, :cond_4a

    sget-object v3, Ldev/flexy/controlcenter/Sys;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v3, :cond_47

    move-object v0, v1

    :goto_43
    monitor-exit v2

    .line 362
    :goto_44
    return-object v0

    :cond_45
    move-object v0, v1

    .line 350
    goto :goto_3c

    .line 351
    :cond_47
    check-cast v0, Ljava/lang/reflect/Method;

    goto :goto_43

    .line 352
    :cond_4a
    monitor-exit v2
    :try_end_4b
    .catchall {:try_start_2e .. :try_end_4b} :catchall_70

    .line 353
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Sys;->scan(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 354
    sget-object v4, Ldev/flexy/controlcenter/Sys;->FOUND:Ljava/util/HashMap;

    monitor-enter v4

    .line 355
    :try_start_52
    sget-object v0, Ldev/flexy/controlcenter/Sys;->FOUND:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    .line 356
    if-nez v0, :cond_79

    .line 357
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 358
    sget-object v2, Ldev/flexy/controlcenter/Sys;->FOUND:Ljava/util/HashMap;

    invoke-virtual {v2, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v0

    .line 360
    :goto_67
    if-eqz v1, :cond_73

    move-object v0, v1

    :goto_6a
    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    monitor-exit v4
    :try_end_6e
    .catchall {:try_start_52 .. :try_end_6e} :catchall_76

    move-object v0, v1

    .line 362
    goto :goto_44

    .line 352
    :catchall_70
    move-exception v0

    :try_start_71
    monitor-exit v2
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_70

    throw v0

    .line 360
    :cond_73
    :try_start_73
    sget-object v0, Ldev/flexy/controlcenter/Sys;->NOT_FOUND:Ljava/lang/Object;

    goto :goto_6a

    .line 361
    :catchall_76
    move-exception v0

    monitor-exit v4
    :try_end_78
    .catchall {:try_start_73 .. :try_end_78} :catchall_76

    throw v0

    :cond_79
    move-object v2, v0

    goto :goto_67
.end method

.method static flashlight()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 155
    const-string v0, "com.android.systemui.statusbar.policy.SecFlashlightControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static flashlightAosp()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 159
    const-string v0, "com.android.systemui.statusbar.policy.FlashlightControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 262
    if-nez p0, :cond_4

    .line 273
    :cond_3
    :goto_3
    return-object v0

    .line 263
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_8
    if-eqz v1, :cond_3

    .line 265
    :try_start_a
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 266
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 267
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_15} :catch_17
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_15} :catch_1d

    move-result-object v0

    goto :goto_3

    .line 268
    :catch_17
    move-exception v2

    .line 263
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_8

    .line 269
    :catch_1d
    move-exception v1

    goto :goto_3
.end method

.method static globalActions()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 191
    const-string v0, "com.android.systemui.globalactions.GlobalActionsComponent"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static has(Ljava/lang/ClassLoader;Ljava/lang/String;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 141
    const/4 v1, 0x0

    :try_start_2
    invoke-static {p1, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_7

    .line 142
    const/4 v0, 0x1

    .line 144
    :goto_6
    return v0

    .line 143
    :catch_7
    move-exception v1

    goto :goto_6
.end method

.method static hotspot()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 167
    const-string v0, "com.android.systemui.statusbar.policy.HotspotControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 59
    sput-object p0, Ldev/flexy/controlcenter/Sys;->loader:Ljava/lang/ClassLoader;

    .line 60
    const/16 v1, 0x9

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "com.android.systemui.statusbar.connectivity.AccessPointControllerImpl"

    aput-object v2, v1, v0

    const/4 v2, 0x1

    const-string v3, "com.android.systemui.statusbar.policy.SecFlashlightControllerImpl"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "com.android.systemui.statusbar.policy.FlashlightControllerImpl"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "com.android.systemui.statusbar.policy.CastControllerImpl"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "com.android.systemui.statusbar.policy.HotspotControllerImpl"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "com.android.systemui.statusbar.policy.ZenModeControllerImpl"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "com.android.settingslib.notification.modes.ZenModesBackend"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "com.android.systemui.globalactions.GlobalActionsComponent"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "com.android.systemui.statusbar.policy.KeyguardStateControllerImpl"

    aput-object v3, v1, v2

    array-length v2, v1

    :goto_35
    if-ge v0, v2, :cond_3f

    aget-object v3, v1, v0

    .line 62
    invoke-static {p0, v3}, Ldev/flexy/controlcenter/Sys;->catchInstances(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    .line 60
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 65
    :cond_3f
    const-string v0, "com.android.systemui.statusbar.policy.SBluetoothControllerImpl"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->catchInstances(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    .line 66
    const-string v0, "com.android.systemui.statusbar.policy.BluetoothControllerImpl"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->has(Ljava/lang/ClassLoader;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_51

    const-string v0, "com.android.systemui.statusbar.policy.BluetoothControllerImpl"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->catchInstances(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    .line 68
    :cond_51
    :try_start_51
    const-string v0, "com.android.systemui.qs.tileimpl.QSTileImpl"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 69
    const-string v1, "tile ctor"

    invoke-static {}, Ldev/flexy/controlcenter/Sys$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 75
    const-string v1, "setTileSpec"

    const-string v2, "tile spec"

    invoke-static {}, Ldev/flexy/controlcenter/Sys$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 82
    const-string v0, "sys: tile hooks"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_79} :catch_7a

    .line 86
    :goto_79
    return-void

    .line 83
    :catch_7a
    move-exception v0

    .line 84
    const-string v1, "sys: tiles"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_79
.end method

.method static instance(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 116
    sget-object v1, Ldev/flexy/controlcenter/Sys;->OBJECTS:Ljava/util/Map;

    monitor-enter v1

    .line 117
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Sys;->OBJECTS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 118
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    :goto_11
    monitor-exit v1

    return-object v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_11

    .line 119
    :catchall_15
    move-exception v0

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v0
.end method

.method private static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class",
            "<*>;[",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    .prologue
    .line 306
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 307
    invoke-virtual {v0, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_d

    .line 308
    const/4 v0, 0x1

    .line 310
    :goto_c
    return v0

    .line 309
    :catch_d
    move-exception v0

    .line 310
    const/4 v0, 0x0

    goto :goto_c
.end method

.method private static invokeNull(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 316
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    move-object v3, v2

    :goto_7
    if-eqz v3, :cond_4e

    .line 317
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v2, v1

    :goto_f
    if-ge v2, v5, :cond_48

    aget-object v6, v4, v2

    .line 318
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_45

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    array-length v7, v7

    if-ne v7, v0, :cond_45

    .line 319
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    aget-object v7, v7, v1

    invoke-virtual {v7}, Ljava/lang/Class;->isPrimitive()Z

    move-result v7

    if-nez v7, :cond_45

    .line 321
    const/4 v2, 0x1

    :try_start_31
    invoke-virtual {v6, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 322
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput-object v4, v2, v3

    invoke-virtual {v6, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_3e} :catch_3f

    .line 331
    :goto_3e
    return v0

    .line 324
    :catch_3f
    move-exception v0

    .line 325
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 326
    goto :goto_3e

    .line 317
    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 316
    :cond_48
    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    move-object v3, v2

    goto :goto_7

    :cond_4e
    move v0, v1

    .line 331
    goto :goto_3e
.end method

.method static keyguardState()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 195
    const-string v0, "com.android.systemui.statusbar.policy.KeyguardStateControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$catchInstances$2(Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 92
    sget-object v1, Ldev/flexy/controlcenter/Sys;->OBJECTS:Ljava/util/Map;

    monitor-enter v1

    .line 93
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Sys;->OBJECTS:Ljava/util/Map;

    new-instance v2, Ljava/lang/ref/WeakReference;

    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v2, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    monitor-exit v1

    .line 96
    return-void

    .line 94
    :catchall_11
    move-exception v0

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v0
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 70
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 71
    sget-object v1, Ldev/flexy/controlcenter/Sys;->TILES_BY_CLASS:Ljava/util/Map;

    monitor-enter v1

    .line 72
    :try_start_5
    sget-object v2, Ldev/flexy/controlcenter/Sys;->TILES_BY_CLASS:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    monitor-exit v1

    .line 74
    return-void

    .line 73
    :catchall_19
    move-exception v0

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_19

    throw v0
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 76
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_25

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_25

    .line 77
    sget-object v1, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    monitor-enter v1

    .line 78
    :try_start_11
    sget-object v2, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/lang/ref/WeakReference;

    iget-object v4, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v3, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    monitor-exit v1

    .line 81
    :cond_25
    return-void

    .line 79
    :catchall_26
    move-exception v0

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_11 .. :try_end_28} :catchall_26

    throw v0
.end method

.method static localBluetoothManager()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 150
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->bluetooth()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mLocalBluetoothManager"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static logOnce(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 103
    sget-object v1, Ldev/flexy/controlcenter/Sys;->LOGGED:Ljava/util/Set;

    monitor-enter v1

    .line 104
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Sys;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 107
    :goto_c
    return-void

    .line 105
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 106
    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->debug(Ljava/lang/String;)V

    goto :goto_c

    .line 105
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method static longClickTile(Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 240
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 241
    if-eqz v0, :cond_10

    const-string v1, "longClick"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->invokeNull(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private static scan(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/reflect/Method;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 366
    :goto_2
    if-eqz p0, :cond_43

    .line 367
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v6

    array-length v7, v6

    move v5, v1

    :goto_a
    if-ge v5, v7, :cond_3e

    aget-object v4, v6, v5

    .line 368
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 367
    :cond_18
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_a

    .line 369
    :cond_1c
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 370
    array-length v0, v8

    array-length v2, p2

    if-ne v0, v2, :cond_18

    move v0, v1

    move v2, v3

    .line 372
    :goto_26
    array-length v9, v8

    if-ge v0, v9, :cond_36

    if-eqz v2, :cond_36

    aget-object v2, v8, v0

    aget-object v9, p2, v0

    invoke-static {v2, v9}, Ldev/flexy/controlcenter/Sys;->accepts(Ljava/lang/Class;Ljava/lang/Object;)Z

    move-result v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 373
    :cond_36
    if-eqz v2, :cond_18

    .line 375
    const/4 v0, 0x1

    :try_start_39
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_3c} :catch_45

    :goto_3c
    move-object v0, v4

    .line 381
    :goto_3d
    return-object v0

    .line 366
    :cond_3e
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_2

    .line 381
    :cond_43
    const/4 v0, 0x0

    goto :goto_3d

    .line 376
    :catch_45
    move-exception v0

    goto :goto_3c
.end method

.method static tile(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 207
    .line 208
    sget-object v3, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    monitor-enter v3

    .line 209
    :try_start_4
    sget-object v0, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 210
    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    .line 211
    :goto_12
    monitor-exit v3
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_2a

    .line 212
    if-nez v2, :cond_46

    .line 213
    sget-object v3, Ldev/flexy/controlcenter/Sys;->TILES_BY_CLASS:Ljava/util/Map;

    monitor-enter v3

    .line 214
    :try_start_18
    sget-object v0, Ldev/flexy/controlcenter/Sys;->TILES_BY_CLASS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 215
    if-eqz v0, :cond_44

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 216
    :goto_26
    monitor-exit v3
    :try_end_27
    .catchall {:try_start_18 .. :try_end_27} :catchall_2d

    .line 218
    :goto_27
    if-nez v0, :cond_30

    .line 220
    :goto_29
    return-object v1

    .line 211
    :catchall_2a
    move-exception v0

    :try_start_2b
    monitor-exit v3
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v0

    .line 216
    :catchall_2d
    move-exception v0

    :try_start_2e
    monitor-exit v3
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw v0

    .line 219
    :cond_30
    const-string v2, "isDestroyed"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 220
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    move-object v0, v1

    :cond_42
    move-object v1, v0

    goto :goto_29

    :cond_44
    move-object v0, v2

    goto :goto_26

    :cond_46
    move-object v0, v2

    goto :goto_27

    :cond_48
    move-object v2, v1

    goto :goto_12
.end method

.method static tileLabel(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    .prologue
    .line 253
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getState"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 254
    if-eqz p1, :cond_1c

    const-string v0, "secondaryLabel"

    :goto_11
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 255
    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1b
    return-object v0

    .line 254
    :cond_1c
    const-string v0, "label"

    goto :goto_11

    .line 255
    :cond_1f
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method static tileSpecs()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 225
    sget-object v1, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    monitor-enter v1

    .line 226
    :try_start_3
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Ldev/flexy/controlcenter/Sys;->TILES_BY_SPEC:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v1

    return-object v0

    .line 227
    :catchall_10
    move-exception v0

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v0
.end method

.method static tileState(Ljava/lang/String;)I
    .registers 4

    .prologue
    .line 246
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getState"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 247
    const-string v1, "state"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 248
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1e

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_1d
    return v0

    :cond_1e
    const/4 v0, -0x1

    goto :goto_1d
.end method

.method static wifiPickerTracker()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 130
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->accessPoints()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mWifiPickerTracker"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static zen()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 172
    const-string v0, "com.android.systemui.statusbar.policy.ZenModeControllerImpl"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static zenModes()Ljava/lang/Object;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 177
    const-string v0, "com.android.settingslib.notification.modes.ZenModesBackend"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->instance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 178
    if-eqz v0, :cond_a

    .line 185
    :goto_9
    return-object v0

    .line 180
    :cond_a
    :try_start_a
    const-string v0, "com.android.settingslib.notification.modes.ZenModesBackend"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/Sys;->loader:Ljava/lang/ClassLoader;

    invoke-static {v0, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 181
    const-string v2, "sInstance"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 182
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 183
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_21} :catch_23

    move-result-object v0

    goto :goto_9

    .line 184
    :catch_23
    move-exception v0

    move-object v0, v1

    .line 185
    goto :goto_9
.end method
