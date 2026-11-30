.class final Ldev/flexy/controlcenter/Features;
.super Ljava/lang/Object;
.source "Features.java"


# static fields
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

.field private static opened:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 9
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Features;->FAILED:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    return-void
.end method

.method static failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 65
    sget-object v1, Ldev/flexy/controlcenter/Features;->FAILED:Ljava/util/Set;

    monitor-enter v1

    .line 66
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Features;->FAILED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 69
    :goto_c
    return-void

    .line 67
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 68
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 67
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 3

    .prologue
    .line 74
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureConnectivity;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_16

    .line 79
    :goto_3
    :try_start_3
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureMedia;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_1d

    .line 84
    :goto_6
    :try_start_6
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureDisplaySound;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_9} :catch_24

    .line 89
    :goto_9
    :try_start_9
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureFocus;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_c} :catch_2b

    .line 94
    :goto_c
    :try_start_c
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureLaunchers;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_f} :catch_32

    .line 99
    :goto_f
    :try_start_f
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureEdit;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_39

    .line 104
    :goto_12
    :try_start_12
    invoke-static {p0}, Ldev/flexy/controlcenter/CtlControls;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_15} :catch_40

    .line 108
    :goto_15
    return-void

    .line 75
    :catch_16
    move-exception v0

    .line 76
    const-string v1, "FeatureConnectivity hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 80
    :catch_1d
    move-exception v0

    .line 81
    const-string v1, "FeatureMedia hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 85
    :catch_24
    move-exception v0

    .line 86
    const-string v1, "FeatureDisplaySound hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9

    .line 90
    :catch_2b
    move-exception v0

    .line 91
    const-string v1, "FeatureFocus hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 95
    :catch_32
    move-exception v0

    .line 96
    const-string v1, "FeatureLaunchers hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    .line 100
    :catch_39
    move-exception v0

    .line 101
    const-string v1, "FeatureEdit hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 105
    :catch_40
    move-exception v0

    .line 106
    const-string v1, "CtlControls hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15
.end method

.method static onShown(Z)V
    .registers 3

    .prologue
    .line 32
    if-eqz p0, :cond_8

    sget v0, Ldev/flexy/controlcenter/Features;->opened:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Features;->opened:I

    .line 33
    :cond_8
    if-eqz p0, :cond_d

    .line 36
    :try_start_a
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->checkSystem()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_d} :catch_17

    .line 42
    :cond_d
    :goto_d
    :try_start_d
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureConnectivity;->onShown(Z)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_10} :catch_1e

    .line 47
    :goto_10
    :try_start_10
    invoke-static {p0}, Ldev/flexy/controlcenter/CtlTiles;->onShown(Z)V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_13} :catch_25

    .line 53
    :goto_13
    :try_start_13
    invoke-static {p0}, Ldev/flexy/controlcenter/FocusRoutines;->onShown(Z)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_16} :catch_2c

    .line 57
    :goto_16
    return-void

    .line 37
    :catch_17
    move-exception v0

    .line 38
    const-string v1, "Lang checkSystem"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_d

    .line 43
    :catch_1e
    move-exception v0

    .line 44
    const-string v1, "FeatureConnectivity onShown"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10

    .line 48
    :catch_25
    move-exception v0

    .line 49
    const-string v1, "CtlTiles onShown"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13

    .line 54
    :catch_2c
    move-exception v0

    .line 55
    const-string v1, "FocusRoutines onShown"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16
.end method

.method static openCount()I
    .registers 1

    .prologue
    .line 23
    sget v0, Ldev/flexy/controlcenter/Features;->opened:I

    return v0
.end method

.method static register()V
    .registers 2

    .prologue
    .line 113
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureConnectivity;->register()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_16

    .line 118
    :goto_3
    :try_start_3
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia;->register()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_1d

    .line 123
    :goto_6
    :try_start_6
    invoke-static {}, Ldev/flexy/controlcenter/FeatureDisplaySound;->register()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_9} :catch_24

    .line 128
    :goto_9
    :try_start_9
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->register()V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_c} :catch_2b

    .line 133
    :goto_c
    :try_start_c
    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers;->register()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_f} :catch_32

    .line 139
    :goto_f
    :try_start_f
    invoke-static {}, Ldev/flexy/controlcenter/CtlControls;->register()V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_39

    .line 144
    :goto_12
    :try_start_12
    invoke-static {}, Ldev/flexy/controlcenter/FeatureEdit;->register()V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_15} :catch_40

    .line 148
    :goto_15
    return-void

    .line 114
    :catch_16
    move-exception v0

    .line 115
    const-string v1, "FeatureConnectivity register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 119
    :catch_1d
    move-exception v0

    .line 120
    const-string v1, "FeatureMedia register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 124
    :catch_24
    move-exception v0

    .line 125
    const-string v1, "FeatureDisplaySound register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9

    .line 129
    :catch_2b
    move-exception v0

    .line 130
    const-string v1, "FeatureFocus register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 134
    :catch_32
    move-exception v0

    .line 135
    const-string v1, "FeatureLaunchers register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    .line 140
    :catch_39
    move-exception v0

    .line 141
    const-string v1, "CtlControls register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 145
    :catch_40
    move-exception v0

    .line 146
    const-string v1, "FeatureEdit register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15
.end method
