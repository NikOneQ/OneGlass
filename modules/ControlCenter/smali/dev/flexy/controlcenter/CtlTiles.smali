.class final Ldev/flexy/controlcenter/CtlTiles;
.super Ljava/lang/Object;
.source "CtlTiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/CtlTiles$Custom;
    }
.end annotation


# static fields
.field private static final BIND:Ljava/lang/String; = "android.permission.BIND_QUICK_SETTINGS_TILE"

.field private static final DEX_ONLY:Ljava/lang/String; = "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY"

.field private static final FACTORY:Ljava/lang/String; = "com.android.systemui.qs.tileimpl.QSFactoryImpl"

.field private static final HELD:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static final HOST:Ljava/lang/String; = "ControlCenter"

.field static final INTERPRETER:Ljava/lang/String; = "custom(com.samsung.android.app.interpreter/.interpretation.view.InterpreterQuickTileService)"

.field private static final LISTENING:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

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

.field private static final MADE:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final MADE_LOGGED:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MANAGER:Ljava/lang/String; = "com.android.systemui.qs.SecQSTileInstanceManager"

.field static final POWER_SAVING:Ljava/lang/String; = "custom(com.samsung.android.lool/com.samsung.android.sm.battery.ui.mode.BatteryModeTile)"

.field private static final QS_TILE:Ljava/lang/String; = "android.service.quicksettings.action.QS_TILE"

.field static final QUICK_NOTE:Ljava/lang/String; = "custom(com.samsung.android.app.notes/com.samsung.android.support.senl.nt.app.quicknote.QuickNoteTileService)"

.field private static final RELEASE_AFTER_MS:J = 0x493e0L

.field private static final RELEASE_UNUSED:Ljava/lang/Runnable;

.field static final SCREEN_RECORDER:Ljava/lang/String; = "custom(com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile)"

.field static final SOUND_SEARCH:Ljava/lang/String; = "custom(com.google.android.googlequicksearchbox/com.google.android.apps.search.soundsearch.quicksettings.SoundSearchTileService)"

.field static final STOCK:[Ljava/lang/String;

.field private static final STOCK_REPO:Ljava/lang/String; = "com.android.systemui.qs.panels.data.repository.StockTilesRepository"

.field private static final TILE_SPEC_COMPANION:Ljava/lang/String; = "com.android.systemui.qs.pipeline.shared.TileSpec$Companion"

.field private static volatile customs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ldev/flexy/controlcenter/CtlTiles$Custom;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile factory:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile manager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static scannedAt:J

.field private static scanning:Z

.field private static shown:Z

.field private static specCreate:Ljava/lang/reflect/Method;

.field private static specCreateMissing:Z

.field private static volatile stockRepo:Ljava/lang/ref/WeakReference;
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
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 78
    const/16 v0, 0x1b

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Wifi"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Bluetooth"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "SoundMode"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "RotationLock"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "AirplaneMode"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Flashlight"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "MobileData"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Hotspot"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Location"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "BlueLightFilter"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "UiModeNight"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Dnd"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "CameraToggle"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "MicrophoneToggle"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "WorkMode"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Sync"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "ScreenCapture"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "ReduceBrightColors"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "HighContrastFont"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "ColorInversion"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "ColorLens"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "ColorCorrection"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "ColorAdjustment"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "HearingAidSupport"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "ScreenPrivacy"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "DeviceControl"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "MediaOutput"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->STOCK:[Ljava/lang/String;

    .line 97
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->manager:Ljava/lang/ref/WeakReference;

    .line 98
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->factory:Ljava/lang/ref/WeakReference;

    .line 99
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->stockRepo:Ljava/lang/ref/WeakReference;

    .line 101
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    .line 107
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->MADE:Ljava/util/LinkedHashMap;

    .line 109
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->MADE_LOGGED:Ljava/util/HashSet;

    .line 116
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    .line 138
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->customs:Ljava/util/Map;

    .line 482
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles$$Lambda$4;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->RELEASE_UNUSED:Ljava/lang/Runnable;

    .line 775
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->LOGGED:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    return-void
.end method

.method static available(Ljava/lang/Object;)Z
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 422
    if-eqz p0, :cond_14

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v2, "isAvailable"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0
.end method

.method static cached(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 409
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    move-object v0, v1

    .line 417
    :cond_a
    :goto_a
    return-object v0

    .line 410
    :cond_b
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->MADE:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 411
    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 412
    :goto_19
    if-nez v0, :cond_1f

    move-object v0, v1

    goto :goto_a

    :cond_1d
    move-object v0, v1

    .line 411
    goto :goto_19

    .line 413
    :cond_1f
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isDestroyed"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 414
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->MADE:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 415
    goto :goto_a
.end method

.method static click(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 500
    :try_start_2
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_16

    move v2, v1

    .line 501
    :goto_9
    invoke-static {p0}, Ldev/flexy/controlcenter/CtlTiles;->request(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 502
    if-eqz v3, :cond_15

    invoke-static {v3}, Ldev/flexy/controlcenter/CtlTiles;->available(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_18

    .line 515
    :cond_15
    :goto_15
    return v0

    :cond_16
    move v2, v0

    .line 500
    goto :goto_9

    .line 504
    :cond_18
    if-eqz v2, :cond_20

    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tileState(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_15

    .line 505
    :cond_20
    sget-object v2, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    sget-object v2, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-static {p0, v3}, Ldev/flexy/controlcenter/CtlTiles;->listen(Ljava/lang/String;Ljava/lang/Object;)V

    .line 508
    :cond_33
    const-string v2, "refreshState"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v2, v4}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    invoke-static {v3}, Ldev/flexy/controlcenter/TileDirect;->clickObject(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    move v0, v1

    goto :goto_15

    .line 510
    :cond_43
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->clickTile(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    move v0, v1

    goto :goto_15

    .line 511
    :cond_4b
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "click"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5e} :catch_60

    move v0, v1

    .line 512
    goto :goto_15

    .line 513
    :catch_60
    move-exception v1

    .line 514
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ctl: click "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15
.end method

.method private static comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 14

    .prologue
    .line 725
    new-instance v0, Ldev/flexy/controlcenter/EditTiles$Kind;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/EditTiles$Kind;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditTiles;->kindComponent(Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Kind;)V

    .line 727
    return-void
.end method

.method private static comp2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 16

    .prologue
    .line 732
    new-instance v0, Ldev/flexy/controlcenter/EditTiles$Kind;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move-object v8, p6

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/EditTiles$Kind;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditTiles;->kindComponent(Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Kind;)V

    .line 734
    return-void
.end method

.method static custom(Ljava/lang/String;)Ldev/flexy/controlcenter/CtlTiles$Custom;
    .registers 2

    .prologue
    .line 258
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->customs:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CtlTiles$Custom;

    return-object v0
.end method

.method static customSpecs()Ljava/util/List;
    .registers 2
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
    .line 252
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->maybeScan()V

    .line 253
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->customs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static factory()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 175
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->factory:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 176
    if-eqz v0, :cond_9

    :goto_8
    return-object v0

    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->manager()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mQsFactory"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_8
.end method

.method static guessSection(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 749
    if-nez p0, :cond_6

    const-string v0, "\u0414\u0440\u0443\u0433\u0438\u0435"

    .line 772
    :goto_5
    return-object v0

    .line 750
    :cond_6
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 751
    const-string v1, "color"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "contrast"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "hearing"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "access"

    .line 752
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "magnif"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3c

    const-string v1, "onehand"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_41

    .line 753
    :cond_3c
    sget-object v0, Ldev/flexy/controlcenter/CtlText;->SEC_ACCESSIBILITY:[Ljava/lang/String;

    aget-object v0, v0, v2

    goto :goto_5

    .line 755
    :cond_41
    const-string v1, "privacy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_71

    const-string v1, "toggle"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_71

    const-string v1, "secur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_71

    const-string v1, "lock"

    .line 756
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_71

    const-string v1, "knox"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_71

    const-string v1, "work"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 757
    :cond_71
    sget-object v0, Ldev/flexy/controlcenter/CtlText;->SEC_SECURITY:[Ljava/lang/String;

    aget-object v0, v0, v2

    goto :goto_5

    .line 759
    :cond_76
    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "bluetooth"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "net"

    .line 760
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "cast"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "nfc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "hotspot"

    .line 761
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b6

    const-string v1, "airplane"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_ba

    .line 762
    :cond_b6
    const-string v0, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    goto/16 :goto_5

    .line 764
    :cond_ba
    const-string v1, "sound"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d2

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d2

    const-string v1, "media"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d6

    .line 765
    :cond_d2
    const-string v0, "\u0417\u0432\u0443\u043a"

    goto/16 :goto_5

    .line 767
    :cond_d6
    const-string v1, "display"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_106

    const-string v1, "night"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_106

    const-string v1, "bright"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_106

    const-string v1, "font"

    .line 768
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_106

    const-string v1, "screen"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_106

    const-string v1, "dream"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10a

    .line 769
    :cond_106
    const-string v0, "\u042d\u043a\u0440\u0430\u043d"

    goto/16 :goto_5

    .line 771
    :cond_10a
    const-string v1, "dnd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_11a

    const-string v1, "mode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11e

    :cond_11a
    const-string v0, "\u0420\u0435\u0436\u0438\u043c\u044b"

    goto/16 :goto_5

    .line 772
    :cond_11e
    const-string v0, "\u0414\u0440\u0443\u0433\u0438\u0435"

    goto/16 :goto_5
.end method

.method static held()Ljava/util/List;
    .registers 2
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
    .line 427
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method static hidden(Ljava/lang/String;)Z
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 285
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->host()Ljava/lang/Object;

    move-result-object v3

    .line 286
    if-nez v3, :cond_9

    .line 305
    :cond_8
    :goto_8
    return v0

    .line 288
    :cond_9
    :try_start_9
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "isUnsupportedTile"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    move v0, v1

    goto :goto_8

    .line 289
    :cond_1f
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "shouldBeHiddenByKnox"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    move v0, v1

    goto :goto_8

    .line 291
    :cond_35
    const-string v2, "custom("

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 292
    const-string v2, "isBarTile"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-static {v3, v2, v4}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 293
    if-nez v2, :cond_65

    .line 295
    invoke-static {p0}, Ldev/flexy/controlcenter/CtlTiles;->tileSpec(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 296
    const-string v5, "interactor"

    invoke-static {v3, v5}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 297
    if-eqz v4, :cond_65

    if-eqz v5, :cond_65

    const-string v2, "isBarTile"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    invoke-static {v5, v2, v6}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 299
    :cond_65
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6f

    move v0, v1

    goto :goto_8

    .line 300
    :cond_6f
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v4, "isAvailableCustomTile"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p0, v5, v6

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_80} :catch_85

    move-result v2

    if-eqz v2, :cond_8

    move v0, v1

    goto :goto_8

    .line 302
    :catch_85
    move-exception v1

    .line 303
    const-string v2, "ctl: host filters"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_8
.end method

.method private static hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;I)V
    .registers 6

    .prologue
    .line 156
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ctl: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Ldev/flexy/controlcenter/CtlTiles$$Lambda$1;->lambdaFactory$(I)Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_23} :catch_24

    .line 166
    :goto_23
    return-void

    .line 163
    :catch_24
    move-exception v0

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ctl: no "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_23
.end method

.method private static host()Ljava/lang/Object;
    .registers 3

    .prologue
    .line 181
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->manager()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mQSHost"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 182
    if-nez v0, :cond_16

    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->factory()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mQsHostLazy"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 183
    :cond_16
    if-eqz v0, :cond_22

    const-string v1, "get"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_21
    return-object v0

    :cond_22
    const/4 v0, 0x0

    goto :goto_21
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 3

    .prologue
    .line 149
    const-string v0, "com.android.systemui.qs.SecQSTileInstanceManager"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CtlTiles;->hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;I)V

    .line 150
    const-string v0, "com.android.systemui.qs.tileimpl.QSFactoryImpl"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CtlTiles;->hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;I)V

    .line 151
    const-string v0, "com.android.systemui.qs.panels.data.repository.StockTilesRepository"

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CtlTiles;->hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;I)V

    .line 152
    return-void
.end method

.method static installed(Ljava/lang/String;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 266
    if-nez p0, :cond_5

    .line 276
    :cond_4
    :goto_4
    return v1

    .line 267
    :cond_5
    const-string v2, "custom("

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f

    move v1, v0

    goto :goto_4

    .line 268
    :cond_f
    sget-object v2, Ldev/flexy/controlcenter/CtlTiles;->customs:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    move v1, v0

    goto :goto_4

    .line 269
    :cond_19
    sget-wide v2, Ldev/flexy/controlcenter/CtlTiles;->scannedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_4

    .line 270
    invoke-static {p0}, Ldev/flexy/controlcenter/EditTiles;->componentOf(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    .line 272
    :try_start_25
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v3

    .line 273
    if-eqz v2, :cond_3a

    if-eqz v3, :cond_3a

    .line 274
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_35} :catch_3c

    move-result-object v2

    if-eqz v2, :cond_3a

    :goto_38
    move v1, v0

    .line 273
    goto :goto_4

    :cond_3a
    move v0, v1

    .line 274
    goto :goto_38

    .line 275
    :catch_3c
    move-exception v0

    goto :goto_4
.end method

.method static synthetic lambda$hookCtor$0(ILde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 158
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 159
    if-nez p0, :cond_c

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->manager:Ljava/lang/ref/WeakReference;

    .line 162
    :goto_b
    return-void

    .line 160
    :cond_c
    const/4 v1, 0x1

    if-ne p0, v1, :cond_12

    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->factory:Ljava/lang/ref/WeakReference;

    goto :goto_b

    .line 161
    :cond_12
    sput-object v0, Ldev/flexy/controlcenter/CtlTiles;->stockRepo:Ljava/lang/ref/WeakReference;

    goto :goto_b
.end method

.method static synthetic lambda$scan$1(Ljava/util/Map;)V
    .registers 3

    .prologue
    .line 355
    sput-object p0, Ldev/flexy/controlcenter/CtlTiles;->customs:Ljava/util/Map;

    .line 356
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/CtlTiles;->scannedAt:J

    .line 357
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/CtlTiles;->scanning:Z

    .line 359
    return-void
.end method

.method static synthetic lambda$scan$2()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 321
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 323
    :try_start_6
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 324
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 325
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.service.quicksettings.action.QS_TILE"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x80

    invoke-virtual {v4, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 327
    if-eqz v0, :cond_99

    .line 328
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_21
    :goto_21
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_99

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_2d} :catch_93

    .line 330
    :try_start_2d
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 331
    if-eqz v0, :cond_21

    const-string v2, "android.permission.BIND_QUICK_SETTINGS_TILE"

    iget-object v6, v0, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-virtual {v0}, Landroid/content/pm/ServiceInfo;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 334
    iget-object v2, v0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 335
    if-eqz v2, :cond_4e

    const-string v6, "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY"

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_21

    .line 336
    :cond_4e
    new-instance v6, Landroid/content/ComponentName;

    iget-object v2, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v7, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v6, v2, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "custom("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, ")"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 338
    invoke-virtual {v0, v4}, Landroid/content/pm/ServiceInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_77} :catch_8c

    move-result-object v8

    .line 341
    :try_start_78
    invoke-virtual {v0, v4}, Landroid/content/pm/ServiceInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    :try_end_7b
    .catch Ljava/lang/Throwable; {:try_start_78 .. :try_end_7b} :catch_a5

    move-result-object v0

    move-object v2, v0

    .line 344
    :goto_7d
    :try_start_7d
    new-instance v9, Ldev/flexy/controlcenter/CtlTiles$Custom;

    .line 345
    if-eqz v8, :cond_a8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_85
    invoke-direct {v9, v7, v6, v0, v2}, Ldev/flexy/controlcenter/CtlTiles$Custom;-><init>(Ljava/lang/String;Landroid/content/ComponentName;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 344
    invoke-interface {v3, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8b
    .catch Ljava/lang/Throwable; {:try_start_7d .. :try_end_8b} :catch_8c

    goto :goto_21

    .line 346
    :catch_8c
    move-exception v0

    .line 347
    :try_start_8d
    const-string v2, "ctl: tile service"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_92
    .catch Ljava/lang/Throwable; {:try_start_8d .. :try_end_92} :catch_93

    goto :goto_21

    .line 351
    :catch_93
    move-exception v0

    .line 352
    const-string v1, "ctl: tile services"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 354
    :cond_99
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v3}, Ldev/flexy/controlcenter/CtlTiles$$Lambda$3;->lambdaFactory$(Ljava/util/Map;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 360
    return-void

    .line 342
    :catch_a5
    move-exception v0

    move-object v2, v1

    goto :goto_7d

    :cond_a8
    move-object v0, v1

    .line 345
    goto :goto_85
.end method

.method static synthetic lambda$static$3()V
    .registers 3

    .prologue
    .line 484
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/CtlTiles;->shown:Z

    if-eqz v0, :cond_5

    .line 491
    :cond_4
    :goto_4
    return-void

    .line 485
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 486
    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->attached(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-static {v0}, Ldev/flexy/controlcenter/FocusRoutines;->holds(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->release(Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2f} :catch_30

    goto :goto_14

    .line 488
    :catch_30
    move-exception v0

    .line 489
    const-string v1, "ctl: release"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method private static listen(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 9

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 443
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 444
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_14

    .line 448
    :goto_13
    return-void

    .line 445
    :cond_14
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2f

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "setListening"

    new-array v2, v6, [Ljava/lang/Object;

    const-string v3, "ControlCenter"

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    :cond_2f
    const-string v0, "setListening"

    new-array v1, v6, [Ljava/lang/Object;

    const-string v2, "ControlCenter"

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v2, v1, v5

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13
.end method

.method private static manager()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 171
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static maybeScan()V
    .registers 6

    .prologue
    .line 310
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 311
    sget-boolean v2, Ldev/flexy/controlcenter/CtlTiles;->scanning:Z

    if-nez v2, :cond_1a

    sget-wide v2, Ldev/flexy/controlcenter/CtlTiles;->scannedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1b

    sget-wide v2, Ldev/flexy/controlcenter/CtlTiles;->scannedAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-gez v0, :cond_1b

    .line 313
    :cond_1a
    :goto_1a
    return-void

    .line 312
    :cond_1b
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->scan()V

    goto :goto_1a
.end method

.method static onShown(Z)V
    .registers 8

    .prologue
    .line 456
    :try_start_0
    sput-boolean p0, Ldev/flexy/controlcenter/CtlTiles;->shown:Z

    .line 457
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 458
    if-eqz v1, :cond_d

    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->RELEASE_UNUSED:Ljava/lang/Runnable;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 459
    :cond_d
    if-eqz p0, :cond_41

    .line 460
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 461
    invoke-static {v0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 462
    if-nez v1, :cond_34

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlTiles;->cached(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 463
    :cond_34
    if-eqz v1, :cond_1e

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CtlTiles;->listen(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_39} :catch_3a

    goto :goto_1e

    .line 476
    :catch_3a
    move-exception v0

    .line 477
    const-string v1, "ctl: listening"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 479
    :cond_40
    :goto_40
    return-void

    .line 466
    :cond_41
    :try_start_41
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4b
    :goto_4b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 467
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 468
    if-eqz v0, :cond_4b

    const-string v3, "setListening"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "ControlCenter"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v6, v4, v5

    invoke-static {v0, v3, v4}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4b

    .line 470
    :cond_76
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 474
    if-eqz v1, :cond_40

    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_40

    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->RELEASE_UNUSED:Ljava/lang/Runnable;

    const-wide/32 v2, 0x493e0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_8d} :catch_3a

    goto :goto_40
.end method

.method private static once(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 778
    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->LOGGED:Ljava/util/Set;

    monitor-enter v1

    .line 779
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 783
    :goto_c
    return-void

    .line 780
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_14

    .line 781
    if-eqz p1, :cond_17

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 780
    :catchall_14
    move-exception v0

    :try_start_15
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v0

    .line 782
    :cond_17
    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_c
.end method

.method private static pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 12

    .prologue
    const/4 v4, 0x0

    .line 737
    new-instance v0, Ldev/flexy/controlcenter/EditTiles$Kind;

    const v3, -0xff7701

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v5, v4

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/EditTiles$Kind;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditTiles;->kindPackage(Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Kind;)V

    .line 739
    return-void
.end method

.method static release(Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 432
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 433
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->MADE:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->LISTENING:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 435
    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 436
    :goto_1c
    if-eqz v0, :cond_2d

    const-string v2, "setListening"

    new-array v3, v7, [Ljava/lang/Object;

    const-string v4, "ControlCenter"

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v4, v3, v6

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    :cond_2d
    if-nez v1, :cond_32

    .line 440
    :cond_2f
    :goto_2f
    return-void

    .line 435
    :cond_30
    const/4 v0, 0x0

    goto :goto_1c

    .line 438
    :cond_32
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 439
    if-eqz v0, :cond_2f

    const-string v2, "releaseTileUsing"

    new-array v3, v7, [Ljava/lang/Object;

    const-string v4, "ControlCenter"

    aput-object v4, v3, v5

    aput-object v1, v3, v6

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2f
.end method

.method static request(Ljava/lang/String;)Ljava/lang/Object;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 375
    invoke-static {p0}, Ldev/flexy/controlcenter/Sys;->tile(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 376
    if-eqz v0, :cond_8

    .line 401
    :cond_7
    :goto_7
    return-object v0

    .line 377
    :cond_8
    invoke-static {p0}, Ldev/flexy/controlcenter/CtlTiles;->cached(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 378
    if-nez v0, :cond_7

    .line 379
    invoke-static {p0}, Ldev/flexy/controlcenter/CtlTiles;->installed(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    move-object v0, v1

    goto :goto_7

    .line 380
    :cond_16
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->manager()Ljava/lang/Object;

    move-result-object v3

    .line 381
    if-nez v3, :cond_23

    .line 382
    const-string v0, "ctl: no SecQSTileInstanceManager"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 383
    goto :goto_7

    .line 385
    :cond_23
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 386
    if-nez v0, :cond_79

    invoke-static {p0}, Ldev/flexy/controlcenter/CtlTiles;->tileSpec(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    .line 387
    :goto_30
    if-nez v2, :cond_34

    move-object v0, v1

    goto :goto_7

    .line 389
    :cond_34
    :try_start_34
    const-string v0, "requestTileUsing"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "ControlCenter"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object v2, v4, v5

    invoke-static {v3, v0, v4}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_44
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_44} :catch_49

    move-result-object v0

    .line 394
    :goto_45
    if-nez v0, :cond_62

    move-object v0, v1

    goto :goto_7

    .line 390
    :catch_49
    move-exception v0

    .line 391
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ctl: requestTileUsing "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 392
    goto :goto_45

    .line 395
    :cond_62
    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->HELD:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->MADE:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    sget-boolean v1, Ldev/flexy/controlcenter/CtlTiles;->shown:Z

    if-eqz v1, :cond_7

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CtlTiles;->listen(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_7

    :cond_79
    move-object v2, v0

    goto :goto_30
.end method

.method static samsungApp(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 743
    if-eqz p0, :cond_24

    const-string v0, "com.samsung."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "com.sec."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "com.android."

    .line 744
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "android"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    :cond_22
    const/4 v0, 0x1

    .line 743
    :goto_23
    return v0

    .line 744
    :cond_24
    const/4 v0, 0x0

    goto :goto_23
.end method

.method static scan()V
    .registers 2

    .prologue
    .line 318
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/CtlTiles;->scanning:Z

    if-eqz v0, :cond_5

    .line 365
    :goto_4
    return-void

    .line 319
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/CtlTiles;->scanning:Z

    .line 320
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_4

    .line 361
    :catch_14
    move-exception v0

    .line 362
    const/4 v1, 0x0

    sput-boolean v1, Ldev/flexy/controlcenter/CtlTiles;->scanning:Z

    .line 363
    const-string v1, "ctl: scan"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method static stockSpecs()Ljava/util/List;
    .registers 5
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
    const/4 v0, 0x0

    .line 228
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 229
    sget-object v2, Ldev/flexy/controlcenter/CtlTiles;->STOCK:[Ljava/lang/String;

    array-length v3, v2

    :goto_9
    if-ge v0, v3, :cond_13

    aget-object v4, v2, v0

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 231
    :cond_13
    :try_start_13
    sget-object v0, Ldev/flexy/controlcenter/CtlTiles;->stockRepo:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v2, "stockTiles"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 232
    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_4c

    .line 233
    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_29
    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 234
    const-string v3, "getSpec"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Ldev/flexy/controlcenter/Sys;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 235
    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_29

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_45} :catch_46

    goto :goto_29

    .line 238
    :catch_46
    move-exception v0

    .line 239
    const-string v2, "ctl: stock tiles"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 241
    :cond_4c
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->tileMap()Ljava/util/Set;

    move-result-object v2

    .line 242
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 243
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_59
    :goto_59
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 244
    const-string v4, "custom("

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_59

    .line 245
    if-eqz v2, :cond_75

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_59

    :cond_75
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 247
    :cond_79
    return-object v3
.end method

.method static table()V
    .registers 24

    .prologue
    .line 526
    const-string v4, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    .line 527
    const-string v15, "\u042d\u043a\u0440\u0430\u043d"

    .line 528
    const-string v16, "\u0417\u0432\u0443\u043a"

    .line 529
    const-string v17, "\u041a\u0430\u043c\u0435\u0440\u0430"

    .line 530
    const-string v18, "\u0427\u0430\u0441\u044b"

    .line 531
    const-string v19, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    .line 532
    const-string v20, "\u0420\u0435\u0436\u0438\u043c\u044b"

    .line 533
    sget-object v1, Ldev/flexy/controlcenter/CtlText;->SEC_ACCESSIBILITY:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v21, v1, v2

    .line 534
    sget-object v1, Ldev/flexy/controlcenter/CtlText;->SEC_SECURITY:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v22, v1, v2

    .line 535
    sget-object v1, Ldev/flexy/controlcenter/CtlText;->SEC_SAMSUNG:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v23, v1, v2

    .line 536
    const v5, -0xff7701

    .line 539
    const-string v1, "WifiTile"

    const-string v2, "wifi.slash"

    const-string v3, "wifi"

    const/4 v6, 0x0

    const-string v7, "android.settings.WIFI_SETTINGS"

    const/4 v8, 0x1

    sget-object v9, Ldev/flexy/controlcenter/CtlText;->T_WIFI:[Ljava/lang/String;

    invoke-static/range {v1 .. v9}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 541
    const-string v2, "SBluetoothTile"

    const-string v3, "bluetooth"

    const/4 v6, 0x0

    const-string v7, "android.settings.BLUETOOTH_SETTINGS"

    const/4 v8, 0x1

    sget-object v9, Ldev/flexy/controlcenter/CtlText;->T_BLUETOOTH:[Ljava/lang/String;

    invoke-static/range {v2 .. v9}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 543
    const-string v2, "BluetoothTile"

    const-string v3, "bluetooth"

    const/4 v6, 0x0

    const-string v7, "android.settings.BLUETOOTH_SETTINGS"

    const/4 v8, 0x1

    sget-object v9, Ldev/flexy/controlcenter/CtlText;->T_BLUETOOTH:[Ljava/lang/String;

    invoke-static/range {v2 .. v9}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 545
    const-string v6, "MobileDataTile"

    const-string v7, "cellular"

    const v9, -0xcb38a7

    const/4 v10, 0x0

    const-string v11, "android.settings.DATA_USAGE_SETTINGS"

    const/4 v12, 0x1

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_MOBILE_DATA:[Ljava/lang/String;

    move-object v8, v4

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 547
    const-string v6, "AirplaneModeTile"

    const-string v7, "airplane"

    const v9, -0x167c3

    const/4 v10, 0x0

    const-string v11, "android.settings.AIRPLANE_MODE_SETTINGS"

    const/4 v12, 0x1

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_AIRPLANE:[Ljava/lang/String;

    move-object v8, v4

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 549
    const-string v6, "HotspotTile"

    const-string v7, "hotspot.off"

    const-string v8, "hotspot"

    const v10, -0xcb38a7

    const/4 v11, 0x0

    const-string v12, "android.settings.WIFI_AP_SETTINGS"

    const/4 v13, 0x1

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_HOTSPOT:[Ljava/lang/String;

    move-object v9, v4

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 551
    const-string v2, "NfcTile"

    const-string v3, "nfc"

    const/4 v6, 0x0

    const-string v7, "android.settings.NFC_SETTINGS"

    const/4 v8, 0x1

    sget-object v9, Ldev/flexy/controlcenter/CtlText;->T_NFC:[Ljava/lang/String;

    invoke-static/range {v2 .. v9}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 553
    const-string v6, "DataSaverTile"

    const/4 v7, 0x0

    const v9, -0x167c3

    const/4 v10, 0x0

    const-string v11, "android.settings.DATA_SAVER_SETTINGS"

    const/4 v12, 0x1

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_DATA_SAVER:[Ljava/lang/String;

    move-object v8, v4

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 555
    const-string v2, "CastTile"

    const-string v3, "cast"

    const/4 v6, 0x0

    const-string v7, "android.settings.CAST_SETTINGS"

    const/4 v8, 0x0

    sget-object v9, Ldev/flexy/controlcenter/CtlText;->T_CAST:[Ljava/lang/String;

    invoke-static/range {v2 .. v9}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 557
    const-string v6, "BlueLightFilterTile"

    const-string v7, "nightshift"

    const v9, -0x167c3

    const/4 v10, 0x0

    const-string v11, "android.settings.DISPLAY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_EYE_COMFORT:[Ljava/lang/String;

    move-object v8, v15

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 559
    const-string v6, "NightDisplayTile"

    const-string v7, "nightshift"

    const v9, -0x167c3

    const/4 v10, 0x0

    const-string v11, "android.settings.NIGHT_DISPLAY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_NIGHT_LIGHT:[Ljava/lang/String;

    move-object v8, v15

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 561
    const-string v6, "UiModeNightTile"

    const-string v7, "darkmode"

    const-string v8, "darkmode.on"

    const/high16 v10, -0x1000000

    const-string v11, "darkmode"

    const-string v12, "android.settings.DISPLAY_SETTINGS"

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_DARK_MODE:[Ljava/lang/String;

    move-object v9, v15

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 563
    const-string v6, "FontScalingTile"

    const-string v7, "textsize"

    const-string v10, "textsize"

    const-string v11, "android.settings.DISPLAY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_FONT_SIZE:[Ljava/lang/String;

    move-object v8, v15

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 566
    const-string v6, "SRotationLockTile"

    const-string v7, "rotation.locked"

    const-string v8, "rotation"

    const v10, -0xc7c4

    const-string v11, "rotation"

    const-string v12, "android.settings.DISPLAY_SETTINGS"

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_ROTATION:[Ljava/lang/String;

    move-object v9, v15

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 569
    const-string v6, "SoundModeTile"

    const-string v7, "bell.slash"

    const-string v8, "bell"

    const v10, -0xc7c4

    const/4 v11, 0x0

    const-string v12, "android.settings.SOUND_SETTINGS"

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_SOUND_MODE:[Ljava/lang/String;

    move-object/from16 v9, v16

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 571
    const-string v6, "MediaOutputTile"

    const-string v7, "airplay.audio"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_MEDIA_OUTPUT:[Ljava/lang/String;

    move-object/from16 v8, v16

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 573
    const-string v6, "HearingDevicesTile"

    const-string v7, "hearing"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_HEARING:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 575
    const-string v6, "HearingAidSupportTile"

    const-string v7, "hearing"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_HEARING:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 577
    const-string v6, "ColorInversionTile"

    const-string v7, "accessibility"

    const/4 v10, 0x0

    const-string v11, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_INVERSION:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 579
    const-string v6, "ColorCorrectionTile"

    const-string v7, "accessibility"

    const/4 v10, 0x0

    const-string v11, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_CORRECTION:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 581
    const-string v6, "ColorAdjustmentTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const-string v11, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_ADJUSTMENT:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 583
    const-string v6, "HighContrastFontTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const-string v11, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_CONTRAST:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 585
    const-string v6, "ColorLensTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const-string v11, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_LENS:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 587
    const-string v6, "ReduceBrightColorsTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const-string v11, "android.settings.ACCESSIBILITY_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_EXTRA_DIM:[Ljava/lang/String;

    move-object/from16 v8, v21

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 589
    const-string v6, "ScreenRecordTile"

    const-string v7, "record"

    const-string v8, "record.on"

    const v10, -0xc7c4

    const-string v11, "screenrecord"

    const/4 v12, 0x0

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->SCREEN_RECORDING:[Ljava/lang/String;

    move-object/from16 v9, v17

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 591
    const-string v6, "QRCodeScannerTile"

    const-string v7, "qrcode"

    const-string v10, "scanner"

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_QR:[Ljava/lang/String;

    move-object/from16 v8, v17

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 593
    const-string v6, "ScreenCaptureTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_SCREENSHOT:[Ljava/lang/String;

    move-object/from16 v8, v17

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 596
    const-string v6, "CameraToggleTile"

    const-string v7, "camera.off"

    const-string v8, "camera"

    const v10, -0xcb38a7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_CAMERA_ACCESS:[Ljava/lang/String;

    move-object/from16 v9, v22

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 598
    const-string v6, "MicrophoneToggleTile"

    const-string v7, "mic.slash"

    const-string v8, "mic"

    const v10, -0xcb38a7

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_MIC_ACCESS:[Ljava/lang/String;

    move-object/from16 v9, v22

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 600
    const-string v6, "SWorkModeTile"

    const-string v7, "work"

    const v9, -0xff3c30

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_WORK:[Ljava/lang/String;

    move-object/from16 v8, v22

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 602
    const-string v6, "ScreenPrivacyTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_PRIVACY:[Ljava/lang/String;

    move-object/from16 v8, v22

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 604
    const-string v6, "LocationTile"

    const-string v7, "location.slash"

    const-string v8, "location"

    const/4 v11, 0x0

    const-string v12, "android.settings.LOCATION_SOURCE_SETTINGS"

    const/4 v13, 0x1

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_LOCATION:[Ljava/lang/String;

    move-object/from16 v9, v22

    move v10, v5

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 606
    const-string v6, "AlarmTile"

    const-string v7, "alarm"

    const/16 v9, -0x60f6

    const-string v10, "alarm"

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->ALARM:[Ljava/lang/String;

    move-object/from16 v8, v18

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 608
    const-string v6, "FlashlightTile"

    const-string v7, "flashlight"

    const-string v8, "flashlight.on"

    const-string v11, "flashlight"

    const/4 v12, 0x0

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_FLASHLIGHT:[Ljava/lang/String;

    move-object/from16 v9, v19

    move v10, v5

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 611
    const-string v6, "FlashlightTileWithLevel"

    const-string v7, "flashlight"

    const-string v8, "flashlight.on"

    const-string v11, "flashlight"

    const/4 v12, 0x0

    const/4 v13, 0x0

    sget-object v14, Ldev/flexy/controlcenter/CtlText;->T_FLASHLIGHT:[Ljava/lang/String;

    move-object/from16 v9, v19

    move v10, v5

    invoke-static/range {v6 .. v14}, Ldev/flexy/controlcenter/EditTiles;->kind2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 613
    const-string v6, "BatterySaverTile"

    const-string v7, "lowpower"

    const/16 v9, -0x3400

    const-string v10, "lowpower"

    const-string v11, "android.settings.BATTERY_SAVER_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->LOW_POWER:[Ljava/lang/String;

    move-object/from16 v8, v19

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 615
    const-string v6, "NotesTile"

    const-string v7, "quicknote"

    const/16 v9, -0x3400

    const-string v10, "quicknote"

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_NOTES:[Ljava/lang/String;

    move-object/from16 v8, v19

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 617
    const-string v6, "SecDeviceControlsTile"

    const-string v7, "home"

    const v9, -0x167c3

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_DEVICES:[Ljava/lang/String;

    move-object/from16 v8, v19

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 619
    const-string v6, "SyncTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const-string v11, "android.settings.SYNC_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_SYNC:[Ljava/lang/String;

    move-object/from16 v8, v19

    move v9, v5

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 621
    const-string v6, "DndTile"

    const-string v7, "moon"

    const v9, -0xa4b00b

    const/4 v10, 0x0

    const-string v11, "android.settings.ZEN_MODE_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_DND:[Ljava/lang/String;

    move-object/from16 v8, v20

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 623
    const-string v6, "ModesDndTile"

    const-string v7, "moon"

    const v9, -0xa4b00b

    const/4 v10, 0x0

    const-string v11, "android.settings.ZEN_MODE_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_DND:[Ljava/lang/String;

    move-object/from16 v8, v20

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 625
    const-string v6, "ModesTile"

    const-string v7, "focus"

    const v9, -0xa4b00b

    const/4 v10, 0x0

    const-string v11, "android.settings.ZEN_MODE_SETTINGS"

    const/4 v12, 0x0

    sget-object v13, Ldev/flexy/controlcenter/CtlText;->T_MODES:[Ljava/lang/String;

    move-object/from16 v8, v20

    invoke-static/range {v6 .. v13}, Ldev/flexy/controlcenter/EditTiles;->kind(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z[Ljava/lang/String;)V

    .line 628
    const/16 v1, 0x28

    new-array v2, v1, [[Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Wifi"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "WifiTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Bluetooth"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "SBluetoothTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "MobileData"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "MobileDataTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x3

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "AirplaneMode"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "AirplaneModeTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x4

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Hotspot"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "HotspotTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x5

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "nfc"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "NfcTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x6

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "saver"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "DataSaverTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/4 v1, 0x7

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "cast"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "CastTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x8

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "BlueLightFilter"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "BlueLightFilterTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x9

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "night"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "NightDisplayTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0xa

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "UiModeNight"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "UiModeNightTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0xb

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "font_scaling"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "FontScalingTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0xc

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "RotationLock"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "SRotationLockTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0xd

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "SoundMode"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "SoundModeTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0xe

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "MediaOutput"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "MediaOutputTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0xf

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "hearing_devices"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "HearingDevicesTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x10

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "HearingAidSupport"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "HearingAidSupportTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x11

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ColorInversion"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ColorInversionTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x12

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ColorCorrection"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ColorCorrectionTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x13

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ColorAdjustment"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ColorAdjustmentTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x14

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "HighContrastFont"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "HighContrastFontTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x15

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ColorLens"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ColorLensTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x16

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ReduceBrightColors"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ReduceBrightColorsTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x17

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "screenrecord"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ScreenRecordTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x18

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "qr_code_scanner"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "QRCodeScannerTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x19

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ScreenCapture"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ScreenCaptureTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x1a

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "CameraToggle"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "CameraToggleTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x1b

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "MicrophoneToggle"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "MicrophoneToggleTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x1c

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "WorkMode"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "SWorkModeTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x1d

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "ScreenPrivacy"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ScreenPrivacyTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x1e

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Location"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "LocationTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x1f

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "alarm"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "AlarmTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x20

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Flashlight"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "FlashlightTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x21

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "battery"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "BatterySaverTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x22

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "notes"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "NotesTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x23

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "DeviceControl"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "SecDeviceControlsTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x24

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Sync"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "SyncTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x25

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "Dnd"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "DndTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x26

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "dnd"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "DndTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    const/16 v1, 0x27

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "modes_dnd"

    aput-object v7, v3, v6

    const/4 v6, 0x1

    const-string v7, "ModesDndTile"

    aput-object v7, v3, v6

    aput-object v3, v2, v1

    .line 652
    array-length v3, v2

    const/4 v1, 0x0

    :goto_57b
    if-ge v1, v3, :cond_58b

    aget-object v6, v2, v1

    const/4 v7, 0x0

    aget-object v7, v6, v7

    const/4 v8, 0x1

    aget-object v6, v6, v8

    invoke-static {v7, v6}, Ldev/flexy/controlcenter/EditTiles;->specClass(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_57b

    .line 654
    :cond_58b
    const-string v6, "com.samsung.android.app.smartcapture/com.samsung.android.app.screenrecorder.view.RecordScreenTile"

    const-string v7, "record"

    const-string v8, "record.on"

    const v10, -0xc7c4

    const-string v11, "screenrecord"

    sget-object v12, Ldev/flexy/controlcenter/CtlText;->SCREEN_RECORDING:[Ljava/lang/String;

    move-object/from16 v9, v17

    invoke-static/range {v6 .. v12}, Ldev/flexy/controlcenter/CtlTiles;->comp2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 657
    const-string v6, "com.samsung.android.lool/com.samsung.android.sm.battery.ui.mode.BatteryModeTile"

    const-string v7, "lowpower"

    const/16 v9, -0x3400

    const-string v10, "lowpower"

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->LOW_POWER:[Ljava/lang/String;

    move-object/from16 v8, v19

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 659
    const-string v6, "com.android.settings/com.samsung.android.settings.qstile.PowerSavingTile"

    const-string v7, "lowpower"

    const/16 v9, -0x3400

    const-string v10, "lowpower"

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->LOW_POWER:[Ljava/lang/String;

    move-object/from16 v8, v19

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 661
    const-string v6, "com.samsung.android.app.notes/com.samsung.android.support.senl.nt.app.quicknote.QuickNoteTileService"

    const-string v7, "quicknote"

    const/16 v9, -0x3400

    const-string v10, "quicknote"

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->QUICK_NOTE:[Ljava/lang/String;

    move-object/from16 v8, v19

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 664
    const-string v6, "com.samsung.android.app.interpreter/com.samsung.android.app.interpreter.interpretation.view.InterpreterQuickTileService"

    const-string v7, "translate"

    const-string v10, "translate"

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->TRANSLATE:[Ljava/lang/String;

    move-object/from16 v8, v19

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 668
    const-string v6, "com.google.android.googlequicksearchbox/com.google.android.apps.search.soundsearch.quicksettings.SoundSearchTileService"

    const-string v7, "recognize.music"

    const-string v10, "recognizemusic"

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->RECOGNIZE_MUSIC:[Ljava/lang/String;

    move-object/from16 v8, v16

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 672
    const-string v6, "com.android.settings/com.samsung.android.settings.qstile.NightThemeTiles"

    const-string v7, "darkmode"

    const-string v8, "darkmode.on"

    const/high16 v10, -0x1000000

    const-string v11, "darkmode"

    sget-object v12, Ldev/flexy/controlcenter/CtlText;->T_DARK_MODE:[Ljava/lang/String;

    move-object v9, v15

    invoke-static/range {v6 .. v12}, Ldev/flexy/controlcenter/CtlTiles;->comp2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 674
    const-string v6, "com.android.settings/com.samsung.android.settings.qstile.ScreensaverTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v8, v15

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 676
    const-string v6, "com.android.settings/com.samsung.android.settings.bluetooth.audiobroadcast.SecAuracastTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->T_AURACAST:[Ljava/lang/String;

    move-object/from16 v8, v16

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 679
    const-string v6, "com.android.settings/com.samsung.android.settings.bluetooth.BluetoothCastTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v8, v16

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 681
    const-string v2, "com.google.android.gms/com.google.android.gms.nearby.sharing.SharingTileService"

    const/4 v3, 0x0

    const/4 v6, 0x0

    sget-object v7, Ldev/flexy/controlcenter/CtlText;->T_NEARBY_SHARE:[Ljava/lang/String;

    invoke-static/range {v2 .. v7}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 683
    const-string v6, "com.sec.android.app.launcher/com.sec.android.app.launcher.search.SearchTileService"

    const-string v7, "search"

    const/4 v10, 0x0

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->T_SEARCH:[Ljava/lang/String;

    move-object/from16 v8, v19

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 685
    const-string v6, "com.sec.android.app.launcher/com.honeyspace.dexservice.DesktopModeTile"

    const/4 v7, 0x0

    const/4 v10, 0x0

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->T_DEX:[Ljava/lang/String;

    move-object/from16 v8, v23

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 687
    const-string v6, "com.google.android.permissioncontroller/com.android.permissioncontroller.permission.service.v33.SafetyCenterQsTileService"

    const/4 v7, 0x0

    const/4 v10, 0x0

    sget-object v11, Ldev/flexy/controlcenter/CtlText;->T_SAFETY:[Ljava/lang/String;

    move-object/from16 v8, v22

    move v9, v5

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/CtlTiles;->comp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    .line 691
    const-string v1, "com.samsung.android.nfc"

    const-string v2, "nfc"

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_NFC:[Ljava/lang/String;

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 692
    const-string v1, "com.sec.unifiedwfc"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_WIFI_CALLING:[Ljava/lang/String;

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 693
    const-string v1, "com.samsung.android.app.telephonyui"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 694
    const-string v1, "com.samsung.android.mdecservice"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_CALLS_OTHER:[Ljava/lang/String;

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 695
    const-string v1, "com.samsung.android.mdx"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_LINK_WINDOWS:[Ljava/lang/String;

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 696
    const-string v1, "com.samsung.android.mydevice"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_NEARBY:[Ljava/lang/String;

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 697
    const-string v1, "com.samsung.android.oneconnect"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 698
    const-string v1, "com.samsung.android.uds"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 699
    const-string v1, "com.samsung.android.satellite.pointing.ui"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_SATELLITE:[Ljava/lang/String;

    invoke-static {v1, v2, v4, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 700
    const-string v1, "com.samsung.android.secondscreen"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_SECOND_SCREEN:[Ljava/lang/String;

    invoke-static {v1, v2, v15, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 701
    const-string v1, "com.samsung.android.app.aodservice"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_AOD:[Ljava/lang/String;

    invoke-static {v1, v2, v15, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 702
    const-string v1, "com.samsung.android.app.cocktailbarservice"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_EDGE:[Ljava/lang/String;

    invoke-static {v1, v2, v15, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 703
    const-string v1, "com.sec.android.app.soundalive"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_DOLBY:[Ljava/lang/String;

    move-object/from16 v0, v16

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 704
    const-string v1, "com.samsung.accessibility"

    const-string v2, "accessibility"

    const/4 v3, 0x0

    move-object/from16 v0, v21

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 705
    const-string v1, "com.google.android.marvin.talkback"

    const-string v2, "accessibility"

    const/4 v3, 0x0

    move-object/from16 v0, v21

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 706
    const-string v1, "com.google.audio.hearing.visualization.accessibility.scribe"

    const-string v2, "hearing"

    const/4 v3, 0x0

    move-object/from16 v0, v21

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 708
    const-string v1, "com.google.audio.hearing.visualization.accessibility.dolphin"

    const-string v2, "hearing"

    const/4 v3, 0x0

    move-object/from16 v0, v21

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 710
    const-string v1, "com.samsung.android.hwresourceshare"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, v17

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 711
    const-string v1, "com.samsung.android.app.routines"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_ROUTINES:[Ljava/lang/String;

    move-object/from16 v0, v20

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 712
    const-string v1, "com.samsung.android.forest"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, v20

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 713
    const-string v1, "com.samsung.knox.securefolder"

    const-string v2, "lock"

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_SECURE_FOLDER:[Ljava/lang/String;

    move-object/from16 v0, v22

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 714
    const-string v1, "com.sec.android.app.safetyassurance"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_EMERGENCY:[Ljava/lang/String;

    move-object/from16 v0, v22

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 715
    const-string v1, "com.samsung.android.lool"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_POWER_SHARE:[Ljava/lang/String;

    move-object/from16 v0, v19

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 716
    const-string v1, "com.samsung.android.app.powerplanning"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, v19

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 717
    const-string v1, "com.sec.android.emergencymode.service"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, v19

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 718
    const-string v1, "com.samsung.android.inputshare"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_MULTI_CONTROL:[Ljava/lang/String;

    move-object/from16 v0, v23

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 719
    const-string v1, "com.samsung.android.kidsinstaller"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_KIDS:[Ljava/lang/String;

    move-object/from16 v0, v23

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 720
    const-string v1, "com.sec.android.desktopmode.uiservice"

    const/4 v2, 0x0

    sget-object v3, Ldev/flexy/controlcenter/CtlText;->T_DEX:[Ljava/lang/String;

    move-object/from16 v0, v23

    invoke-static {v1, v2, v0, v3}, Ldev/flexy/controlcenter/CtlTiles;->pkg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 721
    return-void
.end method

.method private static tileMap()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<*>;"
        }
    .end annotation

    .prologue
    .line 188
    invoke-static {}, Ldev/flexy/controlcenter/CtlTiles;->factory()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "mTileMap"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 189
    instance-of v1, v0, Ljava/util/Map;

    if-eqz v1, :cond_15

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    :goto_14
    return-object v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method private static tileSpec(Ljava/lang/String;)Ljava/lang/Object;
    .registers 11

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 195
    :try_start_3
    sget-object v3, Ldev/flexy/controlcenter/CtlTiles;->specCreate:Ljava/lang/reflect/Method;

    if-nez v3, :cond_46

    sget-boolean v3, Ldev/flexy/controlcenter/CtlTiles;->specCreateMissing:Z

    if-nez v3, :cond_46

    .line 196
    const-string v3, "com.android.systemui.qs.pipeline.shared.TileSpec$Companion"

    const/4 v4, 0x0

    invoke-static {}, Ldev/flexy/controlcenter/Sys;->classLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 197
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v3, v2

    :goto_1c
    if-ge v3, v5, :cond_40

    aget-object v6, v4, v3

    .line 198
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 199
    const-string v8, "create"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4b

    array-length v8, v7

    if-ne v8, v1, :cond_4b

    const/4 v8, 0x0

    aget-object v7, v7, v8

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_4b

    .line 200
    const/4 v3, 0x1

    invoke-virtual {v6, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 201
    sput-object v6, Ldev/flexy/controlcenter/CtlTiles;->specCreate:Ljava/lang/reflect/Method;

    .line 205
    :cond_40
    sget-object v3, Ldev/flexy/controlcenter/CtlTiles;->specCreate:Ljava/lang/reflect/Method;

    if-nez v3, :cond_4e

    :goto_44
    sput-boolean v1, Ldev/flexy/controlcenter/CtlTiles;->specCreateMissing:Z

    .line 207
    :cond_46
    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->specCreate:Ljava/lang/reflect/Method;

    if-nez v1, :cond_50

    .line 217
    :goto_4a
    return-object v0

    .line 197
    :cond_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_4e
    move v1, v2

    .line 205
    goto :goto_44

    .line 209
    :cond_50
    sget-object v1, Ldev/flexy/controlcenter/CtlTiles;->specCreate:Ljava/lang/reflect/Method;

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v1

    invoke-static {v1}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v1

    if-nez v1, :cond_93

    .line 210
    const-string v1, "com.android.systemui.qs.pipeline.shared.TileSpec$Companion"

    const/4 v2, 0x0

    const-string v3, "com.android.systemui.qs.pipeline.shared.TileSpec$Companion"

    const/16 v4, 0x24

    .line 211
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 210
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 211
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->classLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 210
    invoke-static {v1, v2, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 212
    const-string v2, "Companion"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 214
    :goto_7f
    sget-object v2, Ldev/flexy/controlcenter/CtlTiles;->specCreate:Ljava/lang/reflect/Method;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8a
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_8a} :catch_8c

    move-result-object v0

    goto :goto_4a

    .line 215
    :catch_8c
    move-exception v1

    .line 216
    const-string v2, "ctl: TileSpec.create"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/CtlTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4a

    :cond_93
    move-object v1, v0

    goto :goto_7f
.end method
