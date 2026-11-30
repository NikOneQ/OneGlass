.class Ldev/flexy/controlcenter/FocusModule;
.super Ldev/flexy/controlcenter/Module;
.source "FocusModule.java"


# static fields
.field private static final BED_H:F = 17.3f

.field private static final BED_W:F = 26.2f

.field static final CHEVRON_COLOR:I = -0x6e000001

.field static final CHEVRON_GAP:F = 6.7f

.field static final CHEVRON_W:F = 7.0f

.field private static final DEF_COLOR:[I

.field private static final DEF_GLYPH:[Ljava/lang/String;

.field private static final DISC_D:[F

.field private static final DISC_DY:[F

.field static final DISC_INK:F = 19.65f

.field private static final DISC_R:F = 20.04f

.field private static final DISC_X:[F

.field private static final INK_H:F = 0.48f

.field private static final INK_W:F = 0.63f

.field static final LABEL_PITCH:F = 16.7f

.field static final LABEL_PT:F = 13.69f

.field static final LABEL_X:F = 63.0f

.field private static final MASK_PAINT:Landroid/graphics/Paint;

.field private static final MASK_RECT:Landroid/graphics/RectF;

.field static final RIGHT_MIN:F = 10.0f


# instance fields
.field private final cluster:[Ldev/flexy/controlcenter/FocusModes$Mode;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v3, 0x3

    .line 56
    new-array v0, v3, [F

    fill-array-data v0, :array_40

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->DISC_X:[F

    .line 57
    new-array v0, v3, [F

    fill-array-data v0, :array_4a

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->DISC_DY:[F

    .line 58
    new-array v0, v3, [F

    fill-array-data v0, :array_54

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->DISC_D:[F

    .line 66
    new-array v0, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "moon"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "bed"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "focus.work"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->DEF_GLYPH:[Ljava/lang/String;

    .line 67
    new-array v0, v3, [I

    fill-array-data v0, :array_5e

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->DEF_COLOR:[I

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->MASK_PAINT:Landroid/graphics/Paint;

    .line 71
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FocusModule;->MASK_RECT:Landroid/graphics/RectF;

    return-void

    .line 56
    nop

    :array_40
    .array-data 4
        0x41c9999a    # 25.2f
        0x423acccd    # 46.7f
        0x4214cccd    # 37.2f
    .end array-data

    .line 57
    :array_4a
    .array-data 4
        -0x3f0e6666    # -7.55f
        -0x3f480000    # -5.75f
        0x4135999a    # 11.35f
    .end array-data

    .line 58
    :array_54
    .array-data 4
        0x41a80000    # 21.0f
        0x41800000    # 16.0f
        0x414b3333    # 12.7f
    .end array-data

    .line 67
    :array_5e
    .array-data 4
        -0xa4b00b
        -0xa4b00b
        -0xff3c30
    .end array-data
.end method

.method constructor <init>(Ldev/flexy/controlcenter/Modules$Info;)V
    .registers 3

    .prologue
    .line 30
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Module;-><init>(Ldev/flexy/controlcenter/Modules$Info;)V

    .line 74
    const/4 v0, 0x3

    new-array v0, v0, [Ldev/flexy/controlcenter/FocusModes$Mode;

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModule;->cluster:[Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 31
    return-void
.end method

.method static accent()I
    .registers 2

    .prologue
    .line 126
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->accent()I
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 129
    :goto_4
    return v0

    .line 127
    :catch_5
    move-exception v0

    .line 128
    const-string v1, "focus accent"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    const v0, -0xa4b00b

    goto :goto_4
.end method

.method private static discGlyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .registers 13

    .prologue
    const v0, 0x419d3333    # 19.65f

    .line 339
    const-string v1, "bed"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 340
    if-eqz v2, :cond_20

    const v1, 0x41d1999a    # 26.2f

    :goto_e
    mul-float v4, v1, p4

    .line 341
    if-eqz v2, :cond_15

    const v0, 0x418a6666    # 17.3f

    :cond_15
    mul-float v5, v0, p4

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v6, p5

    .line 340
    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 342
    return-void

    :cond_20
    move v1, v0

    .line 340
    goto :goto_e
.end method

.method private static discMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V
    .registers 13

    .prologue
    const v0, 0x419d3333    # 19.65f

    .line 347
    mul-float v4, v0, p4

    mul-float v5, v0, p4

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v6, p5

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/FocusModule;->drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFI)V

    .line 348
    return-void
.end method

.method private drawCluster(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V
    .registers 22

    .prologue
    .line 282
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v11

    .line 283
    const/high16 v1, 0x420c0000    # 35.0f

    mul-float/2addr v1, v11

    add-float v12, p3, v1

    .line 284
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float v13, p4, v1

    .line 287
    :try_start_14
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModule;->cluster:[Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-static {v1}, Ldev/flexy/controlcenter/FeatureFocus;->cluster([Ldev/flexy/controlcenter/FocusModes$Mode;)I
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_19} :catch_7b

    move-result v9

    .line 292
    :goto_1a
    if-lez v9, :cond_83

    move v8, v9

    .line 293
    :goto_1d
    const/4 v1, 0x0

    move v10, v1

    :goto_1f
    if-ge v10, v8, :cond_a9

    .line 294
    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->DISC_X:[F

    aget v1, v1, v10

    const/high16 v2, 0x420c0000    # 35.0f

    sub-float/2addr v1, v2

    mul-float/2addr v1, v11

    mul-float v1, v1, p5

    add-float v3, v12, v1

    .line 295
    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->DISC_DY:[F

    aget v1, v1, v10

    mul-float/2addr v1, v11

    mul-float v1, v1, p5

    add-float v4, v13, v1

    .line 296
    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->DISC_D:[F

    aget v1, v1, v10

    mul-float/2addr v1, v11

    mul-float v14, v1, p5

    .line 297
    const/high16 v1, 0x40000000    # 2.0f

    div-float v5, v14, v1

    const/4 v1, -0x1

    move/from16 v0, p6

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 298
    if-lez v9, :cond_88

    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModule;->cluster:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v1, v1, v10

    move-object v2, v1

    .line 299
    :goto_56
    if-eqz v2, :cond_8b

    iget v1, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    :goto_5a
    move/from16 v0, p6

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    .line 300
    if-eqz v2, :cond_90

    iget-object v1, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_90

    .line 301
    iget-object v2, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    const v1, 0x3f2147ae    # 0.63f

    mul-float v5, v14, v1

    const v1, 0x3ef5c28f    # 0.48f

    mul-float v6, v14, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/FocusModule;->drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFI)V

    .line 293
    :goto_77
    add-int/lit8 v1, v10, 0x1

    move v10, v1

    goto :goto_1f

    .line 288
    :catch_7b
    move-exception v1

    .line 289
    const-string v2, "focus cluster"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 290
    const/4 v9, 0x0

    goto :goto_1a

    .line 292
    :cond_83
    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->DEF_GLYPH:[Ljava/lang/String;

    array-length v1, v1

    move v8, v1

    goto :goto_1d

    .line 298
    :cond_88
    const/4 v1, 0x0

    move-object v2, v1

    goto :goto_56

    .line 299
    :cond_8b
    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->DEF_COLOR:[I

    aget v1, v1, v10

    goto :goto_5a

    .line 303
    :cond_90
    if-eqz v2, :cond_a4

    iget-object v2, v2, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    :goto_94
    const v1, 0x3f2147ae    # 0.63f

    mul-float v5, v14, v1

    const v1, 0x3ef5c28f    # 0.48f

    mul-float v6, v14, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_77

    :cond_a4
    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->DEF_GLYPH:[Ljava/lang/String;

    aget-object v2, v1, v10

    goto :goto_94

    .line 307
    :cond_a9
    return-void
.end method

.method static drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFI)V
    .registers 14

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    .line 315
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 316
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 317
    if-lez v0, :cond_e

    if-gtz v1, :cond_f

    .line 322
    :cond_e
    :goto_e
    return-void

    .line 318
    :cond_f
    int-to-float v2, v0

    div-float v2, p4, v2

    int-to-float v3, v1

    div-float v3, p5, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 319
    sget-object v3, Ldev/flexy/controlcenter/FocusModule;->MASK_RECT:Landroid/graphics/RectF;

    int-to-float v4, v0

    mul-float/2addr v4, v2

    div-float/2addr v4, v6

    sub-float v4, p2, v4

    int-to-float v5, v1

    mul-float/2addr v5, v2

    div-float/2addr v5, v6

    sub-float v5, p3, v5

    int-to-float v0, v0

    mul-float/2addr v0, v2

    div-float/2addr v0, v6

    add-float/2addr v0, p2

    int-to-float v1, v1

    mul-float/2addr v1, v2

    div-float/2addr v1, v6

    add-float/2addr v1, p3

    invoke-virtual {v3, v4, v5, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 320
    sget-object v0, Ldev/flexy/controlcenter/FocusModule;->MASK_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 321
    const/4 v0, 0x0

    sget-object v1, Ldev/flexy/controlcenter/FocusModule;->MASK_RECT:Landroid/graphics/RectF;

    sget-object v2, Ldev/flexy/controlcenter/FocusModule;->MASK_PAINT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_e
.end method

.method static focusActive()Z
    .registers 2

    .prologue
    .line 80
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->isActive()Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 83
    :goto_4
    return v0

    .line 81
    :catch_5
    move-exception v0

    .line 82
    const-string v1, "focus isActive"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 83
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->focus:Z

    goto :goto_4
.end method

.method static onlyDnd()Z
    .registers 2

    .prologue
    .line 136
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->onlyDnd()Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 139
    :goto_4
    return v0

    .line 137
    :catch_5
    move-exception v0

    .line 138
    const-string v1, "focus onlyDnd"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 139
    const/4 v0, 0x0

    goto :goto_4
.end method

.method static pillGlyph()Ljava/lang/String;
    .registers 2

    .prologue
    .line 100
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->pillGlyph()Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_7

    move-result-object v0

    .line 101
    if-eqz v0, :cond_d

    .line 105
    :goto_6
    return-object v0

    .line 102
    :catch_7
    move-exception v0

    .line 103
    const-string v1, "focus pillGlyph"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 105
    :cond_d
    const-string v0, "moon"

    goto :goto_6
.end method

.method static pillMask()Landroid/graphics/Bitmap;
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 115
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->pillMask()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-lez v2, :cond_1a

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_16} :catch_1c

    move-result v2

    if-lez v2, :cond_1a

    .line 120
    :goto_19
    return-object v0

    :cond_1a
    move-object v0, v1

    .line 117
    goto :goto_19

    .line 118
    :catch_1c
    move-exception v0

    .line 119
    const-string v2, "focus pillMask"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    .line 120
    goto :goto_19
.end method

.method static pillSubtitle()Ljava/lang/String;
    .registers 2

    .prologue
    .line 146
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->pillSubtitle()Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    .line 149
    :goto_4
    return-object v0

    .line 147
    :catch_5
    move-exception v0

    .line 148
    const-string v1, "focus pillSubtitle"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 149
    const/4 v0, 0x0

    goto :goto_4
.end method

.method static pillTitle()Ljava/lang/String;
    .registers 2

    .prologue
    .line 89
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FeatureFocus;->pillTitle()Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_7

    move-result-object v0

    .line 90
    if-eqz v0, :cond_d

    .line 94
    :goto_6
    return-object v0

    .line 91
    :catch_7
    move-exception v0

    .line 92
    const-string v1, "focus pillTitle"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    :cond_d
    sget-object v0, Ldev/flexy/controlcenter/Text;->FOCUS:Ljava/lang/String;

    goto :goto_6
.end method


# virtual methods
.method active()Z
    .registers 2

    .prologue
    .line 155
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->focusActive()Z

    move-result v0

    return v0
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 33

    .prologue
    .line 186
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v27

    .line 187
    move-object/from16 v0, p0

    iget v15, v0, Ldev/flexy/controlcenter/FocusModule;->stateT:F

    .line 188
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->pillGlyph()Ljava/lang/String;

    move-result-object v16

    .line 190
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->pillMask()Landroid/graphics/Bitmap;

    move-result-object v17

    .line 191
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->accent()I

    move-result v2

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->onWhite(I)I

    move-result v2

    .line 192
    const/4 v3, -0x1

    invoke-static {v3, v2, v15}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v18

    .line 193
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->pillTitle()Ljava/lang/String;

    move-result-object v19

    .line 194
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->pillSubtitle()Ljava/lang/String;

    move-result-object v28

    .line 195
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusModule;->w:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1ed

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusModule;->h:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1ed

    .line 196
    const-string v2, "disc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/FocusModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v2

    .line 197
    if-eqz v2, :cond_146

    invoke-virtual {v2}, Ldev/flexy/controlcenter/Module$Part;->scale()F

    move-result v7

    .line 198
    :goto_41
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float v10, v2, v3

    .line 199
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    .line 200
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v15, v2

    if-gez v2, :cond_bc

    .line 204
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v15

    mul-float v20, p3, v2

    .line 205
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->onlyDnd()Z

    move-result v2

    if-eqz v2, :cond_14a

    const/high16 v2, 0x3f800000    # 1.0f

    move v14, v2

    .line 206
    :goto_70
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v14, v2

    if-gez v2, :cond_90

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v6, v2, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v14

    mul-float v8, v20, v2

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-direct/range {v2 .. v8}, Ldev/flexy/controlcenter/FocusModule;->drawCluster(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V

    .line 207
    :cond_90
    const/4 v2, 0x0

    cmpl-float v2, v14, v2

    if-lez v2, :cond_bc

    .line 208
    const v2, 0x41a051ec    # 20.04f

    mul-float v2, v2, v27

    mul-float v12, v2, v7

    const v2, 0x36ffffff

    mul-float v3, v20, v14

    .line 209
    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    .line 208
    invoke-virtual/range {v8 .. v13}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 210
    const-string v9, "moon"

    mul-float v12, v27, v7

    const/4 v2, -0x1

    mul-float v3, v20, v14

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v13}, Ldev/flexy/controlcenter/FocusModule;->discGlyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 213
    :cond_bc
    const/4 v2, 0x0

    cmpl-float v2, v15, v2

    if-lez v2, :cond_eb

    .line 214
    const v2, 0x41a051ec    # 20.04f

    mul-float v2, v2, v27

    mul-float v12, v2, v7

    const v2, -0x7000001

    mul-float v3, p3, v15

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    invoke-virtual/range {v8 .. v13}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 215
    if-eqz v17, :cond_151

    .line 216
    mul-float v12, v27, v7

    mul-float v2, p3, v15

    move/from16 v0, v18

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object/from16 v8, p1

    move-object/from16 v9, v17

    invoke-static/range {v8 .. v13}, Ldev/flexy/controlcenter/FocusModule;->discMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    .line 221
    :cond_eb
    :goto_eb
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x427c0000    # 63.0f

    mul-float v3, v3, v27

    add-float v10, v2, v3

    .line 222
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v10

    const v3, 0x41bd999a    # 23.7f

    mul-float v3, v3, v27

    sub-float v16, v2, v3

    .line 223
    const/4 v2, -0x1

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v15

    .line 224
    const v2, -0x66000001

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    .line 225
    const v2, -0x6e000001

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    .line 226
    if-nez v28, :cond_163

    .line 230
    const v12, 0x415b0a3d    # 13.69f

    const/high16 v13, 0x41400000    # 12.0f

    const/16 v14, 0x258

    const v17, 0x3f9c24a8

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move-object/from16 v9, v19

    invoke-virtual/range {v7 .. v17}, Ldev/flexy/controlcenter/CCView;->drawTextWrap(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFFIIFF)V

    .line 232
    move-object/from16 v0, p2

    iget v2, v0, Ldev/flexy/controlcenter/CCView;->fitMaxWidth:F

    add-float/2addr v2, v10

    const v4, 0x41233333    # 10.2f

    mul-float v4, v4, v27

    add-float/2addr v2, v4

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-static {v0, v2, v11, v1, v3}, Ldev/flexy/controlcenter/Glyphs;->chevronUpDown(Landroid/graphics/Canvas;FFFI)V

    .line 274
    :goto_145
    return-void

    .line 197
    :cond_146
    const/high16 v7, 0x3f800000    # 1.0f

    goto/16 :goto_41

    .line 205
    :cond_14a
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v2

    move v14, v2

    goto/16 :goto_70

    .line 218
    :cond_151
    mul-float v12, v27, v7

    mul-float v2, p3, v15

    move/from16 v0, v18

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object/from16 v8, p1

    move-object/from16 v9, v16

    invoke-static/range {v8 .. v13}, Ldev/flexy/controlcenter/FocusModule;->discGlyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_eb

    .line 237
    :cond_163
    const v22, 0x415b0a3d    # 13.69f

    .line 238
    const/16 v2, 0x258

    move-object/from16 v0, p2

    move/from16 v1, v22

    invoke-virtual {v0, v1, v2, v15}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 239
    :goto_176
    cmpl-float v2, v2, v16

    if-lez v2, :cond_19b

    const/high16 v2, 0x41400000    # 12.0f

    cmpl-float v2, v22, v2

    if-lez v2, :cond_19b

    .line 240
    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float v4, v22, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v22

    .line 241
    const/16 v2, 0x258

    move-object/from16 v0, p2

    move/from16 v1, v22

    invoke-virtual {v0, v1, v2, v15}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    goto :goto_176

    .line 243
    :cond_19b
    const/high16 v2, 0x40400000    # 3.0f

    mul-float v2, v2, v27

    sub-float v21, v11, v2

    .line 244
    const/16 v23, 0x258

    const/16 v26, 0x1

    move-object/from16 v17, p2

    move-object/from16 v18, p1

    move/from16 v20, v10

    move/from16 v24, v15

    move/from16 v25, v16

    invoke-virtual/range {v17 .. v26}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v2

    .line 245
    add-float/2addr v2, v10

    const v4, 0x41233333    # 10.2f

    mul-float v4, v4, v27

    add-float/2addr v2, v4

    const v4, 0x3eb851ec    # 0.36f

    mul-float v4, v4, v22

    mul-float v4, v4, v27

    sub-float v4, v21, v4

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-static {v0, v2, v4, v1, v3}, Ldev/flexy/controlcenter/Glyphs;->chevronUpDown(Landroid/graphics/Canvas;FFFI)V

    .line 247
    const/high16 v2, 0x41480000    # 12.5f

    mul-float v2, v2, v27

    add-float/2addr v11, v2

    const/high16 v12, 0x41400000    # 12.0f

    const/16 v13, 0x190

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v10

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v3, v3, v27

    sub-float v15, v2, v3

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move-object/from16 v9, v28

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto/16 :goto_145

    .line 250
    :cond_1ed
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusModule;->w:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_289

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/FocusModule;->h:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_289

    .line 251
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 252
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float v4, v3, v2

    .line 253
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float v5, v3, v2

    .line 254
    const-string v2, "disc"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/FocusModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v2

    .line 255
    if-eqz v2, :cond_273

    invoke-virtual {v2}, Ldev/flexy/controlcenter/Module$Part;->scale()F

    move-result v2

    move v8, v2

    .line 256
    :goto_221
    const v2, 0x41a051ec    # 20.04f

    mul-float v2, v2, v27

    mul-float v6, v2, v8

    const v2, 0x36ffffff

    const v3, -0x7000001

    .line 257
    invoke-static {v2, v3, v15}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v2

    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    .line 256
    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 258
    if-eqz v17, :cond_277

    .line 259
    mul-float v6, v27, v8

    move/from16 v0, v18

    move/from16 v1, p3

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object/from16 v2, p1

    move-object/from16 v3, v17

    invoke-static/range {v2 .. v7}, Ldev/flexy/controlcenter/FocusModule;->discMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFI)V

    .line 263
    :goto_252
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const v3, 0x4191999a    # 18.2f

    mul-float v3, v3, v27

    add-float v21, v2, v3

    const/16 v23, -0x1

    const v24, 0x77ffffff

    move-object/from16 v16, p1

    move-object/from16 v17, p2

    move-object/from16 v18, p0

    move-object/from16 v20, v28

    move/from16 v22, p3

    invoke-static/range {v16 .. v24}, Ldev/flexy/controlcenter/ToggleModule;->drawTileText(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;Ljava/lang/String;FFII)F

    goto/16 :goto_145

    .line 255
    :cond_273
    const/high16 v2, 0x3f800000    # 1.0f

    move v8, v2

    goto :goto_221

    .line 261
    :cond_277
    mul-float v6, v27, v8

    move/from16 v0, v18

    move/from16 v1, p3

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object/from16 v2, p1

    move-object/from16 v3, v16

    invoke-static/range {v2 .. v7}, Ldev/flexy/controlcenter/FocusModule;->discGlyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_252

    .line 265
    :cond_289
    if-eqz v17, :cond_2ca

    .line 267
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Glyphs;->controlScale(FF)F

    move-result v2

    mul-float v2, v2, v27

    .line 268
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v6, v3, v2

    .line 269
    invoke-virtual/range {v17 .. v17}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v7, v3, v2

    move/from16 v0, v18

    move/from16 v1, p3

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object/from16 v2, p1

    move-object/from16 v3, v17

    .line 268
    invoke-static/range {v2 .. v8}, Ldev/flexy/controlcenter/FocusModule;->drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFI)V

    goto/16 :goto_145

    .line 271
    :cond_2ca
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 272
    move/from16 v0, v18

    move/from16 v1, p3

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object/from16 v2, p1

    move-object/from16 v3, v16

    move/from16 v6, v27

    .line 271
    invoke-static/range {v2 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto/16 :goto_145
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/4 v3, 0x2

    .line 169
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 170
    iget v1, p0, Ldev/flexy/controlcenter/FocusModule;->w:I

    if-lt v1, v3, :cond_2b

    iget v1, p0, Ldev/flexy/controlcenter/FocusModule;->h:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2b

    .line 171
    const-string v1, "disc"

    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x42380000    # 46.0f

    mul-float/2addr v0, v4

    invoke-virtual {p0, v1, v2, v3, v0}, Ldev/flexy/controlcenter/FocusModule;->circlePart(Ljava/lang/String;FFF)Ldev/flexy/controlcenter/Module$Part;

    .line 179
    :goto_2a
    return-void

    .line 172
    :cond_2b
    iget v1, p0, Ldev/flexy/controlcenter/FocusModule;->w:I

    if-lt v1, v3, :cond_4b

    iget v1, p0, Ldev/flexy/controlcenter/FocusModule;->h:I

    if-lt v1, v3, :cond_4b

    .line 174
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v1

    div-float/2addr v1, v4

    .line 175
    const-string v2, "disc"

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v1

    iget-object v4, p0, Ldev/flexy/controlcenter/FocusModule;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v4

    const/high16 v4, 0x42500000    # 52.0f

    mul-float/2addr v0, v4

    invoke-virtual {p0, v2, v3, v1, v0}, Ldev/flexy/controlcenter/FocusModule;->circlePart(Ljava/lang/String;FFF)Ldev/flexy/controlcenter/Module$Part;

    goto :goto_2a

    .line 177
    :cond_4b
    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModule;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    goto :goto_2a
.end method

.method look(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Glass$Look;
    .registers 4

    .prologue
    .line 164
    iget v0, p0, Ldev/flexy/controlcenter/FocusModule;->w:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_8

    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    :goto_7
    return-object v0

    :cond_8
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/Module;->look(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    goto :goto_7
.end method

.method onLongPress(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 363
    :try_start_0
    invoke-static {p1, p0, p2}, Ldev/flexy/controlcenter/FeatureFocus;->onLongPress(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 367
    :goto_3
    return-void

    .line 364
    :catch_4
    move-exception v0

    .line 365
    const-string v1, "focus hold"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method onTap(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 353
    :try_start_0
    invoke-static {p1, p0, p2}, Ldev/flexy/controlcenter/FeatureFocus;->onTap(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_7

    .line 357
    :goto_3
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 358
    return-void

    .line 354
    :catch_7
    move-exception v0

    .line 355
    const-string v1, "focus tap"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
