.class final Ldev/flexy/controlcenter/TileDrop;
.super Ljava/lang/Object;
.source "TileDrop.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method static synthetic access$000(FFF)F
    .registers 3

    .line 10
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/TileDrop;->ncSpring(FFF)F

    move-result p0

    return p0
.end method

.method static dropIn()V
    .registers 10

    .line 26
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_5

    .line 27
    return-void

    .line 30
    :cond_5
    :try_start_5
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v9

    .line 31
    if-eqz v9, :cond_45

    invoke-virtual {v9}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    if-gtz v0, :cond_12

    goto :goto_45

    .line 34
    :cond_12
    const-string v0, "pageDy"

    invoke-static {v9, v0}, Ldev/flexy/controlcenter/TileDrop;->spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v4

    .line 35
    const-string v0, "pageZa"

    invoke-static {v9, v0}, Ldev/flexy/controlcenter/TileDrop;->spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v8

    .line 36
    const-string v0, "pageZ"

    invoke-static {v9, v0}, Ldev/flexy/controlcenter/TileDrop;->spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v6

    .line 37
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 38
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v7

    .line 39
    if-eqz v7, :cond_31

    const/4 v0, 0x0

    :goto_2f
    move v5, v0

    goto :goto_39

    :cond_31
    invoke-virtual {v9}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const/high16 v1, 0x42aa0000    # 85.0f

    mul-float/2addr v0, v1

    goto :goto_2f

    .line 40
    :goto_39
    new-instance v0, Ldev/flexy/controlcenter/TileDrop$1;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Ldev/flexy/controlcenter/TileDrop$1;-><init>(JLdev/flexy/controlcenter/Glass$Spring;FLdev/flexy/controlcenter/Glass$Spring;ZLdev/flexy/controlcenter/Glass$Spring;Ldev/flexy/controlcenter/CCView;)V

    .line 60
    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Landroid/view/Choreographer$FrameCallback;->doFrame(J)V
    :try_end_44
    .catchall {:try_start_5 .. :try_end_44} :catchall_46

    .line 63
    goto :goto_4c

    .line 32
    :cond_45
    :goto_45
    return-void

    .line 61
    :catchall_46
    move-exception v0

    .line 62
    const-string v1, "tiles drop in"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 64
    :goto_4c
    return-void
.end method

.method private static ncSpring(FFF)F
    .registers 11

    .line 68
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    .line 69
    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 71
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 72
    float-to-double v2, p2

    mul-float p0, p1, p1

    float-to-double v4, p0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    .line 73
    neg-float p0, p1

    mul-float/2addr p0, p2

    float-to-double v4, p0

    mul-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    neg-double v4, v4

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-float/2addr p1, p2

    float-to-double p0, p1

    div-double/2addr p0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr p0, v0

    add-double/2addr v6, p0

    mul-double/2addr v4, v6

    double-to-float p0, v4

    return p0
.end method

.method private static spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    const-class v0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 78
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 79
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldev/flexy/controlcenter/Glass$Spring;

    return-object p0
.end method
