.class final Ldev/flexy/controlcenter/ConnBluetooth;
.super Ljava/lang/Object;
.source "ConnBluetooth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/ConnBluetooth$Dev;
    }
.end annotation


# static fields
.field static devs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnBluetooth$Dev;",
            ">;"
        }
    .end annotation
.end field

.field private static generation:I

.field static loaded:Z

.field private static main:Landroid/os/Handler;

.field private static noSingleton:Z

.field private static polling:Z

.field private static singleton:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static users:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnBluetooth;->devs:Ljava/util/List;

    .line 46
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ConnBluetooth;->singleton:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method private static cachedDevices(Ljava/lang/Object;)Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Collection",
            "<*>;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 172
    const-string v0, "mCachedDeviceManager"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 173
    if-nez v0, :cond_11

    const-string v0, "getCachedDeviceManager"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 174
    :cond_11
    const-string v1, "getCachedDevicesCopy"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 175
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_20

    check-cast v0, Ljava/util/Collection;

    :goto_1f
    return-object v0

    :cond_20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_1f
.end method

.method static connectedNames(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 183
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 184
    const-string v1, "mConnectedDevices"

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 187
    instance-of v1, v2, Ljava/util/List;

    if-eqz v1, :cond_50

    move-object v1, v2

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_50

    move v4, v5

    .line 188
    :goto_1a
    const/4 v1, 0x2

    if-ge v4, v1, :cond_50

    .line 190
    :try_start_1d
    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 191
    new-instance v6, Ljava/util/ArrayList;

    move-object v0, v2

    check-cast v0, Ljava/util/List;

    move-object v1, v0

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2d
    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 192
    const-string v7, "getName"

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/ConnRefl;->callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 193
    if-eqz v6, :cond_2d

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2d

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_48
    .catch Ljava/util/ConcurrentModificationException; {:try_start_1d .. :try_end_48} :catch_49

    goto :goto_2d

    .line 196
    :catch_49
    move-exception v1

    .line 188
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_1a

    :cond_4e
    move-object v1, v3

    .line 208
    :goto_4f
    return-object v1

    .line 201
    :cond_50
    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 202
    invoke-static {p1}, Ldev/flexy/controlcenter/ConnBluetooth;->cachedDevices(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5b
    :goto_5b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 203
    const-string v4, "isConnected"

    invoke-static {v2, v4, v5}, Ldev/flexy/controlcenter/ConnRefl;->callBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_5b

    .line 204
    const-string v4, "getName"

    invoke-static {v2, v4}, Ldev/flexy/controlcenter/ConnRefl;->callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 205
    if-eqz v2, :cond_5b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5b

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5b

    :cond_7f
    move-object v1, v3

    .line 208
    goto :goto_4f
.end method

.method private static glyphFor(Landroid/bluetooth/BluetoothClass;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 213
    if-nez p0, :cond_5

    const-string v0, "bluetooth"

    .line 244
    :goto_4
    return-object v0

    .line 214
    :cond_5
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result v0

    .line 215
    sparse-switch v0, :sswitch_data_3c

    .line 229
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothClass;->getMajorDeviceClass()I

    move-result v1

    sparse-switch v1, :sswitch_data_5a

    .line 244
    const-string v0, "bluetooth"

    goto :goto_4

    .line 217
    :sswitch_16
    const-string v0, "conn.car"

    goto :goto_4

    .line 221
    :sswitch_19
    const-string v0, "conn.speaker"

    goto :goto_4

    .line 225
    :sswitch_1c
    const-string v0, "conn.tv"

    goto :goto_4

    .line 231
    :sswitch_1f
    const-string v0, "conn.headphones"

    goto :goto_4

    .line 233
    :sswitch_22
    const-string v0, "conn.watch"

    goto :goto_4

    .line 235
    :sswitch_25
    const-string v0, "conn.laptop"

    goto :goto_4

    .line 237
    :sswitch_28
    const-string v0, "conn.phone"

    goto :goto_4

    .line 240
    :sswitch_2b
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_32

    const-string v0, "conn.keyboard"

    goto :goto_4

    .line 241
    :cond_32
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_39

    const-string v0, "conn.mouse"

    goto :goto_4

    .line 242
    :cond_39
    const-string v0, "bluetooth"

    goto :goto_4

    .line 215
    :sswitch_data_3c
    .sparse-switch
        0x414 -> :sswitch_19
        0x41c -> :sswitch_19
        0x420 -> :sswitch_16
        0x424 -> :sswitch_1c
        0x428 -> :sswitch_19
        0x438 -> :sswitch_1c
        0x43c -> :sswitch_1c
    .end sparse-switch

    .line 229
    :sswitch_data_5a
    .sparse-switch
        0x100 -> :sswitch_25
        0x200 -> :sswitch_28
        0x400 -> :sswitch_1f
        0x500 -> :sswitch_2b
        0x700 -> :sswitch_22
    .end sparse-switch
.end method

.method static synthetic lambda$poll$0(I)V
    .registers 2

    .prologue
    .line 90
    sget-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->polling:Z

    if-eqz v0, :cond_8

    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    if-eq p0, v0, :cond_9

    .line 97
    :cond_8
    :goto_8
    return-void

    .line 91
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->ccShown()Z

    move-result v0

    if-nez v0, :cond_13

    .line 93
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->stopNow()V

    goto :goto_8

    .line 96
    :cond_13
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnBluetooth;->read(I)V

    goto :goto_8
.end method

.method static synthetic lambda$read$1(ILjava/util/List;)V
    .registers 4

    .prologue
    .line 114
    sget-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->polling:Z

    if-eqz v0, :cond_8

    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    if-eq p0, v0, :cond_9

    .line 119
    :cond_8
    :goto_8
    return-void

    .line 115
    :cond_9
    sput-object p1, Ldev/flexy/controlcenter/ConnBluetooth;->devs:Ljava/util/List;

    .line 116
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->loaded:Z

    .line 117
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changedNow()V

    .line 118
    const-wide/16 v0, 0x7d0

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/ConnBluetooth;->poll(IJ)V

    goto :goto_8
.end method

.method static synthetic lambda$read$2(Ljava/lang/Object;I)V
    .registers 4

    .prologue
    .line 112
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnBluetooth;->readDevices(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 113
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->main()Landroid/os/Handler;

    move-result-object v1

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/ConnBluetooth$$Lambda$4;->lambdaFactory$(ILjava/util/List;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 120
    return-void
.end method

.method static synthetic lambda$toggle$3(ZLjava/lang/Object;)V
    .registers 5

    .prologue
    .line 259
    if-eqz p0, :cond_17

    .line 260
    :try_start_2
    const-string v0, "disconnect"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->run(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_a} :catch_4a

    .line 269
    :cond_a
    :goto_a
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->pollSoon()V

    .line 270
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_52

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->refreshLater([J)V

    .line 271
    return-void

    .line 261
    :cond_17
    :try_start_17
    const-string v0, "connect$1"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->run(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "connect"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->run(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "connectDevice"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 262
    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->run(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 263
    const-string v0, "conn: no CachedBluetoothDevice connect"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 264
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.BLUETOOTH_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_49} :catch_4a

    goto :goto_a

    .line 266
    :catch_4a
    move-exception v0

    .line 267
    const-string v1, "conn: bluetooth connect"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a

    .line 270
    nop

    :array_52
    .array-data 8
        0x258
        0x7d0
    .end array-data
.end method

.method private static main()Landroid/os/Handler;
    .registers 2

    .prologue
    .line 42
    sget-object v0, Ldev/flexy/controlcenter/ConnBluetooth;->main:Landroid/os/Handler;

    if-nez v0, :cond_f

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/ConnBluetooth;->main:Landroid/os/Handler;

    .line 43
    :cond_f
    sget-object v0, Ldev/flexy/controlcenter/ConnBluetooth;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static manager()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 52
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sbt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mLocalBluetoothManager"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 53
    if-nez v0, :cond_12

    invoke-static {}, Ldev/flexy/controlcenter/Sys;->localBluetoothManager()Ljava/lang/Object;

    move-result-object v0

    .line 54
    :cond_12
    if-nez v0, :cond_1a

    sget-object v0, Ldev/flexy/controlcenter/ConnBluetooth;->singleton:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 55
    :cond_1a
    if-nez v0, :cond_31

    sget-boolean v1, Ldev/flexy/controlcenter/ConnBluetooth;->noSingleton:Z

    if-nez v1, :cond_31

    .line 56
    const-string v0, "com.android.settingslib.bluetooth.LocalBluetoothManager"

    const-string v1, "sInstance"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnRefl;->staticField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 58
    if-eqz v0, :cond_32

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/ConnBluetooth;->singleton:Ljava/lang/ref/WeakReference;

    .line 61
    :cond_31
    :goto_31
    return-object v0

    .line 59
    :cond_32
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/ConnBluetooth;->noSingleton:Z

    goto :goto_31
.end method

.method private static poll(IJ)V
    .registers 6

    .prologue
    .line 89
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->main()Landroid/os/Handler;

    move-result-object v0

    invoke-static {p0}, Ldev/flexy/controlcenter/ConnBluetooth$$Lambda$1;->lambdaFactory$(I)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 98
    return-void
.end method

.method static pollSoon()V
    .registers 4

    .prologue
    .line 102
    sget-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->polling:Z

    if-nez v0, :cond_5

    .line 105
    :goto_4
    return-void

    .line 103
    :cond_5
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    .line 104
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    const-wide/16 v2, 0x15e

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/ConnBluetooth;->poll(IJ)V

    goto :goto_4
.end method

.method private static read(I)V
    .registers 3

    .prologue
    .line 108
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 109
    if-nez v0, :cond_7

    .line 121
    :goto_6
    return-void

    .line 110
    :cond_7
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->manager()Ljava/lang/Object;

    move-result-object v1

    .line 111
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/ConnBluetooth$$Lambda$2;->lambdaFactory$(Ljava/lang/Object;I)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6
.end method

.method private static readDevices(Ljava/lang/Object;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnBluetooth$Dev;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v4, -0x1

    .line 125
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 126
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 128
    :try_start_d
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnBluetooth;->cachedDevices(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_15
    :goto_15
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 129
    const-string v0, "mDevice"

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    .line 130
    const-string v1, "mBondState"

    const/4 v9, -0x1

    invoke-static {v8, v1, v9}, Ldev/flexy/controlcenter/ConnRefl;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v1

    .line 131
    if-gez v1, :cond_36

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v1

    .line 132
    :cond_36
    const/16 v9, 0xc

    if-ne v1, v9, :cond_15

    .line 133
    new-instance v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;

    invoke-direct {v9}, Ldev/flexy/controlcenter/ConnBluetooth$Dev;-><init>()V

    .line 134
    iput-object v8, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->cached:Ljava/lang/Object;

    .line 135
    const-string v1, "getName"

    invoke-static {v8, v1}, Ldev/flexy/controlcenter/ConnRefl;->callString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    .line 136
    iget-object v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    if-eqz v1, :cond_55

    iget-object v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5d

    :cond_55
    if-eqz v0, :cond_eb

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    :goto_5b
    iput-object v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    .line 137
    :cond_5d
    const-string v1, "isConnected"

    const/4 v10, 0x0

    invoke-static {v8, v1, v10}, Ldev/flexy/controlcenter/ConnRefl;->callBool(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    .line 138
    iget-boolean v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    if-nez v1, :cond_76

    .line 139
    const-string v1, "mCachedMaxConnectionState"

    const/4 v10, -0x1

    invoke-static {v8, v1, v10}, Ldev/flexy/controlcenter/ConnRefl;->intField(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v1

    .line 141
    if-ne v1, v5, :cond_ef

    move v1, v5

    :goto_74
    iput-boolean v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connecting:Z

    .line 143
    :cond_76
    iget-boolean v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    if-eqz v1, :cond_97

    if-eqz v0, :cond_97

    .line 144
    const-string v1, "getBatteryLevel"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v0, v1, v10}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 145
    instance-of v10, v1, Ljava/lang/Integer;

    if-eqz v10, :cond_f1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 146
    :goto_8f
    if-ltz v1, :cond_f3

    const/16 v10, 0x64

    if-gt v1, v10, :cond_f3

    :goto_95
    iput v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->battery:I

    .line 148
    :cond_97
    const-string v1, "mBtClass"

    invoke-static {v8, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 149
    instance-of v8, v1, Landroid/bluetooth/BluetoothClass;
    :try_end_9f
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_9f} :catch_e1

    if-nez v8, :cond_fc

    if-eqz v0, :cond_fc

    .line 151
    :try_start_a3
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;
    :try_end_a6
    .catch Ljava/lang/Throwable; {:try_start_a3 .. :try_end_a6} :catch_f5

    move-result-object v0

    .line 155
    :goto_a7
    :try_start_a7
    instance-of v1, v0, Landroid/bluetooth/BluetoothClass;

    if-eqz v1, :cond_f8

    check-cast v0, Landroid/bluetooth/BluetoothClass;

    :goto_ad
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnBluetooth;->glyphFor(Landroid/bluetooth/BluetoothClass;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->glyph:Ljava/lang/String;

    .line 156
    const-string v0, "conn.headphones"

    iget-object v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->glyph:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c7

    const-string v0, "bluetooth"

    iget-object v1, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->glyph:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 157
    :cond_c7
    iget-object v0, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 158
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-static {v0}, Ldev/flexy/controlcenter/FeatureMedia;->budsGlyph(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    if-eqz v0, :cond_d7

    iput-object v0, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->glyph:Ljava/lang/String;

    .line 161
    :cond_d7
    iget-boolean v0, v9, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    if-eqz v0, :cond_fa

    move-object v0, v2

    :goto_dc
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_df
    .catch Ljava/lang/Throwable; {:try_start_a7 .. :try_end_df} :catch_e1

    goto/16 :goto_15

    .line 163
    :catch_e1
    move-exception v0

    .line 164
    const-string v1, "conn: bluetooth devices"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 166
    :cond_e7
    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 167
    return-object v2

    .line 136
    :cond_eb
    :try_start_eb
    const-string v1, "?"
    :try_end_ed
    .catch Ljava/lang/Throwable; {:try_start_eb .. :try_end_ed} :catch_e1

    goto/16 :goto_5b

    :cond_ef
    move v1, v6

    .line 141
    goto :goto_74

    :cond_f1
    move v1, v4

    .line 145
    goto :goto_8f

    :cond_f3
    move v1, v4

    .line 146
    goto :goto_95

    .line 152
    :catch_f5
    move-exception v0

    move-object v0, v1

    goto :goto_a7

    .line 155
    :cond_f8
    const/4 v0, 0x0

    goto :goto_ad

    :cond_fa
    move-object v0, v3

    .line 161
    goto :goto_dc

    :cond_fc
    move-object v0, v1

    goto :goto_a7
.end method

.method static start()V
    .registers 4

    .prologue
    .line 69
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->users:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnBluetooth;->users:I

    .line 70
    sget-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->polling:Z

    if-eqz v0, :cond_b

    .line 75
    :goto_a
    return-void

    .line 71
    :cond_b
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->polling:Z

    .line 72
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->loaded:Z

    .line 73
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    .line 74
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/ConnBluetooth;->poll(IJ)V

    goto :goto_a
.end method

.method static stop()V
    .registers 2

    .prologue
    .line 78
    const/4 v0, 0x0

    sget v1, Ldev/flexy/controlcenter/ConnBluetooth;->users:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/ConnBluetooth;->users:I

    .line 79
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->users:I

    if-nez v0, :cond_12

    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->stopNow()V

    .line 80
    :cond_12
    return-void
.end method

.method private static stopNow()V
    .registers 1

    .prologue
    const/4 v0, 0x0

    .line 83
    sput v0, Ldev/flexy/controlcenter/ConnBluetooth;->users:I

    .line 84
    sput-boolean v0, Ldev/flexy/controlcenter/ConnBluetooth;->polling:Z

    .line 85
    sget v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnBluetooth;->generation:I

    .line 86
    return-void
.end method

.method static toggle(Ldev/flexy/controlcenter/ConnBluetooth$Dev;)V
    .registers 4

    .prologue
    .line 253
    if-eqz p0, :cond_6

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->cached:Ljava/lang/Object;

    if-nez v0, :cond_7

    .line 277
    :cond_6
    :goto_6
    return-void

    .line 254
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->cached:Ljava/lang/Object;

    .line 255
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connected:Z

    .line 256
    if-nez v1, :cond_11

    iget-boolean v2, p0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connecting:Z

    if-nez v2, :cond_6

    .line 257
    :cond_11
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnBluetooth$$Lambda$3;->lambdaFactory$(ZLjava/lang/Object;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    .line 273
    if-nez v1, :cond_6

    .line 274
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->connecting:Z

    .line 275
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changedNow()V

    goto :goto_6
.end method
