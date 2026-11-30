.class final Ldev/flexy/controlcenter/ConnRefl;
.super Ljava/lang/Object;
.source "ConnRefl.java"


# static fields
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

.field private static final METHODS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final NONE:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    .line 15
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnRefl;->LOGGED:Ljava/util/Set;

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnRefl;->METHODS:Ljava/util/Map;

    .line 21
    const/4 v0, 0x0

    .line 23
    :try_start_f
    const-class v1, Ldev/flexy/controlcenter/ConnRefl;

    const-string v2, "none"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_19} :catch_1d

    move-result-object v0

    .line 26
    :goto_1a
    sput-object v0, Ldev/flexy/controlcenter/ConnRefl;->NONE:Ljava/lang/reflect/Method;

    .line 27
    return-void

    .line 24
    :catch_1d
    move-exception v1

    goto :goto_1a
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 88
    if-nez p0, :cond_4

    .line 98
    :goto_3
    return-object v0

    .line 89
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    array-length v2, p2

    invoke-static {v1, p1, v2}, Ldev/flexy/controlcenter/ConnRefl;->method(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 90
    if-nez v1, :cond_38

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "conn: no "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 95
    :cond_38
    :try_start_38
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_3b} :catch_3d

    move-result-object v0

    goto :goto_3

    .line 96
    :catch_3d
    move-exception v1

    .line 97
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static callBool(Ljava/lang/Object;Ljava/lang/String;Z)Z
    .registers 5

    .prologue
    .line 122
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 123
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    :cond_11
    return p2
.end method

.method static callInt(Ljava/lang/Object;Ljava/lang/String;I)I
    .registers 5

    .prologue
    .line 117
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 118
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :cond_11
    return p2
.end method

.method static callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 127
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 128
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_d
    return-object v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static has(Ljava/lang/Object;Ljava/lang/String;I)Z
    .registers 4

    .prologue
    .line 83
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1, p2}, Ldev/flexy/controlcenter/ConnRefl;->method(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static intField(Ljava/lang/Object;Ljava/lang/String;I)I
    .registers 5

    .prologue
    .line 132
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 133
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_e

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :cond_e
    return p2
.end method

.method static method(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .prologue
    const/16 v3, 0x23

    const/4 v1, 0x0

    .line 50
    if-nez p0, :cond_6

    .line 78
    :goto_5
    return-object v1

    .line 51
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 52
    sget-object v2, Ldev/flexy/controlcenter/ConnRefl;->METHODS:Ljava/util/Map;

    monitor-enter v2

    .line 53
    :try_start_2a
    sget-object v0, Ldev/flexy/controlcenter/ConnRefl;->METHODS:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    .line 54
    if-eqz v0, :cond_3f

    sget-object v3, Ldev/flexy/controlcenter/ConnRefl;->NONE:Ljava/lang/reflect/Method;

    if-ne v0, v3, :cond_3d

    :goto_38
    monitor-exit v2

    goto :goto_5

    .line 55
    :catchall_3a
    move-exception v0

    monitor-exit v2
    :try_end_3c
    .catchall {:try_start_2a .. :try_end_3c} :catchall_3a

    throw v0

    :cond_3d
    move-object v1, v0

    .line 54
    goto :goto_38

    .line 55
    :cond_3f
    :try_start_3f
    monitor-exit v2
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3a

    .line 57
    :goto_40
    if-eqz p0, :cond_73

    if-nez v1, :cond_73

    .line 59
    :try_start_44
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    const/4 v0, 0x0

    move v2, v0

    :goto_4b
    if-ge v2, v5, :cond_8e

    aget-object v0, v4, v2

    .line 60
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    if-ne v6, p2, :cond_6c

    .line 61
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->isBridge()Z
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_44 .. :try_end_63} :catch_70

    move-result v6

    if-nez v6, :cond_6c

    .line 57
    :goto_66
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    move-object v1, v0

    goto :goto_40

    .line 59
    :cond_6c
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_4b

    .line 66
    :catch_70
    move-exception v0

    move-object v0, v1

    goto :goto_66

    .line 69
    :cond_73
    if-eqz v1, :cond_79

    .line 71
    const/4 v0, 0x1

    :try_start_76
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_76 .. :try_end_79} :catch_8c

    .line 75
    :cond_79
    :goto_79
    sget-object v2, Ldev/flexy/controlcenter/ConnRefl;->METHODS:Ljava/util/Map;

    monitor-enter v2

    .line 76
    :try_start_7c
    sget-object v4, Ldev/flexy/controlcenter/ConnRefl;->METHODS:Ljava/util/Map;

    if-eqz v1, :cond_89

    move-object v0, v1

    :goto_81
    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    monitor-exit v2

    goto :goto_5

    :catchall_86
    move-exception v0

    monitor-exit v2
    :try_end_88
    .catchall {:try_start_7c .. :try_end_88} :catchall_86

    throw v0

    .line 76
    :cond_89
    :try_start_89
    sget-object v0, Ldev/flexy/controlcenter/ConnRefl;->NONE:Ljava/lang/reflect/Method;
    :try_end_8b
    .catchall {:try_start_89 .. :try_end_8b} :catchall_86

    goto :goto_81

    .line 72
    :catch_8c
    move-exception v0

    goto :goto_79

    :cond_8e
    move-object v0, v1

    goto :goto_66
.end method

.method private static none()V
    .registers 0

    .prologue
    .line 34
    return-void
.end method

.method static once(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 38
    sget-object v1, Ldev/flexy/controlcenter/ConnRefl;->LOGGED:Ljava/util/Set;

    monitor-enter v1

    .line 39
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/ConnRefl;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 43
    :goto_c
    return-void

    .line 40
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_14

    .line 41
    if-eqz p1, :cond_17

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 40
    :catchall_14
    move-exception v0

    :try_start_15
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v0

    .line 42
    :cond_17
    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_c
.end method

.method static varargs run(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 104
    if-nez p0, :cond_4

    .line 112
    :cond_3
    :goto_3
    return v0

    .line 105
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    array-length v2, p2

    invoke-static {v1, p1, v2}, Ldev/flexy/controlcenter/ConnRefl;->method(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 106
    if-eqz v1, :cond_3

    .line 108
    :try_start_f
    invoke-virtual {v1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_14

    .line 109
    const/4 v0, 0x1

    goto :goto_3

    .line 110
    :catch_14
    move-exception v1

    .line 111
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 139
    const/4 v1, 0x0

    :try_start_2
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->classLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {p0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 140
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 141
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 142
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_16} :catch_18

    move-result-object v0

    .line 145
    :goto_17
    return-object v0

    .line 143
    :catch_18
    move-exception v1

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conn: no "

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

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_17
.end method
