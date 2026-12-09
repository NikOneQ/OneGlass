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

    if-nez v0, :cond_61

    if-nez p0, :cond_7

    goto :goto_61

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
    if-nez v0, :cond_52

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->getRequestedFrameRate()F

    move-result v0

    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->peak(Landroid/view/View;)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3b

    .line 36
    sget-object v0, Ldev/flexy/controlcenter/HiFps;->LAST:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    return-void

    .line 39
    :cond_3b
    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->peak(Landroid/view/View;)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setRequestedFrameRate(F)V

    .line 40
    new-instance v0, Ldev/flexy/controlcenter/HiFps$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/HiFps$1;-><init>(Landroid/view/View;)V

    .line 57
    sget-object v1, Ldev/flexy/controlcenter/HiFps;->OFF:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    const-wide/16 v1, 0xfa

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5b

    .line 59
    :cond_52
    if-nez v2, :cond_5b

    .line 60
    invoke-static {p0}, Ldev/flexy/controlcenter/HiFps;->peak(Landroid/view/View;)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setRequestedFrameRate(F)V
    :try_end_5b
    .catchall {:try_start_7 .. :try_end_5b} :catchall_5c

    .line 64
    :cond_5b
    :goto_5b
    goto :goto_60

    .line 62
    :catchall_5c
    move-exception p0

    .line 63
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/HiFps;->broken:Z

    .line 65
    :goto_60
    return-void

    .line 26
    :cond_61
    :goto_61
    return-void
.end method

.method private static peak(Landroid/view/View;)F
    .registers 7

    .line 68
    nop

    .line 70
    const/high16 v0, 0x42f00000    # 120.0f

    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p0

    .line 71
    if-eqz p0, :cond_26

    .line 72
    nop

    .line 73
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :goto_12
    if-ge v3, v1, :cond_21

    aget-object v5, p0, v3

    .line 74
    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_27

    .line 73
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 76
    :cond_21
    cmpl-float p0, v4, v2

    if-lez p0, :cond_26

    move v0, v4

    .line 80
    :cond_26
    goto :goto_28

    .line 78
    :catchall_27
    move-exception p0

    .line 81
    :goto_28
    return v0
.end method
