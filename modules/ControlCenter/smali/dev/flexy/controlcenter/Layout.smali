.class final Ldev/flexy/controlcenter/Layout;
.super Ljava/lang/Object;
.source "Layout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Layout$Placement;,
        Ldev/flexy/controlcenter/Layout$Spot;
    }
.end annotation


# static fields
.field static final COLS:I = 0x4

.field static final KEY:Ljava/lang/String; = "layout"

.field static final L_COLS:I = 0x8

.field static final L_ROWS:I = 0x4

.field private static final MAX_PAGES:I = 0x18

.field private static final MAX_PER_PAGE:I = 0x20

.field private static final PREFS:Ljava/lang/String; = "controlcenter_layout"

.field static final ROWS:I = 0x8

.field static final VERSION:I = 0x2


# instance fields
.field final pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Layout$Placement;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    return-void
.end method

.method static defaults()Ldev/flexy/controlcenter/Layout;
    .registers 16

    .prologue
    const/4 v15, 0x3

    const/4 v14, 0x4

    const/4 v2, 0x0

    const/4 v4, 0x2

    const/4 v13, 0x1

    .line 74
    new-instance v11, Ldev/flexy/controlcenter/Layout;

    invoke-direct {v11}, Ldev/flexy/controlcenter/Layout;-><init>()V

    .line 75
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 76
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v1, "connectivity"

    move v3, v2

    move v5, v4

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "nowplaying"

    move v7, v4

    move v8, v2

    move v9, v4

    move v10, v4

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "rotation"

    move v7, v2

    move v8, v4

    move v9, v13

    move v10, v13

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "silent"

    move v7, v13

    move v8, v4

    move v9, v13

    move v10, v13

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "brightness"

    move v7, v4

    move v8, v4

    move v9, v13

    move v10, v4

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "volume"

    move v7, v15

    move v8, v4

    move v9, v13

    move v10, v4

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v1, "focus"

    move v3, v15

    move v5, v13

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "flashlight"

    move v7, v2

    move v8, v14

    move v9, v13

    move v10, v13

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "timer"

    move v7, v13

    move v8, v14

    move v9, v13

    move v10, v13

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance v5, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v6, "calculator"

    move v7, v4

    move v8, v14

    move v9, v13

    move v10, v13

    invoke-direct/range {v5 .. v10}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    new-instance v3, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v4, "camera"

    move v5, v15

    move v6, v14

    move v7, v13

    move v8, v13

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v1, "mirroring"

    const/4 v3, 0x5

    move v4, v13

    move v5, v13

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    new-instance v3, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v4, "scanner"

    const/4 v6, 0x5

    move v5, v13

    move v7, v13

    move v8, v13

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object v0, v11, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 93
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v1, "nowplaying"

    const/16 v5, 0x8

    move v3, v2

    move v4, v14

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    iget-object v0, v11, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 96
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v1, "connectivity"

    const/16 v5, 0x8

    move v3, v2

    move v4, v14

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v0, v11, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    return-object v11
.end method

.method static fromJson(Ljava/lang/String;)Ldev/flexy/controlcenter/Layout;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 385
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 390
    :cond_9
    :goto_9
    return-object v0

    .line 387
    :cond_a
    :try_start_a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->parse(Lorg/json/JSONObject;)Ldev/flexy/controlcenter/Layout;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_12} :catch_14

    move-result-object v0

    goto :goto_9

    .line 388
    :catch_14
    move-exception v1

    .line 389
    const-string v2, "layout parse"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method

.method private static landCount([[ZI)I
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 330
    move v3, p1

    move v0, v2

    .line 331
    :goto_3
    add-int/lit8 v1, p1, 0x4

    if-ge v3, v1, :cond_1a

    move v1, v2

    .line 332
    :goto_8
    const/4 v4, 0x4

    if-ge v1, v4, :cond_16

    .line 333
    aget-object v4, p0, v3

    aget-boolean v4, v4, v1

    if-eqz v4, :cond_13

    add-int/lit8 v0, v0, 0x1

    .line 332
    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 331
    :cond_16
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_3

    .line 336
    :cond_1a
    return v0
.end method

.method private static landFirst([[ZLdev/flexy/controlcenter/Layout$Spot;IIII)Z
    .registers 11

    .prologue
    const/4 v0, 0x0

    .line 342
    move v2, v0

    :goto_2
    add-int v1, v2, p5

    const/4 v3, 0x4

    if-gt v1, v3, :cond_18

    move v1, p2

    .line 343
    :goto_8
    add-int v3, v1, p4

    add-int v4, p2, p3

    if-gt v3, v4, :cond_1c

    .line 344
    invoke-static {p0, v1, v2, p4, p5}, Ldev/flexy/controlcenter/Layout;->landFree([[ZIIII)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 345
    invoke-virtual {p1, v1, v2, p4, p5}, Ldev/flexy/controlcenter/Layout$Spot;->set(IIII)Ldev/flexy/controlcenter/Layout$Spot;

    .line 346
    const/4 v0, 0x1

    .line 350
    :cond_18
    return v0

    .line 343
    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 342
    :cond_1c
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2
.end method

.method private static landFree([[ZIIII)Z
    .registers 9

    .prologue
    const/4 v0, 0x0

    .line 313
    if-ltz p1, :cond_10

    if-ltz p2, :cond_10

    add-int v1, p1, p3

    const/16 v2, 0x8

    if-gt v1, v2, :cond_10

    add-int v1, p2, p4

    const/4 v2, 0x4

    if-le v1, v2, :cond_11

    .line 319
    :cond_10
    :goto_10
    return v0

    :cond_11
    move v2, p1

    .line 314
    :goto_12
    add-int v1, p1, p3

    if-ge v2, v1, :cond_28

    move v1, p2

    .line 315
    :goto_17
    add-int v3, p2, p4

    if-ge v1, v3, :cond_24

    .line 316
    aget-object v3, p0, v2

    aget-boolean v3, v3, v1

    if-nez v3, :cond_10

    .line 315
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 314
    :cond_24
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_12

    .line 319
    :cond_28
    const/4 v0, 0x1

    goto :goto_10
.end method

.method private static landH(Ldev/flexy/controlcenter/Layout$Placement;)I
    .registers 4

    .prologue
    .line 309
    const/4 v0, 0x1

    const/4 v1, 0x4

    iget v2, p0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static landTake([[ZLdev/flexy/controlcenter/Layout$Spot;)V
    .registers 6

    .prologue
    .line 323
    iget v0, p1, Ldev/flexy/controlcenter/Layout$Spot;->col:I

    :goto_2
    iget v1, p1, Ldev/flexy/controlcenter/Layout$Spot;->col:I

    iget v2, p1, Ldev/flexy/controlcenter/Layout$Spot;->w:I

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_1d

    .line 324
    iget v1, p1, Ldev/flexy/controlcenter/Layout$Spot;->row:I

    :goto_b
    iget v2, p1, Ldev/flexy/controlcenter/Layout$Spot;->row:I

    iget v3, p1, Ldev/flexy/controlcenter/Layout$Spot;->h:I

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_1a

    aget-object v2, p0, v0

    const/4 v3, 0x1

    aput-boolean v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 323
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 326
    :cond_1d
    return-void
.end method

.method private static landW(Ldev/flexy/controlcenter/Layout$Placement;)I
    .registers 4

    .prologue
    .line 303
    const/4 v0, 0x1

    const/16 v1, 0x8

    iget v2, p0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 304
    invoke-static {p0}, Ldev/flexy/controlcenter/Layout;->tall(Ldev/flexy/controlcenter/Layout$Placement;)Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_18
    return v0
.end method

.method static landscape(Ljava/util/List;)[Ldev/flexy/controlcenter/Layout$Spot;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Layout$Placement;",
            ">;)[",
            "Ldev/flexy/controlcenter/Layout$Spot;"
        }
    .end annotation

    .prologue
    .line 224
    if-eqz p0, :cond_16

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    move v6, v0

    .line 225
    :goto_7
    new-array v8, v6, [Ldev/flexy/controlcenter/Layout$Spot;

    .line 226
    const/4 v0, 0x0

    :goto_a
    if-ge v0, v6, :cond_19

    new-instance v1, Ldev/flexy/controlcenter/Layout$Spot;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Layout$Spot;-><init>()V

    aput-object v1, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 224
    :cond_16
    const/4 v0, 0x0

    move v6, v0

    goto :goto_7

    .line 227
    :cond_19
    if-nez v6, :cond_1d

    move-object v0, v8

    .line 298
    :goto_1c
    return-object v0

    .line 229
    :cond_1d
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 230
    const/4 v1, 0x1

    if-ne v6, v1, :cond_40

    if-eqz v0, :cond_40

    invoke-static {v0}, Ldev/flexy/controlcenter/Layout;->tall(Ldev/flexy/controlcenter/Layout$Placement;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 231
    const/4 v0, 0x0

    aget-object v0, v8, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0x8

    const/4 v4, 0x4

    invoke-virtual {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Layout$Spot;->set(IIII)Ldev/flexy/controlcenter/Layout$Spot;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Layout$Spot;->full:Z

    move-object v0, v8

    .line 232
    goto :goto_1c

    .line 234
    :cond_40
    const/16 v0, 0x8

    const/4 v1, 0x4

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Z

    .line 235
    new-array v11, v6, [Z

    .line 238
    const/4 v1, 0x0

    move v7, v1

    :goto_53
    if-ge v7, v6, :cond_c0

    .line 239
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Layout$Placement;

    .line 240
    if-eqz v1, :cond_69

    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->tall(Ldev/flexy/controlcenter/Layout$Placement;)Z

    move-result v2

    if-nez v2, :cond_69

    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->straddles(Ldev/flexy/controlcenter/Layout$Placement;)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 238
    :cond_69
    :goto_69
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_53

    .line 241
    :cond_6d
    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->landW(Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v9

    .line 242
    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->landH(Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v10

    .line 243
    iget v2, v1, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v3, v1, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v2, v3

    const/4 v3, 0x4

    if-gt v2, v3, :cond_af

    const/4 v2, 0x1

    move v5, v2

    .line 244
    :goto_7f
    if-eqz v5, :cond_b2

    iget v2, v1, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    move v4, v2

    .line 245
    :goto_84
    if-eqz v5, :cond_b8

    iget v2, v1, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    move v3, v2

    .line 246
    :goto_89
    if-eqz v5, :cond_be

    const/4 v2, 0x0

    .line 247
    :goto_8c
    iget v5, v1, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    if-ne v9, v5, :cond_69

    iget v1, v1, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    if-ne v10, v1, :cond_69

    if-lt v4, v2, :cond_69

    add-int v1, v4, v9

    add-int/lit8 v2, v2, 0x4

    if-gt v1, v2, :cond_69

    .line 248
    invoke-static {v0, v4, v3, v9, v10}, Ldev/flexy/controlcenter/Layout;->landFree([[ZIIII)Z

    move-result v1

    if-eqz v1, :cond_69

    .line 249
    aget-object v1, v8, v7

    invoke-virtual {v1, v4, v3, v9, v10}, Ldev/flexy/controlcenter/Layout$Spot;->set(IIII)Ldev/flexy/controlcenter/Layout$Spot;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Layout;->landTake([[ZLdev/flexy/controlcenter/Layout$Spot;)V

    .line 250
    const/4 v1, 0x1

    aput-boolean v1, v11, v7

    goto :goto_69

    .line 243
    :cond_af
    const/4 v2, 0x0

    move v5, v2

    goto :goto_7f

    .line 244
    :cond_b2
    iget v2, v1, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    add-int/lit8 v2, v2, 0x4

    move v4, v2

    goto :goto_84

    .line 245
    :cond_b8
    iget v2, v1, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    add-int/lit8 v2, v2, -0x4

    move v3, v2

    goto :goto_89

    .line 246
    :cond_be
    const/4 v2, 0x4

    goto :goto_8c

    .line 255
    :cond_c0
    const/4 v1, 0x0

    move v2, v1

    :goto_c2
    if-ge v2, v6, :cond_104

    .line 256
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Layout$Placement;

    .line 257
    aget-boolean v3, v11, v2

    if-nez v3, :cond_d6

    if-eqz v1, :cond_d6

    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->tall(Ldev/flexy/controlcenter/Layout$Placement;)Z

    move-result v3

    if-nez v3, :cond_da

    .line 255
    :cond_d6
    :goto_d6
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_c2

    .line 258
    :cond_da
    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->landW(Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v3

    .line 259
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Layout;->landCount([[ZI)I

    move-result v1

    const/4 v4, 0x4

    invoke-static {v0, v4}, Ldev/flexy/controlcenter/Layout;->landCount([[ZI)I

    move-result v4

    if-gt v1, v4, :cond_102

    const/4 v1, 0x0

    .line 260
    :goto_eb
    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-static {v0, v1, v4, v3, v5}, Ldev/flexy/controlcenter/Layout;->landFree([[ZIIII)Z

    move-result v4

    if-eqz v4, :cond_d6

    .line 261
    aget-object v4, v8, v2

    const/4 v5, 0x0

    const/4 v7, 0x4

    invoke-virtual {v4, v1, v5, v3, v7}, Ldev/flexy/controlcenter/Layout$Spot;->set(IIII)Ldev/flexy/controlcenter/Layout$Spot;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Layout;->landTake([[ZLdev/flexy/controlcenter/Layout$Spot;)V

    .line 262
    const/4 v1, 0x1

    aput-boolean v1, v11, v2

    goto :goto_d6

    .line 259
    :cond_102
    const/4 v1, 0x4

    goto :goto_eb

    .line 266
    :cond_104
    const/4 v1, 0x0

    move v10, v1

    :goto_106
    if-ge v10, v6, :cond_1c0

    .line 267
    aget-boolean v1, v11, v10

    if-eqz v1, :cond_110

    .line 266
    :goto_10c
    add-int/lit8 v1, v10, 0x1

    move v10, v1

    goto :goto_106

    .line 268
    :cond_110
    invoke-interface {p0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ldev/flexy/controlcenter/Layout$Placement;

    .line 269
    aget-object v1, v8, v10

    .line 270
    if-nez v3, :cond_11f

    .line 271
    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/flexy/controlcenter/Layout$Spot;->hidden:Z

    goto :goto_10c

    .line 274
    :cond_11f
    invoke-static {v3}, Ldev/flexy/controlcenter/Layout;->landW(Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v4

    .line 275
    invoke-static {v3}, Ldev/flexy/controlcenter/Layout;->landH(Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v5

    .line 277
    const/4 v2, 0x0

    iget v7, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v9, v3, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v7, v9

    const/4 v9, 0x4

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v7

    iget v9, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    const/4 v12, 0x0

    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v9

    sub-int/2addr v7, v9

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 278
    const/4 v7, 0x0

    iget v9, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v12, v3, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v9, v12

    iget v12, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    const/4 v13, 0x4

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    sub-int/2addr v9, v12

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 279
    if-lt v2, v7, :cond_1a4

    const/4 v2, 0x0

    .line 280
    :goto_153
    if-nez v2, :cond_1a6

    const/4 v7, 0x4

    move v9, v7

    .line 282
    :goto_157
    add-int/lit8 v7, v2, 0x4

    sub-int v12, v7, v4

    if-nez v2, :cond_1a9

    iget v7, v3, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    :goto_15f
    invoke-static {v12, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 283
    const/4 v12, 0x0

    rsub-int/lit8 v13, v5, 0x4

    if-nez v2, :cond_1ae

    iget v3, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    :goto_16e
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 284
    const/4 v3, 0x4

    if-gt v4, v3, :cond_1b3

    invoke-static {v0, v7, v12, v4, v5}, Ldev/flexy/controlcenter/Layout;->landFree([[ZIIII)Z

    move-result v3

    if-eqz v3, :cond_1b3

    const/4 v3, 0x1

    .line 285
    :goto_180
    if-eqz v3, :cond_185

    invoke-virtual {v1, v7, v12, v4, v5}, Ldev/flexy/controlcenter/Layout$Spot;->set(IIII)Ldev/flexy/controlcenter/Layout$Spot;

    .line 287
    :cond_185
    if-nez v3, :cond_1c3

    const/4 v3, 0x4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout;->landFirst([[ZLdev/flexy/controlcenter/Layout$Spot;IIII)Z

    move-result v2

    .line 288
    :goto_18c
    if-nez v2, :cond_194

    const/4 v3, 0x4

    move v2, v9

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout;->landFirst([[ZLdev/flexy/controlcenter/Layout$Spot;IIII)Z

    move-result v2

    .line 290
    :cond_194
    if-nez v2, :cond_19d

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout;->landFirst([[ZLdev/flexy/controlcenter/Layout$Spot;IIII)Z

    move-result v2

    .line 291
    :cond_19d
    if-eqz v2, :cond_1b5

    .line 292
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Layout;->landTake([[ZLdev/flexy/controlcenter/Layout$Spot;)V

    goto/16 :goto_10c

    .line 279
    :cond_1a4
    const/4 v2, 0x4

    goto :goto_153

    .line 280
    :cond_1a6
    const/4 v7, 0x0

    move v9, v7

    goto :goto_157

    .line 282
    :cond_1a9
    iget v7, v3, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    add-int/lit8 v7, v7, 0x4

    goto :goto_15f

    .line 283
    :cond_1ae
    iget v3, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    add-int/lit8 v3, v3, -0x4

    goto :goto_16e

    .line 284
    :cond_1b3
    const/4 v3, 0x0

    goto :goto_180

    .line 295
    :cond_1b5
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Ldev/flexy/controlcenter/Layout$Spot;->set(IIII)Ldev/flexy/controlcenter/Layout$Spot;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/flexy/controlcenter/Layout$Spot;->hidden:Z

    goto/16 :goto_10c

    :cond_1c0
    move-object v0, v8

    .line 298
    goto/16 :goto_1c

    :cond_1c3
    move v2, v3

    goto :goto_18c
.end method

.method static load(Landroid/content/Context;)Ldev/flexy/controlcenter/Layout;
    .registers 4

    .prologue
    .line 442
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/Layout;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "layout"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 443
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    :cond_13
    invoke-static {}, Ldev/flexy/controlcenter/Layout;->defaults()Ldev/flexy/controlcenter/Layout;
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_4b

    move-result-object v0

    .line 464
    :cond_17
    :goto_17
    return-object v0

    .line 446
    :cond_18
    :try_start_18
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_1d} :catch_56

    .line 451
    :try_start_1d
    const-string v0, "v"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 452
    const/4 v2, 0x2

    if-ge v0, v2, :cond_61

    .line 453
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "layout: saved by an older version (v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), 1.0\'s default instead"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 454
    invoke-static {}, Ldev/flexy/controlcenter/Layout;->defaults()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    .line 455
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Layout;->save(Landroid/content/Context;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_4a} :catch_4b

    goto :goto_17

    .line 461
    :catch_4b
    move-exception v0

    .line 462
    const-string v1, "layout load"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 464
    :goto_51
    invoke-static {}, Ldev/flexy/controlcenter/Layout;->defaults()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    goto :goto_17

    .line 447
    :catch_56
    move-exception v0

    .line 448
    :try_start_57
    const-string v1, "layout parse"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 449
    invoke-static {}, Ldev/flexy/controlcenter/Layout;->defaults()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    goto :goto_17

    .line 458
    :cond_61
    invoke-static {v1}, Ldev/flexy/controlcenter/Layout;->parse(Lorg/json/JSONObject;)Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    .line 459
    if-nez v0, :cond_17

    .line 460
    const-string v0, "layout: the saved one holds no control, the default instead"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/Throwable; {:try_start_57 .. :try_end_6c} :catch_4b

    goto :goto_51
.end method

.method private static parse(Lorg/json/JSONObject;)Ldev/flexy/controlcenter/Layout;
    .registers 15

    .prologue
    .line 399
    const-string v0, "pages"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 400
    if-nez v10, :cond_a

    const/4 v0, 0x0

    .line 425
    :goto_9
    return-object v0

    .line 401
    :cond_a
    new-instance v9, Ldev/flexy/controlcenter/Layout;

    invoke-direct {v9}, Ldev/flexy/controlcenter/Layout;-><init>()V

    .line 402
    const/4 v1, 0x0

    .line 403
    const/4 v0, 0x0

    move v6, v0

    move v7, v1

    :goto_13
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v6, v0, :cond_a7

    iget-object v0, v9, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x18

    if-ge v0, v1, :cond_a7

    .line 404
    invoke-virtual {v10, v6}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v11

    .line 405
    if-nez v11, :cond_2f

    move v1, v7

    .line 403
    :goto_2a
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    move v7, v1

    goto :goto_13

    .line 406
    :cond_2f
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 407
    const/4 v0, 0x0

    move v8, v0

    :goto_36
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v8, v0, :cond_9b

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-ge v0, v1, :cond_9b

    .line 409
    :try_start_44
    invoke-virtual {v11, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 410
    const-string v0, "id"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 411
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const-string v2, "c"

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "r"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "w"

    .line 412
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v13, "h"

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    .line 413
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_97

    iget v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_97

    iget v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_97

    iget v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    if-ltz v1, :cond_97

    iget v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    if-ltz v1, :cond_97

    iget v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v2, v0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    add-int/2addr v1, v2

    const/4 v2, 0x4

    if-gt v1, v2, :cond_97

    iget v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v2, v0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v1, v2

    const/16 v2, 0x8

    if-gt v1, v2, :cond_97

    .line 415
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_97
    .catch Ljava/lang/Throwable; {:try_start_44 .. :try_end_97} :catch_b7

    .line 407
    :cond_97
    :goto_97
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_36

    .line 421
    :cond_9b
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    add-int v1, v7, v0

    .line 422
    iget-object v0, v9, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 424
    :cond_a7
    iget-object v0, v9, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b1

    if-nez v7, :cond_b4

    :cond_b1
    const/4 v0, 0x0

    goto/16 :goto_9

    :cond_b4
    move-object v0, v9

    .line 425
    goto/16 :goto_9

    .line 417
    :catch_b7
    move-exception v0

    goto :goto_97
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 431
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 432
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v0

    .line 433
    const-string v1, "controlcenter_layout"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static reset(Landroid/content/Context;)Ldev/flexy/controlcenter/Layout;
    .registers 2

    .prologue
    .line 479
    invoke-static {}, Ldev/flexy/controlcenter/Layout;->defaults()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    .line 480
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Layout;->save(Landroid/content/Context;)V

    .line 481
    return-object v0
.end method

.method static straddles(Ldev/flexy/controlcenter/Layout$Placement;)Z
    .registers 4

    .prologue
    const/4 v2, 0x4

    .line 211
    iget v0, p0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    if-gt v0, v2, :cond_12

    iget v0, p0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    if-ge v0, v2, :cond_12

    iget v0, p0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v1, p0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v0, v1

    if-le v0, v2, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method static tall(Ldev/flexy/controlcenter/Layout$Placement;)Z
    .registers 3

    .prologue
    .line 206
    iget v0, p0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_7

    const/4 v0, 0x1

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method


# virtual methods
.method addPage()I
    .registers 3

    .prologue
    .line 142
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method at(III)Ldev/flexy/controlcenter/Layout$Placement;
    .registers 7

    .prologue
    .line 135
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 136
    invoke-virtual {v0, p2, p3}, Ldev/flexy/controlcenter/Layout$Placement;->covers(II)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 138
    :goto_1a
    return-object v0

    :cond_1b
    const/4 v0, 0x0

    goto :goto_1a
.end method

.method copy()Ldev/flexy/controlcenter/Layout;
    .registers 6

    .prologue
    .line 158
    new-instance v1, Ldev/flexy/controlcenter/Layout;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Layout;-><init>()V

    .line 159
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 160
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 161
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_20
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Layout$Placement;->copy()Ldev/flexy/controlcenter/Layout$Placement;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 162
    :cond_34
    iget-object v0, v1, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 164
    :cond_3a
    return-object v1
.end method

.method dropEmptyPages()V
    .registers 4

    .prologue
    .line 152
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2b

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_2b

    .line 153
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 152
    :cond_27
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 155
    :cond_2b
    return-void
.end method

.method firstFree(III)[I
    .registers 12

    .prologue
    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 125
    move v3, v7

    :goto_3
    add-int v0, v3, p3

    const/16 v1, 0x8

    if-gt v0, v1, :cond_21

    move v2, v7

    .line 126
    :goto_a
    add-int v0, v2, p2

    const/4 v1, 0x4

    if-gt v0, v1, :cond_25

    move-object v0, p0

    move v1, p1

    move v4, p2

    move v5, p3

    .line 127
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Layout;->fits(IIIIILdev/flexy/controlcenter/Layout$Placement;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x2

    new-array v6, v0, [I

    aput v2, v6, v7

    const/4 v0, 0x1

    aput v3, v6, v0

    .line 130
    :cond_21
    return-object v6

    .line 126
    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 125
    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_3
.end method

.method fits(IIIIILdev/flexy/controlcenter/Layout$Placement;)Z
    .registers 13

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 111
    if-ltz p2, :cond_15

    if-ltz p3, :cond_15

    if-lt p4, v2, :cond_15

    if-lt p5, v2, :cond_15

    add-int v0, p2, p4

    const/4 v3, 0x4

    if-gt v0, v3, :cond_15

    add-int v0, p3, p5

    const/16 v3, 0x8

    if-le v0, v3, :cond_17

    :cond_15
    move v0, v1

    .line 120
    :goto_16
    return v0

    .line 114
    :cond_17
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 115
    if-eq v0, p6, :cond_1f

    .line 116
    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v5, v0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    add-int/2addr v4, v5

    if-ge p2, v4, :cond_1f

    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    add-int v5, p2, p4

    if-ge v4, v5, :cond_1f

    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v5, v0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v4, v5

    if-ge p3, v4, :cond_1f

    iget v0, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    add-int v4, p3, p5

    if-ge v0, v4, :cond_1f

    move v0, v1

    .line 117
    goto :goto_16

    :cond_49
    move v0, v2

    .line 120
    goto :goto_16
.end method

.method page(I)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Layout$Placement;",
            ">;"
        }
    .end annotation

    .prologue
    .line 106
    if-ltz p1, :cond_13

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    :goto_12
    return-object v0

    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_12
.end method

.method pageCount()I
    .registers 2

    .prologue
    .line 102
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method removePage(I)V
    .registers 4

    .prologue
    .line 147
    if-ltz p1, :cond_18

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_18

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_18

    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 148
    :cond_18
    return-void
.end method

.method save(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 468
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Layout;->toJson()Ljava/lang/String;

    move-result-object v0

    .line 469
    if-nez v0, :cond_7

    .line 475
    :goto_6
    return-void

    .line 471
    :cond_7
    :try_start_7
    invoke-static {p1}, Ldev/flexy/controlcenter/Layout;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "layout"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_18} :catch_19

    goto :goto_6

    .line 472
    :catch_19
    move-exception v0

    .line 473
    const-string v1, "layout save"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method

.method toJson()Ljava/lang/String;
    .registers 10

    .prologue
    .line 359
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 360
    const-string v0, "v"

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 361
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 362
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 363
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 364
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 365
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 366
    const-string v7, "id"

    iget-object v8, v0, Ldev/flexy/controlcenter/Layout$Placement;->id:Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 367
    const-string v7, "c"

    iget v8, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 368
    const-string v7, "r"

    iget v8, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 369
    const-string v7, "w"

    iget v8, v0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 370
    const-string v7, "h"

    iget v0, v0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    invoke-virtual {v6, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 371
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_62} :catch_63

    goto :goto_2b

    .line 377
    :catch_63
    move-exception v0

    .line 378
    const-string v1, "layout json"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 379
    const/4 v0, 0x0

    :goto_6a
    return-object v0

    .line 373
    :cond_6b
    :try_start_6b
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_16

    .line 375
    :cond_6f
    const-string v0, "pages"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 376
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_6b .. :try_end_77} :catch_63

    move-result-object v0

    goto :goto_6a
.end method
