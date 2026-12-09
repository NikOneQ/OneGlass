.class final Ldev/flexy/controlcenter/HiFps;
.super Ljava/lang/Object;
.source "HiFps.java"


# static fields
.field private static final HOLD_MS:J = 0xfaL

.field private static final LAST:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final OFF:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static broken:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/HiFps;->OFF:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/HiFps;->LAST:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method static synthetic access$000()Ljava/util/Map;
    .registers 1

    .line 14
    sget-object v0, Ldev/flexy/controlcenter/HiFps;->LAST:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/Map;
    .registers 1

    .line 14
    sget-object v0, Ldev/flexy/controlcenter/HiFps;->OFF:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 14
    sput-boolean p0, Ldev/flexy/controlcenter/HiFps;->broken:Z

    return p0
.end method

.method static on(Landroid/view/View;)V
    .registers 5

    .line 25
    sget-boolean v0, Ldev/flexy/controlcenter/HiFps;->broken:Z

    if-nez v0, :cond_4c

    if-nez p0, :cond_7

    goto :goto_4c

    .line 29
    :cond_7
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 30
    sget-object v2, Ldev/flexy/controlcenter/HiFps;->LAST:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 31
    sget-object v3, Ldev/flexy/controlcenter/HiFps;->LAST:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Ldev/flexy/controlcenter/HiFps;->OFF:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 33
    if-nez v0, :cond_3d

    .line 34
    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->peak(Landroid/view/View;)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setRequestedFrameRate(F)V

    .line 35
    new-instance v0, Ldev/flexy/controlcenter/HiFps$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/HiFps$1;-><init>(Landroid/view/View;)V

    .line 52
    sget-object v1, Ldev/flexy/controlcenter/HiFps;->OFF:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_46

    .line 54
    :cond_3d
    if-nez v2, :cond_46

    .line 55
    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->peak(Landroid/view/View;)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setRequestedFrameRate(F)V
    :try_end_46
    .catchall {:try_start_7 .. :try_end_46} :catchall_47

    .line 59
    :cond_46
    :goto_46
    goto :goto_4b

    .line 57
    :catchall_47
    move-exception p0

    .line 58
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/HiFps;->broken:Z

    .line 60
    :goto_4b
    return-void

    .line 26
    :cond_4c
    :goto_4c
    return-void
.end method

.method private static peak(Landroid/view/View;)F
    .registers 7

    .line 63
    nop

    .line 65
    const/high16 v0, 0x42f00000    # 120.0f

    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p0

    .line 66
    if-eqz p0, :cond_26

    .line 67
    nop

    .line 68
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :goto_12
    if-ge v3, v1, :cond_21

    aget-object v5, p0, v3

    .line 69
    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_27

    .line 68
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 71
    :cond_21
    cmpl-float p0, v4, v2

    if-lez p0, :cond_26

    move v0, v4

    .line 75
    :cond_26
    goto :goto_28

    .line 73
    :catchall_27
    move-exception p0

    .line 76
    :goto_28
    return v0
.end method
