.class final Ldev/flexy/controlcenter/ConnState;
.super Ljava/lang/Object;
.source "ConnState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/ConnState$Sim;
    }
.end annotation


# static fields
.field static final LISTENER:Ldev/flexy/controlcenter/Controls$Listener;

.field static final QS_PKG:Ljava/lang/String; = "com.samsung.android.app.sharelive"

.field static final QS_TILE:Ljava/lang/String; = "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService"

.field private static final QS_WANT_MS:J = 0xfa0L

.field private static final REFRESH:Ljava/lang/Runnable;

.field private static bgDeferred:Z

.field private static bgQueued:Z

.field static btCount:I

.field static btName:Ljava/lang/String;

.field static dataSubId:I

.field static hotspotAvailable:Ljava/lang/Boolean;

.field static hotspotClients:I

.field private static lastBg:J

.field private static lastRefresh:J

.field private static main:Landroid/os/Handler;

.field private static motionWaits:I

.field private static probed:Z

.field static qsLevel:I

.field static qsSecondary:Ljava/lang/String;

.field static qsTileState:I

.field private static qsWant:I

.field private static qsWantAt:J

.field private static queued:Z

.field private static sBt:Ljava/lang/String;

.field private static sCell:Ljava/lang/String;

.field private static sHotspot:Ljava/lang/String;

.field private static sNfc:Ljava/lang/String;

.field private static sShare:Ljava/lang/String;

.field private static sVpn:Ljava/lang/String;

.field static volatile sbt:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static seen:Ldev/flexy/controlcenter/Controls$State;

.field static sims:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnState$Sim;",
            ">;"
        }
    .end annotation
.end field

.field private static strLang:I

.field private static strNow:Ldev/flexy/controlcenter/Controls$State;

.field private static strVersion:I

.field private static tileLogs:I

.field static version:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, -0x1

    .line 35
    sput v2, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    .line 37
    sput v2, Ldev/flexy/controlcenter/ConnState;->qsTileState:I

    .line 43
    sput v2, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    .line 63
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sims:Ljava/util/List;

    .line 64
    sput v2, Ldev/flexy/controlcenter/ConnState;->dataSubId:I

    .line 79
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sbt:Ljava/lang/ref/WeakReference;

    .line 87
    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$20;->lambdaFactory$()Ldev/flexy/controlcenter/Controls$Listener;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->LISTENER:Ldev/flexy/controlcenter/Controls$Listener;

    .line 141
    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$21;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->REFRESH:Ljava/lang/Runnable;

    .line 440
    sput v2, Ldev/flexy/controlcenter/ConnState;->strVersion:I

    .line 441
    sput v2, Ldev/flexy/controlcenter/ConnState;->strLang:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    return-void
.end method

.method private static applyBackground(Ljava/util/List;ILjava/lang/String;II)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnState$Sim;",
            ">;I",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 358
    .line 360
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-nez v2, :cond_9

    move p4, v0

    .line 361
    :cond_9
    sget v2, Ldev/flexy/controlcenter/ConnState;->hotspotClients:I

    if-eq p4, v2, :cond_10

    .line 362
    sput p4, Ldev/flexy/controlcenter/ConnState;->hotspotClients:I

    move v0, v1

    .line 365
    :cond_10
    sget v2, Ldev/flexy/controlcenter/ConnState;->dataSubId:I

    if-ne p1, v2, :cond_1c

    sget-object v2, Ldev/flexy/controlcenter/ConnState;->sims:Ljava/util/List;

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/ConnState;->sameSims(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_21

    .line 366
    :cond_1c
    sput p1, Ldev/flexy/controlcenter/ConnState;->dataSubId:I

    .line 367
    sput-object p0, Ldev/flexy/controlcenter/ConnState;->sims:Ljava/util/List;

    move v0, v1

    .line 370
    :cond_21
    sget v2, Ldev/flexy/controlcenter/ConnState;->btCount:I

    if-ne p3, v2, :cond_2d

    sget-object v2, Ldev/flexy/controlcenter/ConnState;->btName:Ljava/lang/String;

    invoke-static {p2, v2}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 371
    :cond_2d
    sput p3, Ldev/flexy/controlcenter/ConnState;->btCount:I

    .line 372
    sput-object p2, Ldev/flexy/controlcenter/ConnState;->btName:Ljava/lang/String;

    move v0, v1

    .line 375
    :cond_32
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/ConnTelephony;->listen(Landroid/content/Context;I)V

    .line 376
    if-eqz v0, :cond_3e

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changedNow()V

    .line 377
    :cond_3e
    return-void
.end method

.method static available(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .prologue
    .line 521
    const-string v0, "hotspot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Ldev/flexy/controlcenter/ConnState;->hotspotAvailable:Ljava/lang/Boolean;

    .line 522
    :goto_a
    return-object v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static btController()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 405
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sbt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 406
    if-eqz v0, :cond_9

    :goto_8
    return-object v0

    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->bluetooth()Ljava/lang/Object;

    move-result-object v0

    goto :goto_8
.end method

.method static ccShown()Z
    .registers 2

    .prologue
    const/4 v0, 0x1

    .line 394
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v1

    .line 395
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->shown()Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_10

    move-result v1

    if-eqz v1, :cond_e

    .line 397
    :goto_d
    return v0

    .line 395
    :cond_e
    const/4 v0, 0x0

    goto :goto_d

    .line 396
    :catch_10
    move-exception v1

    goto :goto_d
.end method

.method static changed()V
    .registers 8

    .prologue
    .line 120
    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnState;->version:I

    .line 121
    sget-boolean v0, Ldev/flexy/controlcenter/ConnState;->queued:Z

    if-eqz v0, :cond_b

    .line 125
    :goto_a
    return-void

    .line 122
    :cond_b
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/ConnState;->queued:Z

    .line 123
    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x12c

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sget-wide v6, Ldev/flexy/controlcenter/ConnState;->lastRefresh:J

    sub-long/2addr v4, v6

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 124
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v2

    sget-object v3, Ldev/flexy/controlcenter/ConnState;->REFRESH:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1e

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_a
.end method

.method static changedNow()V
    .registers 1

    .prologue
    .line 129
    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnState;->version:I

    .line 130
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    .line 131
    return-void
.end method

.method static currentUser()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 733
    :try_start_1
    const-class v0, Landroid/app/ActivityManager;

    const-string v2, "getCurrentUser"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 734
    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 735
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_20

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1d} :catch_1f

    move-result v0

    .line 738
    :goto_1e
    return v0

    .line 736
    :catch_1f
    move-exception v0

    :cond_20
    move v0, v1

    .line 738
    goto :goto_1e
.end method

.method private static dataSaver(Landroid/content/Context;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 661
    :try_start_1
    const-string v1, "android.net.NetworkPolicyManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 662
    const-string v2, "from"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/content/Context;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 663
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "getRestrictBackground"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_35} :catch_37

    move-result v0

    .line 666
    :goto_36
    return v0

    .line 664
    :catch_37
    move-exception v1

    .line 665
    const-string v2, "conn: data saver state"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_36
.end method

.method private static disconnectVpn()Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v11, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v2, 0x0

    .line 710
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 711
    const-string v1, "vpn_management"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 712
    if-nez v3, :cond_12

    move v0, v2

    .line 727
    :goto_11
    return v0

    .line 713
    :cond_12
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->currentUser()I

    move-result v4

    .line 714
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getVpnConfig"

    new-array v5, v9, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-virtual {v0, v1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v9, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v2

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 715
    const-string v1, "user"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 716
    instance-of v0, v5, Ljava/lang/String;

    if-nez v0, :cond_3e

    move v0, v2

    goto :goto_11

    .line 717
    :cond_3e
    const-string v1, "[Legacy VPN]"

    .line 719
    :try_start_40
    const-string v0, "com.android.internal.net.VpnConfig"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v6, "LEGACY_VPN"

    .line 720
    invoke-virtual {v0, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 721
    instance-of v6, v0, Ljava/lang/String;

    if-eqz v6, :cond_89

    check-cast v0, Ljava/lang/String;
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_57} :catch_86

    .line 724
    :goto_57
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v6, "prepareVpn"

    new-array v7, v11, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v2

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v9

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v10

    invoke-virtual {v1, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v6, v11, [Ljava/lang/Object;

    aput-object v5, v6, v2

    aput-object v0, v6, v9

    .line 725
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v10

    invoke-virtual {v1, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 727
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_11

    .line 722
    :catch_86
    move-exception v0

    move-object v0, v1

    goto :goto_57

    :cond_89
    move-object v0, v1

    goto :goto_57
.end method

.method private static ensureStrings()V
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 451
    sget-object v3, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 452
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->strNow:Ldev/flexy/controlcenter/Controls$State;

    if-ne v3, v0, :cond_17

    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    sget v4, Ldev/flexy/controlcenter/ConnState;->strVersion:I

    if-ne v0, v4, :cond_17

    invoke-static {}, Ldev/flexy/controlcenter/Lang;->serial()I

    move-result v0

    sget v4, Ldev/flexy/controlcenter/ConnState;->strLang:I

    if-ne v0, v4, :cond_17

    .line 496
    :goto_16
    return-void

    .line 453
    :cond_17
    sput-object v3, Ldev/flexy/controlcenter/ConnState;->strNow:Ldev/flexy/controlcenter/Controls$State;

    .line 454
    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    sput v0, Ldev/flexy/controlcenter/ConnState;->strVersion:I

    .line 455
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->serial()I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/ConnState;->strLang:I

    .line 457
    sget v0, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    packed-switch v0, :pswitch_data_10c

    .line 469
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->qsSecondary:Ljava/lang/String;

    if-eqz v0, :cond_7a

    invoke-static {}, Ldev/flexy/controlcenter/Lang;->differsFromSystem()Z

    move-result v0

    if-nez v0, :cond_7a

    sget-object v0, Ldev/flexy/controlcenter/ConnState;->qsSecondary:Ljava/lang/String;

    .line 470
    :goto_34
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sShare:Ljava/lang/String;

    .line 473
    :goto_36
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-nez v0, :cond_8d

    .line 474
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->NO_SIM:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sCell:Ljava/lang/String;

    .line 485
    :goto_3e
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    if-nez v0, :cond_cd

    sget-object v0, Ldev/flexy/controlcenter/Text;->OFF:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sBt:Ljava/lang/String;

    .line 490
    :goto_46
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-nez v0, :cond_ef

    sget-object v0, Ldev/flexy/controlcenter/Text;->OFF:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sHotspot:Ljava/lang/String;

    .line 493
    :goto_4e
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-eqz v0, :cond_56

    invoke-static {}, Ldev/flexy/controlcenter/ConnVpn;->name()Ljava/lang/String;

    move-result-object v2

    .line 494
    :cond_56
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-eqz v0, :cond_104

    if-eqz v2, :cond_100

    :goto_5c
    sput-object v2, Ldev/flexy/controlcenter/ConnState;->sVpn:Ljava/lang/String;

    .line 495
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    if-eqz v0, :cond_108

    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->nfc:Z

    invoke-static {v0}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v0

    :goto_68
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sNfc:Ljava/lang/String;

    goto :goto_16

    .line 459
    :pswitch_6b
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sShare:Ljava/lang/String;

    goto :goto_36

    .line 462
    :pswitch_70
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sShare:Ljava/lang/String;

    goto :goto_36

    .line 465
    :pswitch_75
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE_SHORT:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sShare:Ljava/lang/String;

    goto :goto_36

    .line 470
    :cond_7a
    sget v0, Ldev/flexy/controlcenter/ConnState;->qsTileState:I

    if-ltz v0, :cond_8b

    sget v0, Ldev/flexy/controlcenter/ConnState;->qsTileState:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_89

    move v0, v1

    :goto_84
    invoke-static {v0}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    :cond_89
    const/4 v0, 0x0

    goto :goto_84

    :cond_8b
    move-object v0, v2

    goto :goto_34

    .line 475
    :cond_8d
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_95

    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-nez v0, :cond_9a

    .line 476
    :cond_95
    sget-object v0, Ldev/flexy/controlcenter/Text;->OFF:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sCell:Ljava/lang/String;

    goto :goto_3e

    .line 478
    :cond_9a
    invoke-static {}, Ldev/flexy/controlcenter/ConnTelephony;->label()Ljava/lang/String;

    move-result-object v0

    .line 479
    iget-object v4, v3, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    .line 480
    if-eqz v4, :cond_be

    if-eqz v0, :cond_be

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sCell:Ljava/lang/String;

    goto :goto_3e

    .line 481
    :cond_be
    if-eqz v4, :cond_c4

    sput-object v4, Ldev/flexy/controlcenter/ConnState;->sCell:Ljava/lang/String;

    goto/16 :goto_3e

    .line 482
    :cond_c4
    if-eqz v0, :cond_ca

    :goto_c6
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sCell:Ljava/lang/String;

    goto/16 :goto_3e

    :cond_ca
    sget-object v0, Ldev/flexy/controlcenter/Text;->ON:Ljava/lang/String;

    goto :goto_c6

    .line 486
    :cond_cd
    sget v0, Ldev/flexy/controlcenter/ConnState;->btCount:I

    if-gtz v0, :cond_d7

    sget-object v0, Ldev/flexy/controlcenter/Text;->ON:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sBt:Ljava/lang/String;

    goto/16 :goto_46

    .line 487
    :cond_d7
    sget v0, Ldev/flexy/controlcenter/ConnState;->btCount:I

    if-ne v0, v1, :cond_e5

    sget-object v0, Ldev/flexy/controlcenter/ConnState;->btName:Ljava/lang/String;

    if-eqz v0, :cond_e5

    sget-object v0, Ldev/flexy/controlcenter/ConnState;->btName:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sBt:Ljava/lang/String;

    goto/16 :goto_46

    .line 488
    :cond_e5
    sget v0, Ldev/flexy/controlcenter/ConnState;->btCount:I

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnText;->devices(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sBt:Ljava/lang/String;

    goto/16 :goto_46

    .line 491
    :cond_ef
    sget v0, Ldev/flexy/controlcenter/ConnState;->hotspotClients:I

    if-lez v0, :cond_fd

    sget v0, Ldev/flexy/controlcenter/ConnState;->hotspotClients:I

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnText;->connections(I)Ljava/lang/String;

    move-result-object v0

    :goto_f9
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sHotspot:Ljava/lang/String;

    goto/16 :goto_4e

    :cond_fd
    sget-object v0, Ldev/flexy/controlcenter/Text;->ON:Ljava/lang/String;

    goto :goto_f9

    .line 494
    :cond_100
    sget-object v2, Ldev/flexy/controlcenter/ConnText;->CONNECTED:Ljava/lang/String;

    goto/16 :goto_5c

    :cond_104
    sget-object v2, Ldev/flexy/controlcenter/Text;->NOT_CONNECTED:Ljava/lang/String;

    goto/16 :goto_5c

    .line 495
    :cond_108
    sget-object v0, Ldev/flexy/controlcenter/ConnText;->UNAVAILABLE:Ljava/lang/String;

    goto/16 :goto_68

    .line 457
    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_6b
        :pswitch_70
        :pswitch_75
    .end packed-switch
.end method

.method private static eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .prologue
    .line 233
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_5
.end method

.method private static hotspotByTile()V
    .registers 4

    .prologue
    const/4 v3, 0x2

    .line 580
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->hotspotTile()Ljava/lang/Object;

    move-result-object v0

    .line 581
    if-eqz v0, :cond_11

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->tileKey(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->clickTile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    :cond_11
    const-string v0, "Hotspot"

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->click(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 582
    :cond_19
    new-array v0, v3, [J

    fill-array-data v0, :array_38

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->refreshLater([J)V

    .line 587
    :goto_21
    return-void

    .line 585
    :cond_22
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.WIFI_AP_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.settings.TETHER_SETTINGS"

    aput-object v2, v0, v1

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    aput-object v1, v0, v3

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    goto :goto_21

    .line 582
    nop

    :array_38
    .array-data 8
        0x190
        0x5dc
    .end array-data
.end method

.method static hotspotTile()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 431
    const-string v0, "HotspotTile"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 432
    if-nez v0, :cond_e

    const-string v0, "hotspot"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 433
    :cond_e
    if-nez v0, :cond_16

    const-string v0, "Hotspot"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 434
    :cond_16
    return-object v0
.end method

.method static synthetic lambda$probeQuickShareSettings$17()V
    .registers 12

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x1

    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 826
    const/4 v1, 0x3

    new-array v8, v1, [Ljava/lang/String;

    const-string v1, "system"

    aput-object v1, v8, v0

    const-string v1, "secure"

    aput-object v1, v8, v2

    const-string v1, "global"

    aput-object v1, v8, v3

    .line 827
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 828
    array-length v10, v8

    move v7, v0

    :goto_1a
    if-ge v7, v10, :cond_ee

    aget-object v11, v8, v7

    .line 831
    :try_start_1e
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://settings/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 832
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "name"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "value"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 831
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_50} :catch_f1
    .catchall {:try_start_1e .. :try_end_50} :catchall_e2

    move-result-object v1

    .line 834
    :cond_51
    :goto_51
    if-eqz v1, :cond_da

    :try_start_53
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_da

    .line 835
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 836
    if-eqz v0, :cond_51

    .line 837
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 838
    const-string v3, "quick_share"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96

    const-string v3, "quickshare"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96

    const-string v3, "sharelive"

    .line 839
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96

    const-string v3, "nearby"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96

    const-string v3, "visib"

    .line 840
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96

    const-string v3, "share_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_51

    .line 841
    :cond_96
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x3d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    .line 842
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_b8
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_b8} :catch_b9
    .catchall {:try_start_53 .. :try_end_b8} :catchall_ef

    goto :goto_51

    .line 845
    :catch_b9
    move-exception v0

    .line 846
    :goto_ba
    :try_start_ba
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conn: settings probe "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_d0
    .catchall {:try_start_ba .. :try_end_d0} :catchall_ef

    .line 848
    if-eqz v1, :cond_d5

    .line 850
    :try_start_d2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_d5
    .catch Ljava/lang/Throwable; {:try_start_d2 .. :try_end_d5} :catch_ea

    .line 828
    :cond_d5
    :goto_d5
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto/16 :goto_1a

    .line 848
    :cond_da
    if-eqz v1, :cond_d5

    .line 850
    :try_start_dc
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_df
    .catch Ljava/lang/Throwable; {:try_start_dc .. :try_end_df} :catch_e0

    goto :goto_d5

    .line 851
    :catch_e0
    move-exception v0

    goto :goto_d5

    .line 848
    :catchall_e2
    move-exception v0

    move-object v1, v6

    :goto_e4
    if-eqz v1, :cond_e9

    .line 850
    :try_start_e6
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_e9
    .catch Ljava/lang/Throwable; {:try_start_e6 .. :try_end_e9} :catch_ec

    .line 854
    :cond_e9
    :goto_e9
    throw v0

    .line 851
    :catch_ea
    move-exception v0

    goto :goto_d5

    :catch_ec
    move-exception v1

    goto :goto_e9

    .line 857
    :cond_ee
    return-void

    .line 848
    :catchall_ef
    move-exception v0

    goto :goto_e4

    .line 845
    :catch_f1
    move-exception v0

    move-object v1, v6

    goto :goto_ba
.end method

.method static synthetic lambda$readBackground$4()V
    .registers 1

    .prologue
    .line 285
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/ConnState;->bgDeferred:Z

    .line 286
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->readBackground()V

    .line 287
    return-void
.end method

.method static synthetic lambda$readBackground$5(Ljava/util/List;ILjava/lang/String;II)V
    .registers 7

    .prologue
    .line 346
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/ConnState;->bgQueued:Z

    .line 348
    :try_start_3
    invoke-static {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/ConnState;->applyBackground(Ljava/util/List;ILjava/lang/String;II)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_7

    .line 352
    :goto_6
    return-void

    .line 349
    :catch_7
    move-exception v0

    .line 350
    const-string v1, "conn: apply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method

.method static synthetic lambda$readBackground$6(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;)V
    .registers 14

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 299
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 300
    const/4 v3, -0x1

    .line 304
    if-eqz p0, :cond_a3

    .line 306
    const/4 v0, 0x0

    :try_start_b
    const-string v4, "getNumConnectedDevices"

    const/4 v5, 0x0

    invoke-static {p0, v4, v5}, Ldev/flexy/controlcenter/ConnRefl;->callInt(Ljava/lang/Object;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_15} :catch_9d

    move-result v0

    move v5, v0

    .line 312
    :goto_17
    :try_start_17
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 313
    const-class v4, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 314
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v3

    .line 315
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 316
    if-eqz v0, :cond_c0

    .line 317
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_31
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 318
    new-instance v7, Ldev/flexy/controlcenter/ConnState$Sim;

    invoke-direct {v7}, Ldev/flexy/controlcenter/ConnState$Sim;-><init>()V

    .line 319
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v8

    iput v8, v7, Ldev/flexy/controlcenter/ConnState$Sim;->subId:I

    .line 320
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v8

    iput v8, v7, Ldev/flexy/controlcenter/ConnState$Sim;->slot:I

    .line 321
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v8

    .line 322
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getCarrierName()Ljava/lang/CharSequence;

    move-result-object v9

    .line 323
    if-eqz v8, :cond_a6

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_a6

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 324
    :goto_62
    iput-object v0, v7, Ldev/flexy/controlcenter/ConnState$Sim;->name:Ljava/lang/String;

    .line 325
    if-eqz v9, :cond_be

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_be

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_70
    iput-object v0, v7, Ldev/flexy/controlcenter/ConnState$Sim;->carrier:Ljava/lang/String;

    .line 326
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_75} :catch_76

    goto :goto_31

    .line 329
    :catch_76
    move-exception v0

    .line 330
    const-string v4, "conn: subscriptions"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v4, v3

    .line 332
    :goto_7d
    if-eqz p1, :cond_91

    .line 334
    :try_start_7f
    invoke-static {p2, p3}, Ldev/flexy/controlcenter/ConnBluetooth;->connectedNames(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 335
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 336
    if-lez v2, :cond_c2

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_90
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_90} :catch_c4

    :goto_90
    move-object v1, v0

    .line 345
    :cond_91
    :goto_91
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v6, v4, v1, v2, v5}, Ldev/flexy/controlcenter/ConnState$$Lambda$19;->lambdaFactory$(Ljava/util/List;ILjava/lang/String;II)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 353
    return-void

    .line 307
    :catch_9d
    move-exception v0

    .line 308
    const-string v4, "conn: hotspot clients"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a3
    move v5, v2

    goto/16 :goto_17

    .line 324
    :cond_a6
    :try_start_a6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SIM "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v7, Ldev/flexy/controlcenter/ConnState$Sim;->slot:I

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_bc
    .catch Ljava/lang/Throwable; {:try_start_a6 .. :try_end_bc} :catch_76

    move-result-object v0

    goto :goto_62

    :cond_be
    move-object v0, v1

    .line 325
    goto :goto_70

    :cond_c0
    move v4, v3

    .line 331
    goto :goto_7d

    :cond_c2
    move-object v0, v1

    .line 336
    goto :goto_90

    .line 337
    :catch_c4
    move-exception v3

    move v0, v2

    .line 338
    const-string v2, "conn: bluetooth names"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v2, v0

    goto :goto_91
.end method

.method static synthetic lambda$readMain$3()V
    .registers 2

    .prologue
    .line 191
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 192
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareSettings()V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 196
    :cond_f
    :goto_f
    return-void

    .line 193
    :catch_10
    move-exception v0

    .line 194
    const-string v1, "conn: quick share settings"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method static synthetic lambda$refreshLater$1()V
    .registers 0

    .prologue
    .line 135
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changed()V

    return-void
.end method

.method static synthetic lambda$setDataSim$18(Z)V
    .registers 5

    .prologue
    const/4 v3, 0x2

    .line 890
    if-nez p0, :cond_17

    .line 891
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.MANAGE_ALL_SIM_PROFILES_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.settings.DATA_ROAMING_SETTINGS"

    aput-object v2, v0, v1

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    aput-object v1, v0, v3

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    .line 895
    :cond_17
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->changed()V

    .line 896
    new-array v0, v3, [J

    fill-array-data v0, :array_24

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->refreshLater([J)V

    .line 897
    return-void

    .line 896
    nop

    :array_24
    .array-data 8
        0x1f4
        0x7d0
    .end array-data
.end method

.method static synthetic lambda$setDataSim$19(I)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 880
    .line 882
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/telephony/SubscriptionManager;

    .line 883
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 884
    const-string v2, "setDefaultDataSubId"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/ConnRefl;->run(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Z
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1c} :catch_29

    move-result v0

    .line 889
    :goto_1d
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$13;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 898
    return-void

    .line 885
    :catch_29
    move-exception v0

    .line 886
    const-string v2, "conn: data sim"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_1d
.end method

.method static synthetic lambda$setDataSim$20(I)V
    .registers 3

    .prologue
    .line 877
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 878
    if-nez v0, :cond_7

    .line 899
    :goto_6
    return-void

    .line 879
    :cond_7
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState$$Lambda$12;->lambdaFactory$(I)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6
.end method

.method static synthetic lambda$setHotspot$10(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 647
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_b

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 650
    :goto_a
    return-object v0

    .line 648
    :cond_b
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_19

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a

    .line 649
    :cond_19
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    if-ne v0, v1, :cond_24

    const-string v0, "ControlCenterTethering"

    goto :goto_a

    .line 650
    :cond_24
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static synthetic lambda$setHotspot$11(Ljava/lang/Runnable;)V
    .registers 1

    .prologue
    .line 652
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$static$0()V
    .registers 3

    .prologue
    .line 92
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 93
    sget-object v1, Ldev/flexy/controlcenter/ConnState;->seen:Ldev/flexy/controlcenter/Controls$State;

    .line 94
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->seen:Ldev/flexy/controlcenter/Controls$State;

    .line 95
    if-eqz v1, :cond_13

    iget-boolean v2, v0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-nez v2, :cond_13

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnState;->sameConnectivity(Ldev/flexy/controlcenter/Controls$State;Ldev/flexy/controlcenter/Controls$State;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 100
    :goto_12
    return-void

    .line 96
    :cond_13
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changed()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_12

    .line 97
    :catch_17
    move-exception v0

    .line 98
    const-string v1, "conn: controls changed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method

.method static synthetic lambda$static$2()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 144
    invoke-static {}, Ldev/flexy/controlcenter/CCView;->inMotion()Z

    move-result v0

    if-eqz v0, :cond_1f

    sget v0, Ldev/flexy/controlcenter/ConnState;->motionWaits:I

    const/16 v1, 0xa

    if-ge v0, v1, :cond_1f

    .line 145
    sget v0, Ldev/flexy/controlcenter/ConnState;->motionWaits:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/ConnState;->motionWaits:I

    .line 146
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/ConnState;->REFRESH:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 158
    :goto_1e
    return-void

    .line 149
    :cond_1f
    sput v2, Ldev/flexy/controlcenter/ConnState;->motionWaits:I

    .line 150
    sput-boolean v2, Ldev/flexy/controlcenter/ConnState;->queued:Z

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/ConnState;->lastRefresh:J

    .line 153
    :try_start_29
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->readMain()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changedNow()V
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_32} :catch_36

    .line 157
    :cond_32
    :goto_32
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->readBackground()V

    goto :goto_1e

    .line 154
    :catch_36
    move-exception v0

    .line 155
    const-string v1, "conn: refresh"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_32
.end method

.method static synthetic lambda$toggleHotspot$7(Z)V
    .registers 3

    .prologue
    .line 567
    if-nez p0, :cond_5

    :try_start_2
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->hotspotByTile()V

    .line 568
    :cond_5
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->changed()V

    .line 569
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_1a

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->refreshLater([J)V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_11} :catch_12

    .line 573
    :goto_11
    return-void

    .line 570
    :catch_12
    move-exception v0

    .line 571
    const-string v1, "conn: hotspot after"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_11

    .line 569
    nop

    :array_1a
    .array-data 8
        0x190
        0x5dc
    .end array-data
.end method

.method static synthetic lambda$toggleHotspot$8(Z)V
    .registers 4

    .prologue
    .line 558
    const/4 v0, 0x0

    .line 560
    :try_start_1
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState;->setHotspot(Z)Z
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_11

    move-result v0

    .line 565
    :goto_5
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$18;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 574
    return-void

    .line 561
    :catch_11
    move-exception v1

    .line 562
    const-string v2, "conn: hotspot"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method static synthetic lambda$toggleHotspot$9(Z)V
    .registers 3

    .prologue
    .line 552
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 553
    if-nez v0, :cond_a

    .line 554
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->hotspotByTile()V

    .line 575
    :goto_9
    return-void

    .line 557
    :cond_a
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState$$Lambda$17;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9
.end method

.method static synthetic lambda$toggleNfc$15(Z)V
    .registers 4

    .prologue
    .line 779
    if-nez p0, :cond_1a

    const-string v0, "NfcTile"

    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->clickTile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 780
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.NFC_SETTINGS"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.settings.WIRELESS_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    .line 783
    :cond_1a
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->changed()V

    .line 784
    return-void
.end method

.method static synthetic lambda$toggleNfc$16(Z)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 768
    .line 771
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    .line 770
    invoke-static {v1}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v2

    .line 772
    if-eqz v2, :cond_2b

    if-eqz p0, :cond_28

    const-string v1, "enable"

    :goto_f
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 773
    :goto_16
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1b} :catch_2d

    move-result v0

    .line 778
    :goto_1c
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$14;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 785
    return-void

    .line 772
    :cond_28
    :try_start_28
    const-string v1, "disable"
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_2a} :catch_2d

    goto :goto_f

    :cond_2b
    const/4 v1, 0x0

    goto :goto_16

    .line 774
    :catch_2d
    move-exception v1

    .line 775
    const-string v2, "conn: nfc"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1c
.end method

.method static synthetic lambda$toggleVpn$12(Z)V
    .registers 4

    .prologue
    .line 698
    if-nez p0, :cond_d

    const/4 v0, 0x1

    :try_start_3
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.VPN_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    .line 699
    :cond_d
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->changed()V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_10} :catch_11

    .line 703
    :goto_10
    return-void

    .line 700
    :catch_11
    move-exception v0

    .line 701
    const-string v1, "conn: vpn after"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method

.method static synthetic lambda$toggleVpn$13()V
    .registers 3

    .prologue
    .line 689
    const/4 v0, 0x0

    .line 691
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->disconnectVpn()Z
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_11

    move-result v0

    .line 696
    :goto_5
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$16;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 704
    return-void

    .line 692
    :catch_11
    move-exception v1

    .line 693
    const-string v2, "conn: vpn"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method static synthetic lambda$toggleVpn$14()V
    .registers 3

    .prologue
    .line 683
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 684
    if-nez v0, :cond_12

    .line 685
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.VPN_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    .line 705
    :goto_11
    return-void

    .line 688
    :cond_12
    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$15;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_11
.end method

.method private static levelOf(ILjava/lang/String;)I
    .registers 5

    .prologue
    const/4 v2, 0x1

    const/4 v0, -0x1

    .line 238
    if-gez p0, :cond_5

    .line 243
    :cond_4
    :goto_4
    return v0

    .line 239
    :cond_5
    invoke-static {p1}, Ldev/flexy/controlcenter/ConnState;->textLevel(Ljava/lang/String;)I

    move-result v1

    .line 240
    if-ltz v1, :cond_d

    move v0, v1

    goto :goto_4

    .line 241
    :cond_d
    const/4 v1, 0x2

    if-ne p0, v1, :cond_12

    move v0, v2

    goto :goto_4

    .line 242
    :cond_12
    if-ne p0, v2, :cond_4

    const/4 v0, 0x0

    goto :goto_4
.end method

.method private static main()Landroid/os/Handler;
    .registers 2

    .prologue
    .line 114
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->main:Landroid/os/Handler;

    if-nez v0, :cond_f

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->main:Landroid/os/Handler;

    .line 115
    :cond_f
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static varargs openSettings([Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 904
    array-length v0, p0

    new-array v1, v0, [Landroid/content/Intent;

    .line 905
    const/4 v0, 0x0

    :goto_4
    array-length v2, p0

    if-ge v0, v2, :cond_13

    new-instance v2, Landroid/content/Intent;

    aget-object v3, p0, v0

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 906
    :cond_13
    invoke-static {v1}, Ldev/flexy/controlcenter/ConnState;->resolve([Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object v0

    .line 907
    if-eqz v0, :cond_1d

    :goto_19
    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    .line 908
    return-void

    .line 907
    :cond_1d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    goto :goto_19
.end method

.method static probeQuickShareSettings()V
    .registers 2

    .prologue
    .line 821
    sget-boolean v0, Ldev/flexy/controlcenter/ConnState;->probed:Z

    if-eqz v0, :cond_5

    .line 858
    :cond_4
    :goto_4
    return-void

    .line 822
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/ConnState;->probed:Z

    .line 823
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 824
    if-eqz v0, :cond_4

    .line 825
    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$10;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method static quickShareOn()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 526
    sget v1, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    if-ge v1, v0, :cond_e

    sget v1, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    if-gez v1, :cond_f

    sget v1, Ldev/flexy/controlcenter/ConnState;->qsTileState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_f

    :cond_e
    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method static quickShareSettings()V
    .registers 7

    .prologue
    .line 862
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.service.quicksettings.action.QS_TILE_PREFERENCES"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.samsung.android.app.sharelive"

    .line 863
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 864
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.service.quicksettings.action.QS_TILE_PREFERENCES"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.samsung.android.app.sharelive"

    .line 865
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.extra.COMPONENT_NAME"

    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "com.samsung.android.app.sharelive"

    const-string v5, "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService"

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v1

    .line 867
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v4, "package"

    const-string v5, "com.samsung.android.app.sharelive"

    const/4 v6, 0x0

    .line 868
    invoke-static {v4, v5, v6}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 869
    const/4 v3, 0x4

    new-array v3, v3, [Landroid/content/Intent;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v0, v3, v1

    const/4 v0, 0x2

    const-string v1, "com.samsung.android.app.sharelive"

    invoke-static {v1}, Ldev/flexy/controlcenter/Launch;->app(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    aput-object v1, v3, v0

    const/4 v0, 0x3

    aput-object v2, v3, v0

    invoke-static {v3}, Ldev/flexy/controlcenter/ConnState;->resolve([Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object v0

    .line 870
    if-eqz v0, :cond_57

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    .line 871
    :cond_57
    return-void
.end method

.method static quickShareTile()Ljava/lang/Object;
    .registers 6

    .prologue
    .line 411
    sget-object v1, Ldev/flexy/controlcenter/Launch;->TILES:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 412
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 413
    if-eqz v3, :cond_6

    .line 415
    :try_start_18
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "isDestroyed"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v2, v5}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 416
    const-string v1, "getComponent"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v1, v2}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 417
    instance-of v1, v2, Landroid/content/ComponentName;

    if-eqz v1, :cond_6

    const-string v5, "com.samsung.android.app.sharelive"

    move-object v0, v2

    check-cast v0, Landroid/content/ComponentName;

    move-object v1, v0

    .line 418
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService"

    check-cast v2, Landroid/content/ComponentName;

    .line 419
    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_51} :catch_56

    move-result v1

    if-eqz v1, :cond_6

    move-object v1, v3

    .line 426
    :goto_55
    return-object v1

    .line 422
    :catch_56
    move-exception v1

    .line 423
    const-string v2, "conn: quick share tile"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    .line 426
    :cond_5d
    const/4 v1, 0x0

    goto :goto_55
.end method

.method private static readBackground()V
    .registers 8

    .prologue
    const-wide/16 v6, 0x5dc

    const/4 v4, 0x1

    .line 280
    sget-boolean v0, Ldev/flexy/controlcenter/ConnState;->bgQueued:Z

    if-nez v0, :cond_b

    sget-boolean v0, Ldev/flexy/controlcenter/ConnState;->bgDeferred:Z

    if-eqz v0, :cond_c

    .line 354
    :cond_b
    :goto_b
    return-void

    .line 281
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/ConnState;->lastBg:J

    sub-long/2addr v0, v2

    .line 282
    cmp-long v2, v0, v6

    if-gez v2, :cond_27

    .line 283
    sput-boolean v4, Ldev/flexy/controlcenter/ConnState;->bgDeferred:Z

    .line 284
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    sub-long v0, v6, v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_b

    .line 290
    :cond_27
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v1

    .line 291
    if-eqz v1, :cond_b

    .line 292
    sput-boolean v4, Ldev/flexy/controlcenter/ConnState;->bgQueued:Z

    .line 293
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Ldev/flexy/controlcenter/ConnState;->lastBg:J

    .line 294
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v0, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    .line 295
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->btController()Ljava/lang/Object;

    move-result-object v3

    .line 296
    invoke-static {}, Ldev/flexy/controlcenter/ConnBluetooth;->manager()Ljava/lang/Object;

    move-result-object v4

    .line 297
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-eqz v0, :cond_53

    invoke-static {}, Ldev/flexy/controlcenter/Sys;->hotspot()Ljava/lang/Object;

    move-result-object v0

    .line 298
    :goto_4b
    invoke-static {v0, v2, v3, v4}, Ldev/flexy/controlcenter/ConnState$$Lambda$4;->lambdaFactory$(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b

    .line 297
    :cond_53
    const/4 v0, 0x0

    goto :goto_4b
.end method

.method private static readMain()Z
    .registers 12

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 166
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareTile()Ljava/lang/Object;

    move-result-object v0

    .line 169
    if-eqz v0, :cond_da

    .line 170
    const-string v1, "getState"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 171
    const-string v0, "state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 172
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_ca

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v2, v0

    .line 173
    :goto_23
    const-string v0, "secondaryLabel"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 174
    instance-of v0, v1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_cd

    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_cd

    .line 175
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    :goto_3a
    invoke-static {v2, v0}, Ldev/flexy/controlcenter/ConnState;->levelOf(ILjava/lang/String;)I

    move-result v7

    .line 178
    sget v1, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    if-ltz v1, :cond_78

    if-ltz v7, :cond_78

    sget v1, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    if-eq v7, v1, :cond_78

    .line 183
    if-eqz v7, :cond_54

    sget v1, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    if-eqz v1, :cond_54

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->textLevel(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_d0

    :cond_54
    move v1, v5

    .line 184
    :goto_55
    if-eqz v1, :cond_d2

    sget v1, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    if-eq v7, v1, :cond_d2

    .line 185
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sget-wide v10, Ldev/flexy/controlcenter/ConnState;->qsWantAt:J

    sub-long/2addr v8, v10

    const-wide/16 v10, 0xfa0

    cmp-long v1, v8, v10

    if-gez v1, :cond_d2

    move v1, v5

    .line 186
    :goto_69
    sput v3, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    .line 187
    if-eqz v1, :cond_78

    .line 188
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v1

    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 199
    :cond_78
    sget v1, Ldev/flexy/controlcenter/ConnState;->qsTileState:I

    if-ne v2, v1, :cond_88

    sget v1, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    if-ne v7, v1, :cond_88

    sget-object v1, Ldev/flexy/controlcenter/ConnState;->qsSecondary:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d8

    .line 206
    :cond_88
    sput v2, Ldev/flexy/controlcenter/ConnState;->qsTileState:I

    .line 207
    sput v7, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    .line 208
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->qsSecondary:Ljava/lang/String;

    move v1, v5

    .line 213
    :goto_8f
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->hotspotTile()Ljava/lang/Object;

    move-result-object v0

    .line 215
    if-eqz v0, :cond_d6

    .line 216
    const-string v2, "getState"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "state"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 217
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_d6

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_b0

    move v6, v5

    :cond_b0
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    move-object v0, v4

    .line 219
    :goto_b5
    if-nez v0, :cond_bf

    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v2, :cond_bf

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 220
    :cond_bf
    sget-object v2, Ldev/flexy/controlcenter/ConnState;->hotspotAvailable:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d4

    .line 221
    sput-object v0, Ldev/flexy/controlcenter/ConnState;->hotspotAvailable:Ljava/lang/Boolean;

    .line 224
    :goto_c9
    return v5

    :cond_ca
    move v2, v3

    .line 172
    goto/16 :goto_23

    :cond_cd
    move-object v0, v4

    .line 175
    goto/16 :goto_3a

    :cond_d0
    move v1, v6

    .line 183
    goto :goto_55

    :cond_d2
    move v1, v6

    .line 185
    goto :goto_69

    :cond_d4
    move v5, v1

    goto :goto_c9

    :cond_d6
    move-object v0, v4

    goto :goto_b5

    :cond_d8
    move v1, v6

    goto :goto_8f

    :cond_da
    move-object v0, v4

    move v2, v3

    goto/16 :goto_3a
.end method

.method static varargs refreshLater([J)V
    .registers 7

    .prologue
    .line 135
    array-length v1, p0

    const/4 v0, 0x0

    :goto_2
    if-ge v0, v1, :cond_14

    aget-wide v2, p0, v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->main()Landroid/os/Handler;

    move-result-object v4

    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$1;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 136
    :cond_14
    return-void
.end method

.method static varargs resolve([Landroid/content/Intent;)Landroid/content/Intent;
    .registers 2

    .prologue
    .line 912
    invoke-static {p0}, Ldev/flexy/controlcenter/Launch;->first([Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private static sameConnectivity(Ldev/flexy/controlcenter/Controls$State;Ldev/flexy/controlcenter/Controls$State;)Z
    .registers 4

    .prologue
    .line 103
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    if-ne v0, v1, :cond_6a

    iget v0, p0, Ldev/flexy/controlcenter/Controls$State;->wifiLevel:I

    iget v1, p1, Ldev/flexy/controlcenter/Controls$State;->wifiLevel:I

    if-ne v0, v1, :cond_6a

    iget-object v0, p0, Ldev/flexy/controlcenter/Controls$State;->wifiName:Ljava/lang/String;

    iget-object v1, p1, Ldev/flexy/controlcenter/Controls$State;->wifiName:Ljava/lang/String;

    .line 105
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->bluetoothConnected:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->bluetoothConnected:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->data:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-ne v0, v1, :cond_6a

    iget-object v0, p0, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    iget-object v1, p1, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    .line 107
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    iget v0, p0, Ldev/flexy/controlcenter/Controls$State;->cellLevel:I

    iget v1, p1, Ldev/flexy/controlcenter/Controls$State;->cellLevel:I

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->inService:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->inService:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->nfc:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->nfc:Z

    if-ne v0, v1, :cond_6a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    if-ne v0, v1, :cond_6a

    const/4 v0, 0x1

    .line 103
    :goto_69
    return v0

    .line 107
    :cond_6a
    const/4 v0, 0x0

    goto :goto_69
.end method

.method private static sameSims(Ljava/util/List;Ljava/util/List;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnState$Sim;",
            ">;",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnState$Sim;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 380
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_c

    .line 388
    :cond_b
    :goto_b
    return v3

    :cond_c
    move v2, v3

    .line 381
    :goto_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_3d

    .line 382
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnState$Sim;

    .line 383
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/ConnState$Sim;

    .line 384
    iget v4, v0, Ldev/flexy/controlcenter/ConnState$Sim;->subId:I

    iget v5, v1, Ldev/flexy/controlcenter/ConnState$Sim;->subId:I

    if-ne v4, v5, :cond_b

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnState$Sim;->name:Ljava/lang/String;

    iget-object v5, v1, Ldev/flexy/controlcenter/ConnState$Sim;->name:Ljava/lang/String;

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnState$Sim;->carrier:Ljava/lang/String;

    iget-object v1, v1, Ldev/flexy/controlcenter/ConnState$Sim;->carrier:Ljava/lang/String;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ConnState;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 381
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_d

    .line 388
    :cond_3d
    const/4 v3, 0x1

    goto :goto_b
.end method

.method static setDataSim(I)V
    .registers 2

    .prologue
    .line 875
    sget v0, Ldev/flexy/controlcenter/ConnState;->dataSubId:I

    if-ne p0, v0, :cond_5

    .line 900
    :goto_4
    return-void

    .line 876
    :cond_5
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState$$Lambda$11;->lambdaFactory$(I)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_4
.end method

.method private static setHotspot(Z)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v11, 0x3

    const/4 v3, 0x0

    const/4 v10, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 599
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v4

    .line 602
    :try_start_9
    const-string v2, "sem_wifi"

    invoke-virtual {v4, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_e} :catch_18

    move-result-object v2

    .line 606
    :goto_f
    if-eqz p0, :cond_51

    .line 608
    invoke-static {v4}, Ldev/flexy/controlcenter/ConnState;->dataSaver(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_20

    .line 655
    :cond_17
    :goto_17
    return v0

    .line 603
    :catch_18
    move-exception v2

    .line 604
    const-string v5, "conn: sem_wifi"

    invoke-static {v5, v2}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v2, v3

    goto :goto_f

    .line 610
    :cond_20
    :try_start_20
    const-string v5, "com.samsung.android.wifi.SemWifiApCust"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "isProvisioningNeeded"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Class;

    .line 611
    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-virtual {v5, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 612
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_3c} :catch_ed

    move-result v5

    if-nez v5, :cond_17

    .line 616
    :goto_3f
    if-eqz v2, :cond_51

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v6, "isOverAllMhsDataLimitReached"

    new-array v7, v0, [Ljava/lang/Object;

    invoke-static {v2, v6, v7}, Ldev/flexy/controlcenter/ConnRefl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    .line 621
    :cond_51
    if-eqz v2, :cond_83

    .line 622
    const-string v4, "android.net.wifi.SoftApConfiguration"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 623
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "setWifiApEnabled"

    new-array v7, v10, [Ljava/lang/Class;

    aput-object v4, v7, v0

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v7, v1

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v10, [Ljava/lang/Object;

    aput-object v3, v5, v0

    .line 624
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v5, v1

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 625
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    move v0, v1

    .line 629
    goto :goto_17

    .line 634
    :cond_83
    const-string v2, "tethering"

    invoke-virtual {v4, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 635
    if-eqz v2, :cond_17

    .line 636
    if-nez p0, :cond_ab

    .line 637
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "stopTethering"

    new-array v5, v1, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    .line 638
    goto/16 :goto_17

    .line 640
    :cond_ab
    const-string v3, "android.net.TetheringManager$StartTetheringCallback"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 641
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Class;

    aput-object v3, v5, v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$6;->lambdaFactory$()Ljava/lang/reflect/InvocationHandler;

    move-result-object v6

    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    .line 652
    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$7;->lambdaFactory$()Ljava/util/concurrent/Executor;

    move-result-object v5

    .line 653
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "startTethering"

    new-array v8, v11, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v0

    const-class v9, Ljava/util/concurrent/Executor;

    aput-object v9, v8, v1

    aput-object v3, v8, v10

    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v11, [Ljava/lang/Object;

    .line 654
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v0

    aput-object v5, v6, v1

    aput-object v4, v6, v10

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    .line 655
    goto/16 :goto_17

    .line 613
    :catch_ed
    move-exception v5

    goto/16 :goto_3f
.end method

.method static setQuickShare(I)V
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 794
    sget v2, Ldev/flexy/controlcenter/ConnState;->qsLevel:I

    .line 795
    if-ne p0, v2, :cond_9

    if-ltz p0, :cond_9

    .line 814
    :goto_8
    return-void

    .line 800
    :cond_9
    if-ltz v2, :cond_13

    if-nez p0, :cond_38

    move v3, v1

    :goto_e
    if-nez v2, :cond_3a

    move v2, v1

    :goto_11
    if-eq v3, v2, :cond_14

    :cond_13
    move v0, v1

    .line 801
    :cond_14
    if-eqz v0, :cond_3c

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareTile()Ljava/lang/Object;

    move-result-object v0

    .line 802
    :goto_1a
    if-eqz v0, :cond_3e

    const-string v0, "com.samsung.android.app.sharelive"

    const-string v1, "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Launch;->clickTile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 807
    sput p0, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    .line 808
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/ConnState;->qsWantAt:J

    .line 809
    const/4 v0, 0x3

    new-array v0, v0, [J

    fill-array-data v0, :array_46

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->refreshLater([J)V

    goto :goto_8

    :cond_38
    move v3, v0

    .line 800
    goto :goto_e

    :cond_3a
    move v2, v0

    goto :goto_11

    .line 801
    :cond_3c
    const/4 v0, 0x0

    goto :goto_1a

    .line 812
    :cond_3e
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    .line 813
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareSettings()V

    goto :goto_8

    .line 809
    nop

    :array_46
    .array-data 8
        0x12c
        0x3e8
        0x9c4
    .end array-data
.end method

.method static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 500
    if-nez p0, :cond_4

    .line 516
    :goto_3
    return-object v0

    .line 501
    :cond_4
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->ensureStrings()V

    .line 502
    const/4 v1, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_62

    :cond_f
    :goto_f
    packed-switch v1, :pswitch_data_7c

    goto :goto_3

    .line 504
    :pswitch_13
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sShare:Ljava/lang/String;

    goto :goto_3

    .line 502
    :sswitch_16
    const-string v2, "share"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x0

    goto :goto_f

    :sswitch_20
    const-string v2, "cellular"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x1

    goto :goto_f

    :sswitch_2a
    const-string v2, "bluetooth"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x2

    goto :goto_f

    :sswitch_34
    const-string v2, "hotspot"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x3

    goto :goto_f

    :sswitch_3e
    const-string v2, "vpn"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x4

    goto :goto_f

    :sswitch_48
    const-string v2, "nfc"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/4 v1, 0x5

    goto :goto_f

    .line 506
    :pswitch_52
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sCell:Ljava/lang/String;

    goto :goto_3

    .line 508
    :pswitch_55
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sBt:Ljava/lang/String;

    goto :goto_3

    .line 510
    :pswitch_58
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sHotspot:Ljava/lang/String;

    goto :goto_3

    .line 512
    :pswitch_5b
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sVpn:Ljava/lang/String;

    goto :goto_3

    .line 514
    :pswitch_5e
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->sNfc:Ljava/lang/String;

    goto :goto_3

    .line 502
    nop

    :sswitch_data_62
    .sparse-switch
        -0x36a22696 -> :sswitch_20
        0x1a9ab -> :sswitch_48
        0x1c8f4 -> :sswitch_3e
        0x6854fdf -> :sswitch_16
        0x418a9ecf -> :sswitch_34
        0x755ac2ae -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_13
        :pswitch_52
        :pswitch_55
        :pswitch_58
        :pswitch_5b
        :pswitch_5e
    .end packed-switch
.end method

.method private static textLevel(Ljava/lang/String;)I
    .registers 4

    .prologue
    const/4 v0, -0x1

    .line 248
    if-nez p0, :cond_4

    .line 266
    :cond_3
    :goto_3
    return v0

    .line 249
    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 251
    const-string v2, "\u043a\u043e\u043d\u0442\u0430\u043a\u0442"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "contact"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "contat"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "kontak"

    .line 252
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_32

    const-string v2, "\u062c\u0647\u0627\u062a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 253
    :cond_32
    const/4 v0, 0x1

    goto :goto_3

    .line 255
    :cond_34
    const-string v2, "\u043d\u0438\u043a\u0442\u043e"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "no one"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "nobody"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "\u0432\u044b\u043a\u043b"

    .line 256
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "off"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "nadie"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "ningu"

    .line 257
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "tidak ada"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "\u0644\u0627 \u0623\u062d\u062f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "desactiv"

    .line 258
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "desativ"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "mati"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "\u0625\u064a\u0642\u0627\u0641"

    .line 259
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9f

    .line 260
    :cond_9c
    const/4 v0, 0x0

    goto/16 :goto_3

    .line 262
    :cond_9f
    const-string v2, "\u0432\u0441\u0435"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_cf

    const-string v2, "every"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_cf

    const-string v2, "10"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_cf

    const-string v2, "todos"

    .line 263
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_cf

    const-string v2, "semua"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_cf

    const-string v2, "\u0627\u0644\u062c\u0645\u064a\u0639"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 264
    :cond_cf
    const/4 v0, 0x2

    goto/16 :goto_3
.end method

.method private static tileKey(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 229
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static toggleHotspot()V
    .registers 3

    .prologue
    .line 546
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    if-nez v0, :cond_1d

    const/4 v0, 0x1

    .line 547
    :goto_7
    if-eqz v0, :cond_1f

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v2, Ldev/flexy/controlcenter/ConnState;->hotspotAvailable:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    sget-object v1, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v1, :cond_1f

    .line 548
    :cond_19
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->hotspotByTile()V

    .line 576
    :goto_1c
    return-void

    .line 546
    :cond_1d
    const/4 v0, 0x0

    goto :goto_7

    .line 551
    :cond_1f
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$5;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_1c
.end method

.method static toggleNfc()V
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 759
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 760
    iget-boolean v3, v2, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    if-nez v3, :cond_17

    .line 761
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "android.settings.NFC_SETTINGS"

    aput-object v3, v2, v1

    const-string v1, "android.settings.WIRELESS_SETTINGS"

    aput-object v1, v2, v0

    invoke-static {v2}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    .line 786
    :cond_16
    :goto_16
    return-void

    .line 764
    :cond_17
    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->nfc:Z

    if-nez v2, :cond_29

    .line 765
    :goto_1b
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v1

    .line 766
    if-eqz v1, :cond_16

    .line 767
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$9;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_16

    :cond_29
    move v0, v1

    .line 764
    goto :goto_1b
.end method

.method static toggleQuickShare()V
    .registers 2

    .prologue
    .line 748
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/ConnState;->qsWant:I

    .line 749
    const-string v0, "com.samsung.android.app.sharelive"

    const-string v1, "com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Launch;->clickTile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "custom(com.samsung.android.app.sharelive/com.samsung.android.app.sharelive.presentation.quickpanel.DeviceVisibilityTileService)"

    .line 750
    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->click(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 751
    :cond_15
    const/4 v0, 0x3

    new-array v0, v0, [J

    fill-array-data v0, :array_24

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->refreshLater([J)V

    .line 755
    :goto_1e
    return-void

    .line 754
    :cond_1f
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareSettings()V

    goto :goto_1e

    .line 751
    nop

    :array_24
    .array-data 8
        0x12c
        0x3e8
        0x9c4
    .end array-data
.end method

.method static toggleVpn()V
    .registers 3

    .prologue
    .line 678
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-nez v0, :cond_12

    .line 679
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.settings.VPN_SETTINGS"

    aput-object v2, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnState;->openSettings([Ljava/lang/String;)V

    .line 706
    :goto_11
    return-void

    .line 682
    :cond_12
    invoke-static {}, Ldev/flexy/controlcenter/ConnState$$Lambda$8;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_11
.end method
