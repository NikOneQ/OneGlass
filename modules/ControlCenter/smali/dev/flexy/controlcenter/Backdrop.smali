.class final Ldev/flexy/controlcenter/Backdrop;
.super Ljava/lang/Object;
.source "Backdrop.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Backdrop$Snapshot;,
        Ldev/flexy/controlcenter/Backdrop$Listener;,
        Ldev/flexy/controlcenter/Backdrop$Job;,
        Ldev/flexy/controlcenter/Backdrop$EdgeListener;
    }
.end annotation


# static fields
.field private static final EDGE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ldev/flexy/controlcenter/Backdrop$EdgeListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final FAILED:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LISTENERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ldev/flexy/controlcenter/Backdrop$Listener;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_STREAM_BYTES:I = 0x4000000

.field private static final MIN_INTERVAL_MS:J = 0x78L

.field private static final REFRESH_MIN_MS:J = 0x96L

.field private static final SAID_AT:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final SAY_EVERY_MS:J = 0xea60L

.field static final SCALE:F = 0.25f

.field static final SOFT:F = 0.3f

.field private static final STREAM_TIMEOUT_MS:J = 0x7d0L

.field private static final TYPE_BASE_APPLICATION:I = 0x1

.field private static final TYPE_STATUS_BAR:I = 0x7d0

.field private static agedAt:J

.field private static captures:I

.field private static volatile current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

.field private static cycleAsked:Z

.field private static cycleAt:J

.field private static cycleKeyguard:Z

.field private static cycleRotation:I

.field private static edgeGen:I

.field private static edgePending:Ldev/flexy/controlcenter/Backdrop$Job;

.field private static edgeRunning:Z

.field private static generation:I

.field private static pending:Ldev/flexy/controlcenter/Backdrop$Job;

.field private static renderNode:Landroid/graphics/RenderNode;

.field private static renderer:Landroid/graphics/HardwareRenderer;

.field private static running:Z

.field private static volatile sigmaPx:F

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    .line 175
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->LOCK:Ljava/lang/Object;

    .line 176
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->MAIN:Landroid/os/Handler;

    .line 204
    const/high16 v0, 0x41900000    # 18.0f

    sput v0, Ldev/flexy/controlcenter/Backdrop;->sigmaPx:F

    .line 210
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->FAILED:Ljava/util/HashSet;

    .line 211
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->SAID_AT:Ljava/util/HashMap;

    .line 288
    const-wide/high16 v0, -0x8000000000000000L

    sput-wide v0, Ldev/flexy/controlcenter/Backdrop;->agedAt:J

    .line 505
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    return-void
.end method

.method static accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .registers 9

    .prologue
    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 1034
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lt v0, v1, :cond_10

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-ge v0, v1, :cond_12

    :cond_10
    move-object p0, v2

    .line 1062
    :cond_11
    :goto_11
    return-object p0

    .line 1036
    :cond_12
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_45

    .line 1038
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_26

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_80

    .line 1040
    :cond_26
    const/4 v0, 0x0

    :try_start_27
    invoke-static {p0, p1, p2, v0}, Ldev/flexy/controlcenter/Backdrop;->gpuRender(Landroid/graphics/Bitmap;IIF)Landroid/graphics/Bitmap;
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_2a} :catch_41

    move-result-object v0

    .line 1044
    :goto_2b
    if-nez v0, :cond_2e

    move-object v0, p0

    .line 1046
    :cond_2e
    :goto_2e
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1047
    if-eq v0, p0, :cond_3a

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1048
    :cond_3a
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1049
    if-nez v1, :cond_44

    move-object p0, v2

    goto :goto_11

    .line 1041
    :catch_41
    move-exception v0

    move-object v0, v2

    .line 1042
    goto :goto_2b

    :cond_44
    move-object p0, v1

    .line 1051
    :cond_45
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_51

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_75

    .line 1052
    :cond_51
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1053
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v3, v4, p1, p2}, Ldev/flexy/controlcenter/Backdrop;->cover(IIII)Landroid/graphics/Matrix;

    move-result-object v3

    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x6

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, p0, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1055
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    move-object p0, v0

    .line 1058
    :cond_75
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->lit(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 1059
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    move-object p0, v2

    .line 1060
    goto :goto_11

    :cond_80
    move-object v0, p0

    goto :goto_2e
.end method

.method static age(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 296
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 297
    if-nez v0, :cond_5

    .line 302
    :goto_4
    return-void

    .line 298
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/Backdrop;->agedAt:J

    goto :goto_4
.end method

.method static aged(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Z
    .registers 5

    .prologue
    .line 306
    if-eqz p0, :cond_c

    iget-wide v0, p0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->uptime:J

    sget-wide v2, Ldev/flexy/controlcenter/Backdrop;->agedAt:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private static aospCapture(I)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v4, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 727
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 728
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v3, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 729
    sget-object v4, Ldev/flexy/controlcenter/Backdrop;->MAIN:Landroid/os/Handler;

    invoke-static {v0, p0, v3}, Ldev/flexy/controlcenter/Backdrop$$Lambda$6;->lambdaFactory$([Ljava/lang/Object;ILjava/util/concurrent/CountDownLatch;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 739
    const-wide/16 v4, 0x1f4

    :try_start_16
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v4, v5, v6}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_20

    move-object v0, v1

    .line 763
    :cond_1f
    :goto_1f
    return-object v0

    .line 740
    :cond_20
    const/4 v3, 0x0

    aget-object v3, v0, v3

    .line 741
    const/4 v4, 0x1

    aget-object v0, v0, v4

    check-cast v0, Ljava/lang/Class;

    .line 742
    if-eqz v3, :cond_2c

    if-nez v0, :cond_2e

    :cond_2c
    move-object v0, v1

    goto :goto_1f

    .line 743
    :cond_2e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "$SynchronousScreenCaptureListener"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 744
    const-string v5, "getBuffer"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 745
    if-nez v3, :cond_5d

    move-object v0, v1

    goto :goto_1f

    .line 746
    :cond_5d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "$ScreenshotHardwareBuffer"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_77} :catch_ab

    move-result-object v4

    .line 749
    :try_start_78
    const-string v0, "containsSecureLayers"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v4, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_78 .. :try_end_8d} :catch_b4

    move-result v0

    move v2, v0

    .line 752
    :goto_8f
    :try_start_8f
    const-string v0, "asBitmap"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v4, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 753
    if-eqz v2, :cond_1f

    .line 757
    if-eqz v0, :cond_a8

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_a8
    .catch Ljava/lang/Throwable; {:try_start_8f .. :try_end_a8} :catch_ab

    :cond_a8
    move-object v0, v1

    .line 758
    goto/16 :goto_1f

    .line 761
    :catch_ab
    move-exception v0

    .line 762
    const-string v2, "backdrop: captureDisplay result"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 763
    goto/16 :goto_1f

    .line 750
    :catch_b4
    move-exception v0

    goto :goto_8f
.end method

.method static blur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 4

    .prologue
    .line 1088
    const v0, 0x3f19999a    # 0.6f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_8

    .line 1095
    :goto_7
    return-object p0

    .line 1090
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p0, v0, v1, p1}, Ldev/flexy/controlcenter/Backdrop;->gpuRender(Landroid/graphics/Bitmap;IIF)Landroid/graphics/Bitmap;
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_13} :catch_18

    move-result-object v0

    .line 1091
    if-eqz v0, :cond_1e

    move-object p0, v0

    goto :goto_7

    .line 1092
    :catch_18
    move-exception v0

    .line 1093
    const-string v1, "backdrop: gpu blur"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1095
    :cond_1e
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Backdrop;->cpuBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_7
.end method

.method private static box([I[IIIIZ)V
    .registers 21

    .prologue
    .line 1204
    if-gtz p4, :cond_b

    .line 1205
    const/4 v1, 0x0

    const/4 v2, 0x0

    array-length v3, p0

    move-object/from16 v0, p1

    invoke-static {p0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1233
    :cond_a
    return-void

    .line 1208
    :cond_b
    if-eqz p5, :cond_53

    move/from16 v9, p3

    .line 1209
    :goto_f
    if-eqz p5, :cond_13

    move/from16 p3, p2

    .line 1210
    :cond_13
    if-eqz p5, :cond_56

    const/4 v1, 0x1

    .line 1211
    :goto_16
    const/high16 v2, 0x3f800000    # 1.0f

    add-int v3, p4, p4

    add-int/lit8 v3, v3, 0x1

    int-to-float v3, v3

    div-float v10, v2, v3

    .line 1212
    const/4 v3, 0x0

    :goto_20
    if-ge v3, v9, :cond_a

    .line 1213
    if-eqz p5, :cond_59

    mul-int v2, v3, p2

    .line 1214
    :goto_26
    const/4 v8, 0x0

    const/4 v7, 0x0

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 1215
    move/from16 v0, p4

    neg-int v4, v0

    :goto_2d
    move/from16 v0, p4

    if-gt v4, v0, :cond_5b

    .line 1216
    add-int/lit8 v11, p3, -0x1

    const/4 v12, 0x0

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    mul-int/2addr v11, v1

    add-int/2addr v11, v2

    aget v11, p0, v11

    .line 1217
    ushr-int/lit8 v12, v11, 0x18

    add-int/2addr v8, v12

    .line 1218
    shr-int/lit8 v12, v11, 0x10

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v7, v12

    .line 1219
    shr-int/lit8 v12, v11, 0x8

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v6, v12

    .line 1220
    and-int/lit16 v11, v11, 0xff

    add-int/2addr v5, v11

    .line 1215
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    :cond_53
    move/from16 v9, p2

    .line 1208
    goto :goto_f

    :cond_56
    move/from16 v1, p2

    .line 1210
    goto :goto_16

    :cond_59
    move v2, v3

    .line 1213
    goto :goto_26

    .line 1222
    :cond_5b
    const/4 v4, 0x0

    :goto_5c
    move/from16 v0, p3

    if-ge v4, v0, :cond_c3

    .line 1223
    mul-int v11, v4, v1

    add-int/2addr v11, v2

    int-to-float v12, v8

    mul-float/2addr v12, v10

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    shl-int/lit8 v12, v12, 0x18

    int-to-float v13, v7

    mul-float/2addr v13, v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    shl-int/lit8 v13, v13, 0x10

    or-int/2addr v12, v13

    int-to-float v13, v6

    mul-float/2addr v13, v10

    .line 1224
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v12, v13

    int-to-float v13, v5

    mul-float/2addr v13, v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    or-int/2addr v12, v13

    aput v12, p1, v11

    .line 1225
    const/4 v11, 0x0

    sub-int v12, v4, p4

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    mul-int/2addr v11, v1

    add-int/2addr v11, v2

    aget v11, p0, v11

    .line 1226
    add-int/lit8 v12, p3, -0x1

    add-int v13, v4, p4

    add-int/lit8 v13, v13, 0x1

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int/2addr v12, v1

    add-int/2addr v12, v2

    aget v12, p0, v12

    .line 1227
    ushr-int/lit8 v13, v12, 0x18

    ushr-int/lit8 v14, v11, 0x18

    sub-int/2addr v13, v14

    add-int/2addr v8, v13

    .line 1228
    shr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v14, v11, 0x10

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    add-int/2addr v7, v13

    .line 1229
    shr-int/lit8 v13, v12, 0x8

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v14, v11, 0x8

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    add-int/2addr v6, v13

    .line 1230
    and-int/lit16 v12, v12, 0xff

    and-int/lit16 v11, v11, 0xff

    sub-int v11, v12, v11

    add-int/2addr v5, v11

    .line 1222
    add-int/lit8 v4, v4, 0x1

    goto :goto_5c

    .line 1212
    :cond_c3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_20
.end method

.method private static boxes(FI)[I
    .registers 14

    .prologue
    const-wide/high16 v6, 0x4028000000000000L    # 12.0

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    .line 1191
    float-to-double v0, p0

    mul-double/2addr v0, v6

    float-to-double v2, p0

    mul-double/2addr v0, v2

    int-to-double v2, p1

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 1192
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 1193
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1c

    add-int/lit8 v0, v0, -0x1

    .line 1194
    :cond_1c
    add-int/lit8 v2, v0, 0x2

    .line 1195
    float-to-double v4, p0

    mul-double/2addr v4, v6

    float-to-double v6, p0

    mul-double/2addr v4, v6

    mul-int v1, p1, v0

    mul-int/2addr v1, v0

    int-to-double v6, v1

    sub-double/2addr v4, v6

    int-to-double v6, p1

    mul-double/2addr v6, v10

    int-to-double v8, v0

    mul-double/2addr v6, v8

    sub-double/2addr v4, v6

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    int-to-double v8, p1

    mul-double/2addr v6, v8

    sub-double/2addr v4, v6

    const-wide/high16 v6, -0x3ff0000000000000L    # -4.0

    int-to-double v8, v0

    mul-double/2addr v6, v8

    sub-double/2addr v6, v10

    div-double/2addr v4, v6

    .line 1196
    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    .line 1197
    new-array v6, p1, [I

    .line 1198
    const/4 v1, 0x0

    move v3, v1

    :goto_3f
    if-ge v3, p1, :cond_4f

    int-to-long v8, v3

    cmp-long v1, v8, v4

    if-gez v1, :cond_4d

    move v1, v0

    :goto_47
    aput v1, v6, v3

    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_3f

    :cond_4d
    move v1, v2

    goto :goto_47

    .line 1199
    :cond_4f
    return-object v6
.end method

.method private static capture(Ldev/flexy/controlcenter/Backdrop$Job;)Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 13

    .prologue
    const/4 v1, 0x2

    const/4 v9, 0x0

    const/4 v7, 0x1

    const/high16 v11, 0x3e800000    # 0.25f

    const/4 v6, 0x0

    .line 626
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 627
    iget v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->w:I

    int-to-float v0, v0

    mul-float/2addr v0, v11

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 628
    iget v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->h:I

    int-to-float v0, v0

    mul-float/2addr v0, v11

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 632
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->keyguard:Z

    if-nez v0, :cond_f9

    .line 634
    :try_start_25
    iget v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->displayId:I

    const/16 v1, 0x7d0

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->semScreenshot(IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_30} :catch_8b

    move-result-object v1

    .line 635
    :try_start_31
    const-string v8, "sem"
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_33} :catch_f0

    move-object v0, v1

    .line 639
    :goto_34
    if-nez v0, :cond_42

    .line 640
    iget v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->displayId:I

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->aospCapture(I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 641
    const-string v8, "aosp"

    .line 644
    :cond_42
    :goto_42
    if-nez v0, :cond_53

    .line 645
    new-array v5, v7, [Ljava/lang/String;

    .line 646
    iget-object v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->ctx:Landroid/content/Context;

    iget-boolean v1, p0, Ldev/flexy/controlcenter/Backdrop$Job;->keyguard:Z

    iget v4, p0, Ldev/flexy/controlcenter/Backdrop$Job;->displayId:I

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Backdrop;->wallpaper(Landroid/content/Context;ZIII[Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 647
    aget-object v8, v5, v9

    move v9, v7

    .line 650
    :cond_53
    if-nez v0, :cond_f6

    iget-boolean v1, p0, Ldev/flexy/controlcenter/Backdrop$Job;->keyguard:Z

    if-eqz v1, :cond_f6

    .line 652
    :try_start_59
    iget v1, p0, Ldev/flexy/controlcenter/Backdrop$Job;->displayId:I

    const/16 v4, 0x7d0

    invoke-static {v1, v4, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->semScreenshot(IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 653
    const-string v8, "sem (keyguard fallback)"
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_67} :catch_95

    move-object v1, v0

    .line 657
    :goto_68
    if-nez v1, :cond_98

    .line 658
    const-string v0, "nothing"

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->due(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "backdrop: nothing usable for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/Backdrop$Job;->why:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 690
    :cond_8a
    :goto_8a
    return-object v6

    .line 636
    :catch_8b
    move-exception v0

    move-object v1, v6

    .line 637
    :goto_8d
    const-string v4, "backdrop: SemWindowManager.screenshot"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v8, v6

    move-object v0, v1

    goto :goto_34

    .line 654
    :catch_95
    move-exception v1

    move-object v1, v0

    goto :goto_68

    .line 664
    :cond_98
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->edge:Z

    if-eqz v0, :cond_d6

    move-object v10, v6

    .line 666
    :goto_9d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 667
    sget v0, Ldev/flexy/controlcenter/Backdrop;->sigmaPx:F

    # 2.94: glass transparency scales the blur (GlassLook)
    invoke-static {v0}, Ldev/flexy/controlcenter/GlassLook;->blur(F)F

    move-result v0

    mul-float/2addr v0, v11

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->blur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 669
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Backdrop$Job;->edge:Z

    if-nez v0, :cond_f4

    .line 671
    :try_start_ab
    sget v0, Ldev/flexy/controlcenter/Backdrop;->sigmaPx:F

    # 2.94: glass transparency scales the blur (GlassLook)
    invoke-static {v0}, Ldev/flexy/controlcenter/GlassLook;->blur(F)F

    move-result v0

    mul-float/2addr v0, v11

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v4

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->blur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_ab .. :try_end_b5} :catch_e8

    move-result-object v0

    .line 676
    :goto_b6
    if-ne v0, v1, :cond_f2

    move-object v11, v6

    .line 678
    :goto_b9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 686
    if-eq v3, v1, :cond_c2

    .line 687
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    move-object v1, v6

    .line 690
    :cond_c2
    new-instance v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;

    int-to-float v2, v2

    iget v4, p0, Ldev/flexy/controlcenter/Backdrop$Job;->w:I

    int-to-float v4, v4

    div-float v4, v2, v4

    iget v5, p0, Ldev/flexy/controlcenter/Backdrop$Job;->w:I

    iget v6, p0, Ldev/flexy/controlcenter/Backdrop$Job;->h:I

    iget v7, p0, Ldev/flexy/controlcenter/Backdrop$Job;->rotation:I

    move-object v2, v11

    invoke-direct/range {v0 .. v10}, Ldev/flexy/controlcenter/Backdrop$Snapshot;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FIIILjava/lang/String;ZLdev/flexy/controlcenter/Glass$Luma;)V

    move-object v6, v0

    goto :goto_8a

    .line 665
    :cond_d6
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v3, p0, Ldev/flexy/controlcenter/Backdrop$Job;->w:I

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Glass$Luma;->of(Landroid/graphics/Bitmap;F)Ldev/flexy/controlcenter/Glass$Luma;

    move-result-object v10

    goto :goto_9d

    .line 672
    :catch_e8
    move-exception v0

    .line 673
    const-string v4, "backdrop: light blur"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v6

    goto :goto_b6

    .line 636
    :catch_f0
    move-exception v0

    goto :goto_8d

    :cond_f2
    move-object v11, v0

    goto :goto_b9

    :cond_f4
    move-object v11, v6

    goto :goto_b9

    :cond_f6
    move-object v1, v0

    goto/16 :goto_68

    :cond_f9
    move-object v8, v6

    move-object v0, v6

    goto/16 :goto_42
.end method

.method static captures()I
    .registers 1

    .prologue
    .line 265
    sget v0, Ldev/flexy/controlcenter/Backdrop;->captures:I

    return v0
.end method

.method private static cover(IIII)Landroid/graphics/Matrix;
    .registers 10

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    .line 1066
    int-to-float v0, p2

    int-to-float v1, p0

    div-float/2addr v0, v1

    int-to-float v1, p3

    int-to-float v2, p1

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1067
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 1068
    invoke-virtual {v1, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 1069
    int-to-float v2, p2

    int-to-float v3, p0

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v5

    int-to-float v3, p3

    int-to-float v4, p1

    mul-float/2addr v0, v4

    sub-float v0, v3, v0

    div-float/2addr v0, v5

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1070
    return-object v1
.end method

.method static cpuBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 16

    .prologue
    const/4 v2, 0x0

    .line 1176
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 1177
    mul-int v0, v3, v7

    new-array v1, v0, [I

    .line 1178
    mul-int v0, v3, v7

    new-array v10, v0, [I

    move-object v0, p0

    move v4, v2

    move v5, v2

    move v6, v3

    .line 1179
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1180
    const/4 v0, 0x3

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/Backdrop;->boxes(FI)[I

    move-result-object v11

    array-length v12, v11

    move v0, v2

    :goto_1f
    if-ge v0, v12, :cond_3c

    aget v13, v11, v0

    .line 1181
    add-int/lit8 v4, v13, -0x1

    div-int/lit8 v8, v4, 0x2

    const/4 v9, 0x1

    move-object v4, v1

    move-object v5, v10

    move v6, v3

    invoke-static/range {v4 .. v9}, Ldev/flexy/controlcenter/Backdrop;->box([I[IIIIZ)V

    .line 1182
    add-int/lit8 v4, v13, -0x1

    div-int/lit8 v8, v4, 0x2

    move-object v4, v10

    move-object v5, v1

    move v6, v3

    move v9, v2

    invoke-static/range {v4 .. v9}, Ldev/flexy/controlcenter/Backdrop;->box([I[IIIIZ)V

    .line 1180
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 1184
    :cond_3c
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move v4, v2

    move v5, v2

    move v6, v3

    .line 1185
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1186
    return-object v0
.end method

.method static current()Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 1

    .prologue
    .line 258
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    return-object v0
.end method

.method private static currentUser()I
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 934
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, "semGetCurrentUser"

    aput-object v0, v3, v1

    const/4 v0, 0x1

    const-string v2, "getCurrentUser"

    aput-object v2, v3, v0

    array-length v4, v3

    move v2, v1

    :goto_f
    if-ge v2, v4, :cond_30

    aget-object v0, v3, v2

    .line 936
    :try_start_13
    const-class v5, Landroid/app/ActivityManager;

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_29} :catch_2b

    move-result v0

    .line 940
    :goto_2a
    return v0

    .line 937
    :catch_2b
    move-exception v0

    .line 934
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_f

    :cond_30
    move v0, v1

    .line 940
    goto :goto_2a
.end method

.method private static decode(Landroid/os/ParcelFileDescriptor;II)Landroid/graphics/Bitmap;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 954
    if-nez p0, :cond_6

    .line 985
    :goto_5
    return-object v0

    .line 956
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_47

    move-result-object v4

    .line 959
    :try_start_a
    invoke-static {v4}, Landroid/system/Os;->fstat(Ljava/io/FileDescriptor;)Landroid/system/StructStat;

    move-result-object v3

    iget v3, v3, Landroid/system/StructStat;->st_mode:I

    invoke-static {v3}, Landroid/system/OsConstants;->S_ISREG(I)Z
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_13} :catch_2f
    .catchall {:try_start_a .. :try_end_13} :catchall_47

    move-result v3

    .line 963
    :goto_14
    :try_start_14
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 964
    const/4 v6, 0x1

    iput-boolean v6, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 967
    if-eqz v3, :cond_32

    .line 968
    const/4 v3, 0x0

    invoke-static {v4, v3, v5}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-object v3, v0

    .line 976
    :goto_23
    iget v6, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v6, :cond_2b

    iget v6, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    :try_end_29
    .catchall {:try_start_14 .. :try_end_29} :catchall_47

    if-gtz v6, :cond_4c

    .line 987
    :cond_2b
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    goto :goto_5

    .line 960
    :catch_2f
    move-exception v3

    move v3, v2

    goto :goto_14

    .line 970
    :cond_32
    const/4 v2, 0x1

    :try_start_33
    new-array v2, v2, [I

    .line 971
    invoke-static {v4, v2}, Ldev/flexy/controlcenter/Backdrop;->readAll(Ljava/io/FileDescriptor;[I)[B
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_47

    move-result-object v3

    .line 972
    if-nez v3, :cond_3f

    .line 987
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    goto :goto_5

    .line 973
    :cond_3f
    const/4 v6, 0x0

    :try_start_40
    aget v2, v2, v6

    .line 974
    const/4 v6, 0x0

    invoke-static {v3, v6, v2, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_46
    .catchall {:try_start_40 .. :try_end_46} :catchall_47

    goto :goto_23

    .line 987
    :catchall_47
    move-exception v0

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 988
    throw v0

    .line 977
    :cond_4c
    int-to-float v0, p1

    :try_start_4d
    iget v6, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v6, v6

    div-float/2addr v0, v6

    int-to-float v6, p2

    iget v5, v5, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float v5, v5

    div-float v5, v6, v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    move v0, v1

    .line 979
    :goto_5c
    mul-int/lit8 v1, v0, 0x2

    int-to-float v1, v1

    mul-float/2addr v1, v5

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v6

    if-gtz v1, :cond_69

    mul-int/lit8 v0, v0, 0x2

    goto :goto_5c

    .line 980
    :cond_69
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 981
    iput v0, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 982
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v0, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 983
    if-eqz v3, :cond_7f

    const/4 v0, 0x0

    invoke-static {v3, v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_7a
    .catchall {:try_start_4d .. :try_end_7a} :catchall_47

    move-result-object v0

    .line 987
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    goto :goto_5

    .line 984
    :cond_7f
    const-wide/16 v2, 0x0

    :try_start_81
    sget v0, Landroid/system/OsConstants;->SEEK_SET:I

    invoke-static {v4, v2, v3, v0}, Landroid/system/Os;->lseek(Ljava/io/FileDescriptor;JI)J

    .line 985
    const/4 v0, 0x0

    invoke-static {v4, v0, v1}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_8a
    .catchall {:try_start_81 .. :try_end_8a} :catchall_47

    move-result-object v0

    .line 987
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V

    goto/16 :goto_5
.end method

.method private static drain()V
    .registers 4

    .prologue
    .line 438
    :cond_0
    :goto_0
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 439
    :try_start_3
    sget-object v2, Ldev/flexy/controlcenter/Backdrop;->pending:Ldev/flexy/controlcenter/Backdrop$Job;

    .line 440
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->pending:Ldev/flexy/controlcenter/Backdrop$Job;

    .line 441
    if-nez v2, :cond_f

    .line 442
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->running:Z

    .line 443
    monitor-exit v1

    return-void

    .line 445
    :cond_f
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_3c

    .line 447
    :try_start_10
    invoke-static {v2}, Ldev/flexy/controlcenter/Backdrop;->capture(Ldev/flexy/controlcenter/Backdrop$Job;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    .line 448
    iget v1, v2, Ldev/flexy/controlcenter/Backdrop$Job;->generation:I

    .line 449
    if-eqz v0, :cond_3f

    .line 450
    sget-object v3, Ldev/flexy/controlcenter/Backdrop;->MAIN:Landroid/os/Handler;

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop$$Lambda$2;->lambdaFactory$(ILdev/flexy/controlcenter/Backdrop$Snapshot;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_21} :catch_22

    goto :goto_0

    .line 467
    :catch_22
    move-exception v0

    .line 468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "backdrop: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Ldev/flexy/controlcenter/Backdrop$Job;->why:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 445
    :catchall_3c
    move-exception v0

    :try_start_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw v0

    .line 460
    :cond_3f
    :try_start_3f
    iget-boolean v0, v2, Ldev/flexy/controlcenter/Backdrop$Job;->keyguard:Z

    if-eqz v0, :cond_0

    .line 462
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ldev/flexy/controlcenter/Backdrop$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_3f .. :try_end_4c} :catch_22

    goto :goto_0
.end method

.method static dropEdge(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 618
    sget v0, Ldev/flexy/controlcenter/Backdrop;->edgeGen:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Backdrop;->edgeGen:I

    .line 619
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->publishEdge(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V

    .line 620
    return-void
.end method

.method private static due(Ljava/lang/String;)Z
    .registers 9

    .prologue
    .line 224
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 225
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->SAID_AT:Ljava/util/HashMap;

    monitor-enter v1

    .line 226
    :try_start_7
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->SAID_AT:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 227
    if-eqz v0, :cond_21

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_21

    const/4 v0, 0x0

    monitor-exit v1

    .line 229
    :goto_20
    return v0

    .line 228
    :cond_21
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->SAID_AT:Ljava/util/HashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    const/4 v0, 0x1

    monitor-exit v1

    goto :goto_20

    .line 230
    :catchall_2d
    move-exception v0

    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_2d

    throw v0
.end method

.method private static edgeDrain()V
    .registers 4

    .prologue
    .line 572
    :cond_0
    :goto_0
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 573
    :try_start_3
    sget-object v2, Ldev/flexy/controlcenter/Backdrop;->edgePending:Ldev/flexy/controlcenter/Backdrop$Job;

    .line 574
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->edgePending:Ldev/flexy/controlcenter/Backdrop$Job;

    .line 575
    if-nez v2, :cond_f

    .line 576
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->edgeRunning:Z

    .line 577
    monitor-exit v1

    return-void

    .line 579
    :cond_f
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_3c

    .line 581
    :try_start_10
    invoke-static {v2}, Ldev/flexy/controlcenter/Backdrop;->capture(Ldev/flexy/controlcenter/Backdrop$Job;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    .line 582
    iget v1, v2, Ldev/flexy/controlcenter/Backdrop$Job;->generation:I

    .line 583
    if-eqz v0, :cond_0

    .line 584
    sget-object v3, Ldev/flexy/controlcenter/Backdrop;->MAIN:Landroid/os/Handler;

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop$$Lambda$5;->lambdaFactory$(ILdev/flexy/controlcenter/Backdrop$Snapshot;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_21} :catch_22

    goto :goto_0

    .line 590
    :catch_22
    move-exception v0

    .line 591
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "backdrop edge: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Ldev/flexy/controlcenter/Backdrop$Job;->why:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 579
    :catchall_3c
    move-exception v0

    :try_start_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw v0
.end method

.method static endCycle()V
    .registers 1

    .prologue
    .line 355
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->cycleAsked:Z

    .line 356
    return-void
.end method

.method static failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 216
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->FAILED:Ljava/util/HashSet;

    monitor-enter v1

    .line 217
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->FAILED:Ljava/util/HashSet;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 220
    :goto_c
    return-void

    .line 218
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_25

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (logged once)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 218
    :catchall_25
    move-exception v0

    :try_start_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw v0
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 1263
    :goto_1
    if-eqz p0, :cond_f

    .line 1265
    :try_start_3
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 1266
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1267
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_e} :catch_10
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_e} :catch_16

    move-result-object v0

    .line 1273
    :cond_f
    :goto_f
    return-object v0

    .line 1268
    :catch_10
    move-exception v1

    .line 1263
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_1

    .line 1269
    :catch_16
    move-exception v1

    goto :goto_f
.end method

.method static fits(Landroid/view/View;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 344
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 345
    if-nez v1, :cond_6

    .line 350
    :cond_5
    :goto_5
    return v0

    .line 346
    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v2

    .line 347
    if-eqz v2, :cond_5

    .line 348
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 349
    invoke-virtual {v2, v3}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 350
    iget v4, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    if-ne v4, v2, :cond_5

    iget v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenW:I

    iget v4, v3, Landroid/graphics/Point;->x:I

    if-ne v2, v4, :cond_5

    iget v1, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenH:I

    iget v2, v3, Landroid/graphics/Point;->y:I

    if-ne v1, v2, :cond_5

    const/4 v0, 0x1

    goto :goto_5
.end method

.method static forget(Ljava/lang/String;)V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 315
    sget v0, Ldev/flexy/controlcenter/Backdrop;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Backdrop;->generation:I

    .line 316
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->cycleAsked:Z

    .line 317
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-nez v0, :cond_f

    .line 321
    :goto_e
    return-void

    .line 319
    :cond_f
    sput-object v1, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 320
    invoke-static {v1}, Ldev/flexy/controlcenter/Backdrop;->publish(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V

    goto :goto_e
.end method

.method static forgetScreen(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 329
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 330
    if-eqz v0, :cond_12

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-eqz v0, :cond_12

    .line 332
    sget v0, Ldev/flexy/controlcenter/Backdrop;->generation:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Backdrop;->generation:I

    .line 333
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->cycleAsked:Z

    .line 337
    :goto_11
    return-void

    .line 336
    :cond_12
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->forget(Ljava/lang/String;)V

    goto :goto_11
.end method

.method static gpuRender(Landroid/graphics/Bitmap;IIF)Landroid/graphics/Bitmap;
    .registers 14

    .prologue
    const/4 v8, 0x0

    const/4 v2, 0x1

    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 1112
    const-wide/16 v4, 0x300

    move v0, p1

    move v1, p2

    move v3, v2

    invoke-static/range {v0 .. v5}, Landroid/media/ImageReader;->newInstance(IIIIJ)Landroid/media/ImageReader;

    move-result-object v5

    .line 1114
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->renderer:Landroid/graphics/HardwareRenderer;

    .line 1115
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->renderNode:Landroid/graphics/RenderNode;

    .line 1116
    if-eqz v1, :cond_15

    if-nez v0, :cond_28

    .line 1117
    :cond_15
    new-instance v1, Landroid/graphics/HardwareRenderer;

    invoke-direct {v1}, Landroid/graphics/HardwareRenderer;-><init>()V

    .line 1118
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v3, "CCBackdrop"

    invoke-direct {v0, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    .line 1119
    invoke-virtual {v1, v0}, Landroid/graphics/HardwareRenderer;->setContentRoot(Landroid/graphics/RenderNode;)V

    .line 1120
    sput-object v1, Ldev/flexy/controlcenter/Backdrop;->renderer:Landroid/graphics/HardwareRenderer;

    .line 1121
    sput-object v0, Ldev/flexy/controlcenter/Backdrop;->renderNode:Landroid/graphics/RenderNode;

    .line 1125
    :cond_28
    :try_start_28
    invoke-virtual {v5}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/graphics/HardwareRenderer;->setSurface(Landroid/view/Surface;)V

    .line 1126
    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, p1, p2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1127
    cmpl-float v3, p3, v8

    if-lez v3, :cond_91

    .line 1129
    const/4 v3, 0x0

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float v4, p3, v4

    const v8, 0x3f13cd36

    div-float/2addr v4, v8

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1130
    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v3, v3, v4}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 1135
    :goto_4e
    invoke-virtual {v0, p1, p2}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v3

    .line 1136
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-static {v4, v8, p1, p2}, Ldev/flexy/controlcenter/Backdrop;->cover(IIII)Landroid/graphics/Matrix;

    move-result-object v4

    new-instance v8, Landroid/graphics/Paint;

    const/4 v9, 0x2

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v3, p0, v4, v8}, Landroid/graphics/RecordingCanvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1138
    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1139
    invoke-virtual {v1}, Landroid/graphics/HardwareRenderer;->createRenderRequest()Landroid/graphics/HardwareRenderer$FrameRenderRequest;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/graphics/HardwareRenderer$FrameRenderRequest;->setWaitForPresent(Z)Landroid/graphics/HardwareRenderer$FrameRenderRequest;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/HardwareRenderer$FrameRenderRequest;->syncAndDraw()I

    .line 1140
    invoke-virtual {v5}, Landroid/media/ImageReader;->acquireNextImage()Landroid/media/Image;
    :try_end_79
    .catchall {:try_start_28 .. :try_end_79} :catchall_96

    move-result-object v4

    .line 1142
    if-nez v4, :cond_b0

    .line 1155
    invoke-virtual {v0}, Landroid/graphics/RenderNode;->discardDisplayList()V

    .line 1157
    const/4 v0, 0x0

    :try_start_80
    invoke-virtual {v1, v0}, Landroid/graphics/HardwareRenderer;->setSurface(Landroid/view/Surface;)V
    :try_end_83
    .catch Ljava/lang/Throwable; {:try_start_80 .. :try_end_83} :catch_ad

    .line 1161
    :goto_83
    if-nez v2, :cond_8c

    .line 1164
    :try_start_85
    invoke-virtual {v1}, Landroid/graphics/HardwareRenderer;->destroy()V
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_88} :catch_104

    .line 1167
    :goto_88
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderer:Landroid/graphics/HardwareRenderer;

    .line 1168
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderNode:Landroid/graphics/RenderNode;

    .line 1170
    :cond_8c
    invoke-virtual {v5}, Landroid/media/ImageReader;->close()V

    move-object v0, v6

    .line 1148
    :goto_90
    return-object v0

    .line 1133
    :cond_91
    const/4 v3, 0x0

    :try_start_92
    invoke-virtual {v0, v3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_96

    goto :goto_4e

    .line 1155
    :catchall_96
    move-exception v2

    move-object v3, v2

    move v4, v7

    :goto_99
    invoke-virtual {v0}, Landroid/graphics/RenderNode;->discardDisplayList()V

    .line 1157
    const/4 v0, 0x0

    :try_start_9d
    invoke-virtual {v1, v0}, Landroid/graphics/HardwareRenderer;->setSurface(Landroid/view/Surface;)V
    :try_end_a0
    .catch Ljava/lang/Throwable; {:try_start_9d .. :try_end_a0} :catch_101

    .line 1161
    :goto_a0
    if-nez v4, :cond_a9

    .line 1164
    :try_start_a2
    invoke-virtual {v1}, Landroid/graphics/HardwareRenderer;->destroy()V
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_a2 .. :try_end_a5} :catch_10a

    .line 1167
    :goto_a5
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderer:Landroid/graphics/HardwareRenderer;

    .line 1168
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderNode:Landroid/graphics/RenderNode;

    .line 1170
    :cond_a9
    invoke-virtual {v5}, Landroid/media/ImageReader;->close()V

    .line 1171
    throw v3

    .line 1158
    :catch_ad
    move-exception v0

    move v2, v7

    .line 1159
    goto :goto_83

    .line 1144
    :cond_b0
    :try_start_b0
    invoke-virtual {v4}, Landroid/media/Image;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_f9

    move-result-object v8

    .line 1145
    if-nez v8, :cond_d1

    .line 1150
    :try_start_b6
    invoke-virtual {v4}, Landroid/media/Image;->close()V
    :try_end_b9
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_fe

    .line 1155
    invoke-virtual {v0}, Landroid/graphics/RenderNode;->discardDisplayList()V

    .line 1157
    const/4 v0, 0x0

    :try_start_bd
    invoke-virtual {v1, v0}, Landroid/graphics/HardwareRenderer;->setSurface(Landroid/view/Surface;)V
    :try_end_c0
    .catch Ljava/lang/Throwable; {:try_start_bd .. :try_end_c0} :catch_ce

    .line 1161
    :goto_c0
    if-nez v2, :cond_c9

    .line 1164
    :try_start_c2
    invoke-virtual {v1}, Landroid/graphics/HardwareRenderer;->destroy()V
    :try_end_c5
    .catch Ljava/lang/Throwable; {:try_start_c2 .. :try_end_c5} :catch_106

    .line 1167
    :goto_c5
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderer:Landroid/graphics/HardwareRenderer;

    .line 1168
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderNode:Landroid/graphics/RenderNode;

    .line 1170
    :cond_c9
    invoke-virtual {v5}, Landroid/media/ImageReader;->close()V

    move-object v0, v6

    .line 1145
    goto :goto_90

    .line 1158
    :catch_ce
    move-exception v0

    move v2, v7

    .line 1159
    goto :goto_c0

    .line 1146
    :cond_d1
    :try_start_d1
    sget-object v3, Landroid/graphics/ColorSpace$Named;->SRGB:Landroid/graphics/ColorSpace$Named;

    invoke-static {v3}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1147
    invoke-virtual {v8}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_de
    .catchall {:try_start_d1 .. :try_end_de} :catchall_f9

    .line 1150
    :try_start_de
    invoke-virtual {v4}, Landroid/media/Image;->close()V
    :try_end_e1
    .catchall {:try_start_de .. :try_end_e1} :catchall_fe

    .line 1155
    invoke-virtual {v0}, Landroid/graphics/RenderNode;->discardDisplayList()V

    .line 1157
    const/4 v0, 0x0

    :try_start_e5
    invoke-virtual {v1, v0}, Landroid/graphics/HardwareRenderer;->setSurface(Landroid/view/Surface;)V
    :try_end_e8
    .catch Ljava/lang/Throwable; {:try_start_e5 .. :try_end_e8} :catch_f6

    .line 1161
    :goto_e8
    if-nez v2, :cond_f1

    .line 1164
    :try_start_ea
    invoke-virtual {v1}, Landroid/graphics/HardwareRenderer;->destroy()V
    :try_end_ed
    .catch Ljava/lang/Throwable; {:try_start_ea .. :try_end_ed} :catch_108

    .line 1167
    :goto_ed
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderer:Landroid/graphics/HardwareRenderer;

    .line 1168
    sput-object v6, Ldev/flexy/controlcenter/Backdrop;->renderNode:Landroid/graphics/RenderNode;

    .line 1170
    :cond_f1
    invoke-virtual {v5}, Landroid/media/ImageReader;->close()V

    move-object v0, v3

    .line 1148
    goto :goto_90

    .line 1158
    :catch_f6
    move-exception v0

    move v2, v7

    .line 1159
    goto :goto_e8

    .line 1150
    :catchall_f9
    move-exception v3

    :try_start_fa
    invoke-virtual {v4}, Landroid/media/Image;->close()V

    .line 1151
    throw v3
    :try_end_fe
    .catchall {:try_start_fa .. :try_end_fe} :catchall_fe

    .line 1155
    :catchall_fe
    move-exception v3

    move v4, v2

    goto :goto_99

    .line 1158
    :catch_101
    move-exception v0

    move v4, v7

    .line 1159
    goto :goto_a0

    .line 1165
    :catch_104
    move-exception v0

    goto :goto_88

    :catch_106
    move-exception v0

    goto :goto_c5

    :catch_108
    move-exception v0

    goto :goto_ed

    :catch_10a
    move-exception v0

    goto :goto_a5
.end method

.method static init(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 243
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 245
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x43c48000    # 393.0f

    div-float/2addr v0, v1

    .line 246
    const/high16 v1, 0x40d00000    # 6.5f

    mul-float/2addr v0, v1

    sput v0, Ldev/flexy/controlcenter/Backdrop;->sigmaPx:F

    .line 247
    return-void
.end method

.method static synthetic lambda$aospCapture$5([Ljava/lang/Object;ILjava/util/concurrent/CountDownLatch;)V
    .registers 6

    .prologue
    .line 731
    const/4 v0, 0x0

    const/high16 v1, 0x3e800000    # 0.25f

    :try_start_3
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->shadeLayers()[Landroid/view/SurfaceControl;

    move-result-object v2

    invoke-static {p1, v1, v2, p0}, Ldev/flexy/controlcenter/Backdrop;->sendCaptureDisplay(IF[Landroid/view/SurfaceControl;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p0, v0
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_d} :catch_11
    .catchall {:try_start_3 .. :try_end_d} :catchall_1b

    .line 735
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 737
    :goto_10
    return-void

    .line 732
    :catch_11
    move-exception v0

    .line 733
    :try_start_12
    const-string v1, "backdrop: captureDisplay"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_1b

    .line 735
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_10

    :catchall_1b
    move-exception v0

    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 736
    throw v0
.end method

.method static synthetic lambda$drain$1(ILdev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 3

    .prologue
    .line 451
    sget v0, Ldev/flexy/controlcenter/Backdrop;->generation:I

    if-eq p0, v0, :cond_5

    .line 459
    :goto_4
    return-void

    .line 458
    :cond_5
    invoke-static {p1}, Ldev/flexy/controlcenter/Backdrop;->publish(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V

    goto :goto_4
.end method

.method static synthetic lambda$drain$2()V
    .registers 1

    .prologue
    .line 463
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 464
    if-eqz v0, :cond_d

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-nez v0, :cond_d

    const-string v0, "keyguard, nothing usable"

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->forget(Ljava/lang/String;)V

    .line 465
    :cond_d
    return-void
.end method

.method static synthetic lambda$edgeDrain$4(ILdev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 3

    .prologue
    .line 586
    sget v0, Ldev/flexy/controlcenter/Backdrop;->edgeGen:I

    if-eq p0, v0, :cond_5

    .line 588
    :goto_4
    return-void

    .line 587
    :cond_5
    invoke-static {p1}, Ldev/flexy/controlcenter/Backdrop;->publishEdge(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V

    goto :goto_4
.end method

.method static synthetic lambda$request$0()V
    .registers 0

    .prologue
    .line 420
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->drain()V

    return-void
.end method

.method static synthetic lambda$requestEdge$3()V
    .registers 0

    .prologue
    .line 562
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->edgeDrain()V

    return-void
.end method

.method static listen(Ldev/flexy/controlcenter/Backdrop$Listener;)V
    .registers 3

    .prologue
    .line 269
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->unlisten(Ldev/flexy/controlcenter/Backdrop$Listener;)V

    .line 270
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 272
    if-eqz v0, :cond_14

    invoke-interface {p0, v0}, Ldev/flexy/controlcenter/Backdrop$Listener;->onBackdrop(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V

    .line 273
    :cond_14
    return-void
.end method

.method static listenEdge(Ldev/flexy/controlcenter/Backdrop$EdgeListener;)V
    .registers 3

    .prologue
    .line 513
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_27

    .line 514
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Backdrop$EdgeListener;

    .line 515
    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 513
    :cond_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 516
    :cond_24
    if-ne v0, p0, :cond_20

    .line 519
    :goto_26
    return-void

    .line 518
    :cond_27
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26
.end method

.method private static lit(Landroid/graphics/Bitmap;)Z
    .registers 9

    .prologue
    const/16 v7, 0x8

    const/4 v1, 0x0

    .line 1075
    move v3, v1

    move v0, v1

    .line 1076
    :goto_5
    if-ge v3, v7, :cond_48

    move v2, v1

    .line 1077
    :goto_8
    if-ge v2, v7, :cond_44

    .line 1078
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    mul-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x10

    mul-int/lit8 v5, v3, 0x2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    mul-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x10

    invoke-virtual {p0, v4, v5}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    .line 1079
    shr-int/lit8 v5, v4, 0x10

    and-int/lit16 v5, v5, 0xff

    mul-int/lit8 v5, v5, 0x36

    shr-int/lit8 v6, v4, 0x8

    and-int/lit16 v6, v6, 0xff

    mul-int/lit16 v6, v6, 0xb7

    add-int/2addr v5, v6

    and-int/lit16 v6, v4, 0xff

    mul-int/lit8 v6, v6, 0x13

    add-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x8

    .line 1080
    ushr-int/lit8 v4, v4, 0x18

    if-le v4, v7, :cond_41

    const/4 v4, 0x6

    if-le v5, v4, :cond_41

    add-int/lit8 v0, v0, 0x1

    .line 1077
    :cond_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 1076
    :cond_44
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_5

    .line 1083
    :cond_48
    const/4 v2, 0x7

    if-lt v0, v2, :cond_4d

    const/4 v0, 0x1

    :goto_4c
    return v0

    :cond_4d
    move v0, v1

    goto :goto_4c
.end method

.method private static varargs method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class",
            "<*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .prologue
    .line 1256
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    .line 1258
    :goto_4
    return-object v0

    .line 1257
    :catch_5
    move-exception v0

    .line 1258
    const/4 v0, 0x0

    goto :goto_4
.end method

.method private static overlay(I)Z
    .registers 2

    .prologue
    .line 806
    const/16 v0, 0x7d0

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7f8

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7f9

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7e1

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7de

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7e3

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7e8

    if-eq p0, v0, :cond_20

    const/16 v0, 0x7e4

    if-ne p0, v0, :cond_22

    :cond_20
    const/4 v0, 0x1

    :goto_21
    return v0

    :cond_22
    const/4 v0, 0x0

    goto :goto_21
.end method

.method private static publish(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 4

    .prologue
    .line 474
    sput-object p0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 475
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_b
    if-ltz v1, :cond_31

    .line 476
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Backdrop$Listener;

    .line 477
    if-nez v0, :cond_26

    .line 478
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 475
    :goto_22
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_b

    .line 482
    :cond_26
    :try_start_26
    invoke-interface {v0, p0}, Ldev/flexy/controlcenter/Backdrop$Listener;->onBackdrop(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_26 .. :try_end_29} :catch_2a

    goto :goto_22

    .line 483
    :catch_2a
    move-exception v0

    .line 484
    const-string v2, "backdrop listener"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_22

    .line 487
    :cond_31
    return-void
.end method

.method private static publishEdge(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 4

    .prologue
    .line 598
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2f

    .line 599
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Backdrop$EdgeListener;

    .line 600
    if-nez v0, :cond_24

    .line 601
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 598
    :goto_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 605
    :cond_24
    :try_start_24
    invoke-interface {v0, p0}, Ldev/flexy/controlcenter/Backdrop$EdgeListener;->onEdge(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_20

    .line 606
    :catch_28
    move-exception v0

    .line 607
    const-string v2, "edge listener"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_20

    .line 610
    :cond_2f
    return-void
.end method

.method private static readAll(Ljava/io/FileDescriptor;[I)[B
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/high16 v12, 0x4000000

    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 1001
    const/high16 v0, 0x100000

    new-array v2, v0, [B

    .line 1003
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x7d0

    add-long/2addr v4, v6

    .line 1004
    const/4 v0, 0x1

    new-array v6, v0, [Landroid/system/StructPollfd;

    new-instance v0, Landroid/system/StructPollfd;

    invoke-direct {v0}, Landroid/system/StructPollfd;-><init>()V

    aput-object v0, v6, v1

    .line 1005
    aget-object v0, v6, v1

    iput-object p0, v0, Landroid/system/StructPollfd;->fd:Ljava/io/FileDescriptor;

    .line 1006
    aget-object v0, v6, v1

    sget v7, Landroid/system/OsConstants;->POLLIN:I

    int-to-short v7, v7

    iput-short v7, v0, Landroid/system/StructPollfd;->events:S

    move v0, v1

    .line 1008
    :goto_25
    array-length v7, v2

    if-ne v0, v7, :cond_38

    .line 1009
    array-length v7, v2

    if-lt v7, v12, :cond_2d

    move-object v2, v3

    .line 1022
    :goto_2c
    return-object v2

    .line 1010
    :cond_2d
    array-length v7, v2

    mul-int/lit8 v7, v7, 0x2

    invoke-static {v12, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v2, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    .line 1012
    :cond_38
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long v8, v4, v8

    .line 1013
    const-wide/16 v10, 0x0

    cmp-long v7, v8, v10

    if-gtz v7, :cond_46

    move-object v2, v3

    goto :goto_2c

    .line 1014
    :cond_46
    aget-object v7, v6, v1

    iput-short v1, v7, Landroid/system/StructPollfd;->revents:S

    .line 1015
    long-to-int v7, v8

    invoke-static {v6, v7}, Landroid/system/Os;->poll([Landroid/system/StructPollfd;I)I

    move-result v7

    if-gtz v7, :cond_53

    move-object v2, v3

    goto :goto_2c

    .line 1016
    :cond_53
    array-length v7, v2

    sub-int/2addr v7, v0

    invoke-static {p0, v2, v0, v7}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;[BII)I

    move-result v7

    .line 1017
    if-gtz v7, :cond_5f

    .line 1020
    if-nez v0, :cond_61

    move-object v2, v3

    goto :goto_2c

    .line 1018
    :cond_5f
    add-int/2addr v0, v7

    .line 1019
    goto :goto_25

    .line 1021
    :cond_61
    aput v0, p1, v1

    goto :goto_2c
.end method

.method static refreshTooSoon()Z
    .registers 4

    .prologue
    .line 239
    sget-boolean v0, Ldev/flexy/controlcenter/Backdrop;->cycleAsked:Z

    if-eqz v0, :cond_13

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/Backdrop;->cycleAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x96

    cmp-long v0, v0, v2

    if-gez v0, :cond_13

    const/4 v0, 0x1

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method static request(Landroid/view/View;ZZLjava/lang/String;)V
    .registers 16

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 383
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 421
    :cond_8
    :goto_8
    return-void

    .line 384
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 385
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 386
    if-nez v0, :cond_c1

    .line 387
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    move-object v4, v0

    .line 389
    :goto_20
    if-eqz v4, :cond_8

    .line 390
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 391
    invoke-virtual {v4}, Landroid/view/Display;->getRotation()I

    move-result v5

    .line 392
    sget-boolean v0, Ldev/flexy/controlcenter/Backdrop;->cycleAsked:Z

    if-eqz v0, :cond_ac

    sget-boolean v0, Ldev/flexy/controlcenter/Backdrop;->cycleKeyguard:Z

    if-ne v0, p1, :cond_ac

    sget v0, Ldev/flexy/controlcenter/Backdrop;->cycleRotation:I

    if-ne v0, v5, :cond_ac

    move v0, v2

    .line 393
    :goto_37
    if-eqz v0, :cond_45

    if-eqz p2, :cond_8

    sget-wide v8, Ldev/flexy/controlcenter/Backdrop;->cycleAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x96

    cmp-long v0, v8, v10

    if-ltz v0, :cond_8

    .line 394
    :cond_45
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->current:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 395
    if-nez p2, :cond_5d

    if-eqz v0, :cond_5d

    iget v3, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    if-ne v3, v5, :cond_5d

    iget-boolean v3, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-ne v3, p1, :cond_5d

    iget-wide v8, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->uptime:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x78

    cmp-long v0, v8, v10

    if-ltz v0, :cond_8

    .line 399
    :cond_5d
    sget v0, Ldev/flexy/controlcenter/Backdrop;->captures:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Backdrop;->captures:I

    .line 400
    sput-boolean v2, Ldev/flexy/controlcenter/Backdrop;->cycleAsked:Z

    .line 401
    sput-boolean p1, Ldev/flexy/controlcenter/Backdrop;->cycleKeyguard:Z

    .line 402
    sput v5, Ldev/flexy/controlcenter/Backdrop;->cycleRotation:I

    .line 403
    sput-wide v6, Ldev/flexy/controlcenter/Backdrop;->cycleAt:J

    .line 404
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 405
    invoke-virtual {v4, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 406
    new-instance v3, Ldev/flexy/controlcenter/Backdrop$Job;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Ldev/flexy/controlcenter/Backdrop$Job;-><init>(Ldev/flexy/controlcenter/Backdrop$1;)V

    .line 407
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_ae

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :goto_83
    iput-object v0, v3, Ldev/flexy/controlcenter/Backdrop$Job;->ctx:Landroid/content/Context;

    .line 408
    invoke-virtual {v4}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/Backdrop$Job;->displayId:I

    .line 409
    iget v0, v2, Landroid/graphics/Point;->x:I

    iput v0, v3, Ldev/flexy/controlcenter/Backdrop$Job;->w:I

    .line 410
    iget v0, v2, Landroid/graphics/Point;->y:I

    iput v0, v3, Ldev/flexy/controlcenter/Backdrop$Job;->h:I

    .line 411
    iput v5, v3, Ldev/flexy/controlcenter/Backdrop$Job;->rotation:I

    .line 412
    iput-boolean p1, v3, Ldev/flexy/controlcenter/Backdrop$Job;->keyguard:Z

    .line 413
    iput-object p3, v3, Ldev/flexy/controlcenter/Backdrop$Job;->why:Ljava/lang/String;

    .line 414
    sget v0, Ldev/flexy/controlcenter/Backdrop;->generation:I

    iput v0, v3, Ldev/flexy/controlcenter/Backdrop$Job;->generation:I

    .line 415
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 416
    :try_start_a0
    sput-object v3, Ldev/flexy/controlcenter/Backdrop;->pending:Ldev/flexy/controlcenter/Backdrop$Job;

    .line 417
    sget-boolean v0, Ldev/flexy/controlcenter/Backdrop;->running:Z

    if-eqz v0, :cond_b0

    monitor-exit v1

    goto/16 :goto_8

    .line 419
    :catchall_a9
    move-exception v0

    monitor-exit v1
    :try_end_ab
    .catchall {:try_start_a0 .. :try_end_ab} :catchall_a9

    throw v0

    :cond_ac
    move v0, v3

    .line 392
    goto :goto_37

    :cond_ae
    move-object v0, v1

    .line 407
    goto :goto_83

    .line 418
    :cond_b0
    const/4 v0, 0x1

    :try_start_b1
    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->running:Z

    .line 419
    monitor-exit v1
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_a9

    .line 420
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->worker()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/Backdrop$$Lambda$1;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_8

    :cond_c1
    move-object v4, v0

    goto/16 :goto_20
.end method

.method static requestEdge(Landroid/view/View;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 537
    if-nez p0, :cond_3

    .line 566
    :cond_2
    :goto_2
    return-void

    .line 539
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 540
    invoke-virtual {p0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 541
    if-nez v0, :cond_7e

    .line 542
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    move-object v2, v0

    .line 544
    :goto_1b
    if-eqz v2, :cond_2

    .line 545
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 546
    invoke-virtual {v2, v3}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 547
    new-instance v4, Ldev/flexy/controlcenter/Backdrop$Job;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Ldev/flexy/controlcenter/Backdrop$Job;-><init>(Ldev/flexy/controlcenter/Backdrop$1;)V

    .line 548
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_6c

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :goto_35
    iput-object v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->ctx:Landroid/content/Context;

    .line 549
    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    iput v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->displayId:I

    .line 550
    iget v0, v3, Landroid/graphics/Point;->x:I

    iput v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->w:I

    .line 551
    iget v0, v3, Landroid/graphics/Point;->y:I

    iput v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->h:I

    .line 552
    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v0

    iput v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->rotation:I

    .line 553
    const/4 v0, 0x0

    iput-boolean v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->keyguard:Z

    .line 554
    const/4 v0, 0x1

    iput-boolean v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->edge:Z

    .line 555
    iput-object p1, v4, Ldev/flexy/controlcenter/Backdrop$Job;->why:Ljava/lang/String;

    .line 556
    sget v0, Ldev/flexy/controlcenter/Backdrop;->edgeGen:I

    iput v0, v4, Ldev/flexy/controlcenter/Backdrop$Job;->generation:I

    .line 557
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_5a} :catch_65

    .line 558
    :try_start_5a
    sput-object v4, Ldev/flexy/controlcenter/Backdrop;->edgePending:Ldev/flexy/controlcenter/Backdrop$Job;

    .line 559
    sget-boolean v0, Ldev/flexy/controlcenter/Backdrop;->edgeRunning:Z

    if-eqz v0, :cond_6e

    monitor-exit v1

    goto :goto_2

    .line 561
    :catchall_62
    move-exception v0

    monitor-exit v1
    :try_end_64
    .catchall {:try_start_5a .. :try_end_64} :catchall_62

    :try_start_64
    throw v0
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_65} :catch_65

    .line 563
    :catch_65
    move-exception v0

    .line 564
    const-string v1, "backdrop: edge request"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_6c
    move-object v0, v1

    .line 548
    goto :goto_35

    .line 560
    :cond_6e
    const/4 v0, 0x1

    :try_start_6f
    sput-boolean v0, Ldev/flexy/controlcenter/Backdrop;->edgeRunning:Z

    .line 561
    monitor-exit v1
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_62

    .line 562
    :try_start_72
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->worker()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/Backdrop$$Lambda$4;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_7d} :catch_65

    goto :goto_2

    :cond_7e
    move-object v2, v0

    goto :goto_1b
.end method

.method static semBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    .line 1242
    :try_start_0
    const-string v0, "com.samsung.android.graphics.SemGfxImageFilter"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1243
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1244
    const-string v2, "setBlurRadius"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1245
    const-string v2, "applyToBitmap"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_49} :catch_4a

    .line 1248
    :goto_49
    return-object v0

    .line 1246
    :catch_4a
    move-exception v0

    .line 1247
    const-string v1, "backdrop: SemGfxImageFilter"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1248
    const/4 v0, 0x0

    goto :goto_49
.end method

.method static semScreenshot(IIII)Landroid/graphics/Bitmap;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v10, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 700
    const-string v0, "com.samsung.android.view.SemWindowManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 701
    const-string v1, "getInstance"

    new-array v2, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 702
    const-string v2, "screenshot"

    const/16 v3, 0x9

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v7

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v8

    const-class v4, Landroid/graphics/Rect;

    aput-object v4, v3, v9

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v10

    const/4 v4, 0x5

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x6

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x7

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/16 v4, 0x8

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 704
    if-eqz v2, :cond_96

    .line 705
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v7

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v8

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    aput-object v3, v0, v9

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v10

    const/4 v3, 0x5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v3

    const/4 v3, 0x6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v0, v3

    const/4 v3, 0x7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v3

    const/16 v3, 0x8

    .line 706
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v0, v3

    .line 705
    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 718
    :goto_95
    return-object v0

    .line 708
    :cond_96
    const-string v2, "screenshot"

    const/16 v3, 0x8

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v7

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v8

    const-class v4, Landroid/graphics/Rect;

    aput-object v4, v3, v9

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v10

    const/4 v4, 0x5

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x6

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x7

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 710
    if-eqz v2, :cond_104

    .line 711
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v7

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v8

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    aput-object v3, v0, v9

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v10

    const/4 v3, 0x5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v3

    const/4 v3, 0x6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v0, v3

    const/4 v3, 0x7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_95

    .line 713
    :cond_104
    const-string v2, "screenshot"

    const/4 v3, 0x7

    new-array v3, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v7

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v8

    const-class v4, Landroid/graphics/Rect;

    aput-object v4, v3, v9

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v10

    const/4 v4, 0x5

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x6

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 715
    if-eqz v0, :cond_165

    .line 716
    const/4 v2, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v8

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    aput-object v3, v2, v9

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v10

    const/4 v3, 0x5

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto/16 :goto_95

    .line 718
    :cond_165
    const/4 v0, 0x0

    goto/16 :goto_95
.end method

.method static sendCaptureDisplay(IF[Landroid/view/SurfaceControl;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v11, 0x3

    const/4 v2, 0x0

    const/4 v10, 0x1

    const/4 v4, 0x0

    .line 775
    const-string v0, "android.view.IWindowManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 777
    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v6, v5

    move v3, v4

    move-object v1, v2

    :goto_11
    if-ge v3, v6, :cond_32

    aget-object v0, v5, v3

    .line 778
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 779
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "captureDisplay"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e0

    array-length v8, v7

    if-ne v8, v11, :cond_e0

    aget-object v7, v7, v4

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_e0

    .line 777
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    move-object v1, v0

    goto :goto_11

    .line 781
    :cond_32
    if-nez v1, :cond_36

    move-object v0, v2

    .line 801
    :goto_35
    return-object v0

    .line 782
    :cond_36
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    aget-object v0, v0, v10

    .line 783
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    .line 784
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "$Builder"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 785
    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 787
    :try_start_67
    const-string v6, "setFrameScale"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    sget-object v9, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v9, v7, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_82
    .catch Ljava/lang/NoSuchMethodException; {:try_start_67 .. :try_end_82} :catch_de

    .line 791
    :goto_82
    if-eqz p2, :cond_9a

    array-length v6, p2

    if-lez v6, :cond_9a

    .line 792
    const-string v6, "setExcludeLayers"

    new-array v7, v10, [Ljava/lang/Class;

    const-class v8, [Landroid/view/SurfaceControl;

    aput-object v8, v7, v4

    invoke-virtual {v0, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v10, [Ljava/lang/Object;

    aput-object p2, v7, v4

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 794
    :cond_9a
    const-string v6, "build"

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 795
    const-string v0, "createSyncCaptureListener"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 796
    const-string v6, "android.view.WindowManagerGlobal"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "getWindowManagerService"

    new-array v8, v4, [Ljava/lang/Class;

    .line 797
    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 798
    new-array v6, v11, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    aput-object v5, v6, v10

    const/4 v4, 0x2

    aput-object v0, v6, v4

    invoke-virtual {v1, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    aput-object v3, p3, v10

    goto/16 :goto_35

    .line 788
    :catch_de
    move-exception v6

    goto :goto_82

    :cond_e0
    move-object v0, v1

    goto/16 :goto_2e
.end method

.method static setPointScale(F)V
    .registers 2

    .prologue
    .line 254
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_a

    const/high16 v0, 0x40d00000    # 6.5f

    mul-float/2addr v0, p0

    sput v0, Ldev/flexy/controlcenter/Backdrop;->sigmaPx:F

    .line 255
    :cond_a
    return-void
.end method

.method static shadeLayers()[Landroid/view/SurfaceControl;
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 822
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 824
    :try_start_6
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 825
    const-string v0, "getInstance"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 826
    const-string v0, "mLock"

    invoke-static {v5, v3, v0}, Ldev/flexy/controlcenter/Backdrop;->field(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 829
    if-eqz v0, :cond_72

    move-object v1, v0

    :goto_26
    monitor-enter v1
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_27} :catch_77

    .line 830
    :try_start_27
    new-instance v6, Ljava/util/ArrayList;

    const-string v0, "mRoots"

    invoke-static {v5, v3, v0}, Ldev/flexy/controlcenter/Backdrop;->field(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 831
    new-instance v7, Ljava/util/ArrayList;

    const-string v0, "mParams"

    invoke-static {v5, v3, v0}, Ldev/flexy/controlcenter/Backdrop;->field(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 832
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_27 .. :try_end_42} :catchall_74

    .line 833
    :try_start_42
    const-string v0, "android.view.ViewRootImpl"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSurfaceControl"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    move v1, v2

    .line 834
    :goto_52
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_7d

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_7d

    .line 835
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager$LayoutParams;

    .line 836
    if-eqz v0, :cond_6e

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->overlay(I)Z
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_6b} :catch_77

    move-result v0

    if-nez v0, :cond_86

    .line 834
    :cond_6e
    :goto_6e
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_52

    :cond_72
    move-object v1, v3

    .line 829
    goto :goto_26

    .line 832
    :catchall_74
    move-exception v0

    :try_start_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_74

    :try_start_76
    throw v0
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_76 .. :try_end_77} :catch_77

    .line 840
    :catch_77
    move-exception v0

    .line 841
    const-string v1, "backdrop: shade layers"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 843
    :cond_7d
    new-array v0, v2, [Landroid/view/SurfaceControl;

    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/view/SurfaceControl;

    return-object v0

    .line 837
    :cond_86
    :try_start_86
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl;

    .line 838
    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v5

    if-eqz v5, :cond_6e

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9e
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_9e} :catch_77

    goto :goto_6e
.end method

.method static unlisten(Ldev/flexy/controlcenter/Backdrop$Listener;)V
    .registers 3

    .prologue
    .line 276
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_26

    .line 277
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Backdrop$Listener;

    .line 278
    if-eqz v0, :cond_1d

    if-ne v0, p0, :cond_22

    :cond_1d
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 276
    :cond_22
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 280
    :cond_26
    return-void
.end method

.method static unlistenEdge(Ldev/flexy/controlcenter/Backdrop$EdgeListener;)V
    .registers 3

    .prologue
    .line 523
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_26

    .line 524
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Backdrop$EdgeListener;

    .line 525
    if-eqz v0, :cond_1d

    if-ne v0, p0, :cond_22

    :cond_1d
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->EDGE:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 523
    :cond_22
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 527
    :cond_26
    return-void
.end method

.method static wallpaper(Landroid/content/Context;ZIII[Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 15

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 856
    invoke-static {p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v4

    .line 858
    if-eqz p1, :cond_13f

    .line 860
    const/4 v3, 0x2

    :try_start_a
    invoke-virtual {v4, v3}, Landroid/app/WallpaperManager;->getWallpaperId(I)I
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_d} :catch_5a

    move-result v3

    if-lez v3, :cond_13c

    :goto_10
    move v3, v0

    .line 868
    :goto_11
    :try_start_11
    const-class v0, Landroid/app/WallpaperManager;

    const-string v5, "semGetScreenshotFileDescriptor"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-class v8, Landroid/os/Bundle;

    aput-object v8, v6, v7

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 870
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x1

    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->currentUser()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x2

    const/4 v7, 0x0

    aput-object v7, v5, v6

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/ParcelFileDescriptor;

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->decode(Landroid/os/ParcelFileDescriptor;II)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 872
    if-eqz v0, :cond_63

    .line 873
    const/4 v5, 0x0

    const-string v6, "wallpaper:sem"

    aput-object v6, p5, v5
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_59} :catch_5d

    .line 930
    :goto_59
    return-object v0

    .line 863
    :catch_5a
    move-exception v0

    move v3, v1

    goto :goto_11

    .line 876
    :catch_5d
    move-exception v0

    .line 877
    const-string v5, "backdrop: semGetScreenshotFileDescriptor"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 879
    :cond_63
    if-ne v3, v1, :cond_b3

    .line 881
    const/4 v0, 0x1

    :try_start_66
    invoke-static {p4, v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->semScreenshot(IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 882
    if-eqz v0, :cond_77

    .line 883
    const/4 v1, 0x0

    const-string v5, "wallpaper:sem-layer"

    aput-object v5, p5, v1
    :try_end_75
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_75} :catch_76

    goto :goto_59

    .line 886
    :catch_76
    move-exception v0

    .line 889
    :cond_77
    :try_start_77
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getWindowManagerService"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    .line 890
    invoke-virtual {v0, v1, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 891
    const-string v1, "android.view.IWindowManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v5, "screenshotWallpaper"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Class;

    .line 892
    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 891
    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 893
    if-eqz v0, :cond_b3

    .line 894
    const/4 v1, 0x0

    const-string v5, "wallpaper:wm"

    aput-object v5, p5, v1
    :try_end_b1
    .catch Ljava/lang/Throwable; {:try_start_77 .. :try_end_b1} :catch_b2

    goto :goto_59

    .line 897
    :catch_b2
    move-exception v0

    .line 901
    :cond_b3
    :try_start_b3
    invoke-virtual {v4, v3}, Landroid/app/WallpaperManager;->getWallpaperFile(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->decode(Landroid/os/ParcelFileDescriptor;II)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Backdrop;->accept(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 902
    if-eqz v0, :cond_cd

    .line 903
    const/4 v1, 0x0

    const-string v5, "wallpaper:file"

    aput-object v5, p5, v1
    :try_end_c6
    .catch Ljava/lang/Throwable; {:try_start_b3 .. :try_end_c6} :catch_c7

    goto :goto_59

    .line 906
    :catch_c7
    move-exception v0

    .line 907
    const-string v1, "backdrop: getWallpaperFile"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 910
    :cond_cd
    :try_start_cd
    invoke-virtual {v4, v3}, Landroid/app/WallpaperManager;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 911
    if-nez v0, :cond_13a

    invoke-virtual {v4}, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    move-object v1, v0

    .line 912
    :goto_d8
    if-eqz v1, :cond_135

    .line 913
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 914
    const/4 v3, 0x1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v5, 0x1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 915
    int-to-float v6, p2

    int-to-float v7, v3

    div-float/2addr v6, v7

    int-to-float v7, p3

    int-to-float v8, v5

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 916
    int-to-float v3, v3

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v5, v5

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 917
    sub-int v6, p2, v3

    div-int/lit8 v6, v6, 0x2

    sub-int v7, p3, v5

    div-int/lit8 v7, v7, 0x2

    sub-int v8, p2, v3

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v3, v8

    sub-int v8, p3, v5

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v5, v8

    invoke-virtual {v1, v6, v7, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 918
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_125
    .catch Ljava/lang/Throwable; {:try_start_cd .. :try_end_125} :catch_12f

    .line 921
    :try_start_125
    invoke-virtual {v4}, Landroid/app/WallpaperManager;->forgetLoadedWallpaper()V
    :try_end_128
    .catch Ljava/lang/Throwable; {:try_start_125 .. :try_end_128} :catch_138

    .line 924
    :goto_128
    const/4 v1, 0x0

    :try_start_129
    const-string v3, "wallpaper:drawable"

    aput-object v3, p5, v1
    :try_end_12d
    .catch Ljava/lang/Throwable; {:try_start_129 .. :try_end_12d} :catch_12f

    goto/16 :goto_59

    .line 927
    :catch_12f
    move-exception v0

    .line 928
    const-string v1, "backdrop: wallpaper drawable"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Backdrop;->failOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_135
    move-object v0, v2

    .line 930
    goto/16 :goto_59

    .line 922
    :catch_138
    move-exception v1

    goto :goto_128

    :cond_13a
    move-object v1, v0

    goto :goto_d8

    :cond_13c
    move v0, v1

    goto/16 :goto_10

    :cond_13f
    move v3, v1

    goto/16 :goto_11
.end method

.method private static worker()Landroid/os/Handler;
    .registers 4

    .prologue
    .line 424
    sget-object v1, Ldev/flexy/controlcenter/Backdrop;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 425
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1d

    .line 426
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "CCBackdrop"

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 427
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 428
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Ldev/flexy/controlcenter/Backdrop;->worker:Landroid/os/Handler;

    .line 430
    :cond_1d
    sget-object v0, Ldev/flexy/controlcenter/Backdrop;->worker:Landroid/os/Handler;

    monitor-exit v1

    return-object v0

    .line 431
    :catchall_21
    move-exception v0

    monitor-exit v1
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v0
.end method
