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

    .line 27
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v8

    .line 28
    if-eqz v8, :cond_40

    invoke-virtual {v8}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    if-gtz v0, :cond_d

    goto :goto_40

    .line 31
    :cond_d
    const-string v0, "pageDy"

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/TileDrop;->spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v3

    .line 32
    const-string v0, "pageZa"

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/TileDrop;->spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v7

    .line 33
    const-string v0, "pageZ"

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/TileDrop;->spring(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Ldev/flexy/controlcenter/Glass$Spring;

    move-result-object v5

    .line 34
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 35
    invoke-static {}, Ldev/flexy/controlcenter/Motion;->reduced()Z

    move-result v6

    .line 36
    if-eqz v6, :cond_2c

    const/4 v0, 0x0

    :goto_2a
    move v4, v0

    goto :goto_34

    :cond_2c
    invoke-virtual {v8}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const/high16 v4, 0x42aa0000    # 85.0f

    mul-float/2addr v0, v4

    goto :goto_2a

    .line 37
    :goto_34
    new-instance v9, Ldev/flexy/controlcenter/TileDrop$1;

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/TileDrop$1;-><init>(JLdev/flexy/controlcenter/Glass$Spring;FLdev/flexy/controlcenter/Glass$Spring;ZLdev/flexy/controlcenter/Glass$Spring;Ldev/flexy/controlcenter/CCView;)V

    .line 57
    const-wide/16 v0, 0x0

    invoke-interface {v9, v0, v1}, Landroid/view/Choreographer$FrameCallback;->doFrame(J)V
    :try_end_3f
    .catchall {:try_start_0 .. :try_end_3f} :catchall_41

    .line 60
    goto :goto_47

    .line 29
    :cond_40
    :goto_40
    return-void

    .line 58
    :catchall_41
    move-exception v0

    .line 59
    const-string v1, "tiles drop in"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 61
    :goto_47
    return-void
.end method

.method private static ncSpring(FFF)F
    .registers 11

    .line 65
    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_8

    .line 66
    const/high16 p0, -0x40800000    # -1.0f

    return p0

    .line 68
    :cond_8
    float-to-double v0, p0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 69
    float-to-double v2, p2

    mul-float p0, p1, p1

    float-to-double v4, p0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    .line 70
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

    .line 74
    const-class v0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 75
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 76
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldev/flexy/controlcenter/Glass$Spring;

    return-object p0
.end method
