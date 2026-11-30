.class final Ldev/flexy/controlcenter/ConnVpn;
.super Ljava/lang/Object;
.source "ConnVpn.java"


# static fields
.field private static final REPOLL:Ljava/lang/Runnable;

.field private static final UP:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Landroid/net/Network;",
            ">;"
        }
    .end annotation
.end field

.field private static configMissing:Z

.field private static getConfig:Ljava/lang/reflect/Method;

.field private static getLegacy:Ljava/lang/reflect/Method;

.field private static installed:Z

.field private static labelPkg:Ljava/lang/String;

.field private static labelText:Ljava/lang/String;

.field private static volatile name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 45
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnVpn;->UP:Ljava/util/Set;

    .line 54
    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnVpn;->REPOLL:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    return-void
.end method

.method static synthetic access$000()Ljava/util/Set;
    .registers 1

    .prologue
    .line 42
    sget-object v0, Ldev/flexy/controlcenter/ConnVpn;->UP:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 42
    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn;->changed()V

    return-void
.end method

.method private static allUids(Landroid/net/NetworkRequest$Builder;)V
    .registers 6

    .prologue
    .line 111
    :try_start_0
    const-class v0, Landroid/net/NetworkRequest$Builder;

    const-string v1, "setIncludeOtherUidNetworks"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 112
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 121
    :goto_1e
    return-void

    .line 114
    :catch_1f
    move-exception v0

    .line 117
    :try_start_20
    const-class v0, Landroid/net/NetworkRequest$Builder;

    const-string v1, "setUids"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/util/Set;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v3, v1, v2

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_3a} :catch_3b

    goto :goto_1e

    .line 118
    :catch_3b
    move-exception v0

    .line 119
    const-string v1, "conn: vpn request for every uid"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1e
.end method

.method private static changed()V
    .registers 4

    .prologue
    .line 125
    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn;->pollAndPost()V

    .line 126
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 127
    if-eqz v0, :cond_15

    .line 128
    sget-object v1, Ldev/flexy/controlcenter/ConnVpn;->REPOLL:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 129
    sget-object v1, Ldev/flexy/controlcenter/ConnVpn;->REPOLL:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 131
    :cond_15
    return-void
.end method

.method private static config(Landroid/content/Context;)Ljava/lang/Object;
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v7, 0x1

    .line 197
    sget-boolean v1, Ldev/flexy/controlcenter/ConnVpn;->configMissing:Z

    if-nez v1, :cond_8

    if-nez p0, :cond_9

    .line 209
    :cond_8
    :goto_8
    return-object v0

    .line 199
    :cond_9
    :try_start_9
    const-string v1, "vpn_management"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 200
    if-eqz v1, :cond_8

    .line 201
    sget-object v2, Ldev/flexy/controlcenter/ConnVpn;->getConfig:Ljava/lang/reflect/Method;

    if-nez v2, :cond_29

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getVpnConfig"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/ConnVpn;->getConfig:Ljava/lang/reflect/Method;

    .line 202
    :cond_29
    sget-object v2, Ldev/flexy/controlcenter/ConnVpn;->getConfig:Ljava/lang/reflect/Method;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->currentUser()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_3c} :catch_3e
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_3c} :catch_47

    move-result-object v0

    goto :goto_8

    .line 203
    :catch_3e
    move-exception v1

    .line 204
    sput-boolean v7, Ldev/flexy/controlcenter/ConnVpn;->configMissing:Z

    .line 205
    const-string v2, "conn: no VpnManager.getVpnConfig"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8

    .line 206
    :catch_47
    move-exception v1

    .line 207
    const-string v2, "conn: vpn config"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 254
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_5
.end method

.method static install(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 67
    sget-boolean v0, Ldev/flexy/controlcenter/ConnVpn;->installed:Z

    if-nez v0, :cond_6

    if-nez p0, :cond_7

    .line 102
    :cond_6
    :goto_6
    return-void

    .line 68
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/ConnVpn;->installed:Z

    .line 70
    :try_start_a
    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 71
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v2, 0x4

    .line 72
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    const/16 v2, 0xf

    .line 73
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    const/16 v2, 0xd

    .line 74
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    const/16 v2, 0xe

    .line 75
    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 76
    invoke-static {v1}, Ldev/flexy/controlcenter/ConnVpn;->allUids(Landroid/net/NetworkRequest$Builder;)V

    .line 77
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v2

    .line 78
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    new-instance v3, Ldev/flexy/controlcenter/ConnVpn$1;

    invoke-direct {v3}, Ldev/flexy/controlcenter/ConnVpn$1;-><init>()V

    invoke-virtual {v0, v1, v3, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_41} :catch_42

    goto :goto_6

    .line 99
    :catch_42
    move-exception v0

    .line 100
    const-string v1, "vpn callback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 232
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 244
    :cond_9
    :goto_9
    return-object v0

    .line 233
    :cond_a
    sget-object v1, Ldev/flexy/controlcenter/ConnVpn;->labelPkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    sget-object v0, Ldev/flexy/controlcenter/ConnVpn;->labelText:Ljava/lang/String;

    goto :goto_9

    .line 236
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 237
    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 238
    if-eqz v1, :cond_3a

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3a

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_39} :catch_3f

    move-result-object v0

    .line 242
    :cond_3a
    :goto_3a
    sput-object p1, Ldev/flexy/controlcenter/ConnVpn;->labelPkg:Ljava/lang/String;

    .line 243
    sput-object v0, Ldev/flexy/controlcenter/ConnVpn;->labelText:Ljava/lang/String;

    goto :goto_9

    .line 239
    :catch_3f
    move-exception v1

    goto :goto_3a
.end method

.method static synthetic lambda$poll$2()V
    .registers 2

    .prologue
    .line 180
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changedNow()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 184
    :goto_3
    return-void

    .line 181
    :catch_4
    move-exception v0

    .line 182
    const-string v1, "conn: vpn name"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$pollAndPost$1(Z)V
    .registers 3

    .prologue
    .line 141
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->vpnChanged(Z)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 145
    :goto_3
    return-void

    .line 142
    :catch_4
    move-exception v0

    .line 143
    const-string v1, "conn: vpn publish"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$static$0()V
    .registers 2

    .prologue
    .line 56
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn;->pollAndPost()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 60
    :goto_3
    return-void

    .line 57
    :catch_4
    move-exception v0

    .line 58
    const-string v1, "conn: vpn repoll"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method private static legacyConnected(Landroid/content/Context;)Z
    .registers 9

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 215
    :try_start_2
    const-string v0, "vpn_management"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 216
    if-nez v0, :cond_b

    .line 226
    :goto_a
    return v2

    .line 217
    :cond_b
    sget-object v3, Ldev/flexy/controlcenter/ConnVpn;->getLegacy:Ljava/lang/reflect/Method;

    if-nez v3, :cond_23

    .line 218
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getLegacyVpnInfo"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/ConnVpn;->getLegacy:Ljava/lang/reflect/Method;

    .line 220
    :cond_23
    sget-object v3, Ldev/flexy/controlcenter/ConnVpn;->getLegacy:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->currentUser()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 221
    const-string v3, "state"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 222
    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_4d

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_46} :catch_4f

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_4d

    move v0, v1

    :goto_4b
    move v2, v0

    goto :goto_a

    :cond_4d
    move v0, v2

    goto :goto_4b

    .line 223
    :catch_4f
    move-exception v0

    .line 224
    const-string v2, "conn: legacy vpn info"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v2, v1

    .line 226
    goto :goto_a
.end method

.method static name()Ljava/lang/String;
    .registers 1

    .prologue
    .line 192
    sget-object v0, Ldev/flexy/controlcenter/ConnVpn;->name:Ljava/lang/String;

    return-object v0
.end method

.method static poll()Z
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 155
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v5

    .line 156
    invoke-static {v5}, Ldev/flexy/controlcenter/ConnVpn;->config(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v4

    .line 157
    if-eqz v4, :cond_73

    .line 158
    const-string v1, "user"

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/ConnVpn;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 159
    const-string v1, "session"

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/ConnVpn;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 160
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v8, "legacy"

    invoke-static {v4, v8}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_37

    const-string v4, "[Legacy VPN]"

    .line 161
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_64

    :cond_37
    move v4, v3

    .line 162
    :goto_38
    if-eqz v4, :cond_66

    .line 163
    invoke-static {v5}, Ldev/flexy/controlcenter/ConnVpn;->legacyConnected(Landroid/content/Context;)Z

    move-result v4

    move v5, v4

    .line 171
    :goto_3f
    if-nez v5, :cond_49

    sget-object v4, Ldev/flexy/controlcenter/ConnVpn;->UP:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4a

    :cond_49
    move v2, v3

    .line 172
    :cond_4a
    if-nez v2, :cond_6e

    .line 173
    :goto_4c
    sget-object v1, Ldev/flexy/controlcenter/ConnVpn;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnVpn;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_63

    .line 174
    sput-object v0, Ldev/flexy/controlcenter/ConnVpn;->name:Ljava/lang/String;

    .line 176
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 177
    if-eqz v0, :cond_63

    .line 178
    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 187
    :cond_63
    return v2

    :cond_64
    move v4, v2

    .line 161
    goto :goto_38

    .line 167
    :cond_66
    invoke-static {v5, v6}, Ldev/flexy/controlcenter/ConnVpn;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 168
    if-nez v4, :cond_70

    move v5, v3

    goto :goto_3f

    :cond_6e
    move-object v0, v1

    goto :goto_4c

    :cond_70
    move-object v1, v4

    move v5, v3

    goto :goto_3f

    :cond_73
    move-object v1, v0

    move v5, v2

    goto :goto_3f
.end method

.method private static pollAndPost()V
    .registers 2

    .prologue
    .line 135
    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn;->poll()Z

    move-result v0

    .line 136
    sget-boolean v1, Ldev/flexy/controlcenter/Controls;->vpn:Z

    if-ne v0, v1, :cond_9

    .line 146
    :cond_8
    :goto_8
    return-void

    .line 137
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 138
    if-eqz v1, :cond_8

    .line 139
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnVpn$$Lambda$1;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8
.end method

.method private static str(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 248
    instance-of v1, p0, Ljava/lang/String;

    if-nez v1, :cond_6

    .line 250
    :cond_5
    :goto_5
    return-object v0

    .line 249
    :cond_6
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 250
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    move-object v0, v1

    goto :goto_5
.end method
