.class final Ldev/flexy/controlcenter/LaunchTimerPanel;
.super Ldev/flexy/controlcenter/Panel;
.source "LaunchTimerPanel.java"


# static fields
.field private static final BTN_CY:F = 133.6f

.field private static final BTN_H:F = 40.0f

.field private static final BTN_LEFT:F = 25.0f

.field private static final BTN_PAD:F = 16.5f

.field private static final BTN_TEXT:F = 17.0f

.field private static final DECEL:I = 0x2

.field private static final DRAG:I = 0x1

.field private static final DUR_BASE:F = 148.3f

.field private static final DUR_RIGHT:F = 32.0f

.field private static final DUR_SIZE:F = 42.0f

.field private static final DUR_WEIGHT:I = 0x12c

.field private static final FADE:F = 64.0f

.field private static final HEIGHT:F = 178.0f

.field private static final LABEL_BASE:F = 51.5f

.field private static final LABEL_SIZE:F = 16.0f

.field static final MAX:I = 0x78

.field static final MIN:I = 0x1

.field static final ORANGE:I = -0x6dd0

.field private static final PITCH:F = 9.8f

.field private static final RADIUS:F = 44.0f

.field private static final REST:I = 0x0

.field private static final RULER_INSET:F = 12.0f

.field private static final SNAP:I = 0x3

.field private static final TAU:F = 0.4995f

.field private static final TICK_BOTTOM:F = 93.5f

.field private static final TICK_TOP:F = 60.0f

.field private static final TICK_W:F = 3.2f

.field private static final TOP:F = 13.0f

.field private static final TRI_H:F = 10.6f

.field private static final TRI_TOP:F = 100.4f

.field private static final TRI_W:F = 12.2f

.field private static final WIDTH:F = 367.0f

.field private static durations:[Ljava/lang/String;

.field private static labels:[Ljava/lang/String;

.field static lastMinutes:I

.field private static sfAskedFor:Landroid/graphics/Typeface;

.field private static volatile sfLight:Landroid/graphics/Typeface;

.field private static volatile sfLightFor:Landroid/graphics/Typeface;


# instance fields
.field private final btnPress:Ldev/flexy/controlcenter/Glass$Spring;

.field private final button:Landroid/graphics/RectF;

.field private decelFrom:F

.field private decelT:F

.field private decelTau:F

.field private decelTo:F

.field private down:Z

.field private downX:F

.field private dragging:Z

.field private final durPaint:Landroid/text/TextPaint;

.field private lastX:F

.field private mode:I

.field private motion:F

.field private onButton:Z

.field private pos:F

.field private final scratch:Landroid/graphics/RectF;

.field private final slop:F

.field private final snap:Ldev/flexy/controlcenter/Glass$Spring;

.field private startPos:F

.field private final tri:Landroid/graphics/Path;

.field private final triPaint:Landroid/graphics/Paint;

.field private value:I

.field private velocity:Landroid/view/VelocityTracker;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 83
    const/16 v0, 0xf

    sput v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->lastMinutes:I

    return-void
.end method

.method constructor <init>(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .prologue
    const/4 v0, 0x0

    const v4, 0x3b03126f    # 0.002f

    const/4 v3, 0x1

    .line 117
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 91
    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    .line 92
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e99999a    # 0.3f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    .line 108
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f333333    # 0.7f

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    .line 110
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    .line 111
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    .line 112
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    .line 113
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->triPaint:Landroid/graphics/Paint;

    .line 114
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v3}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durPaint:Landroid/text/TextPaint;

    .line 118
    iput-boolean v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->continuous:Z

    .line 119
    invoke-static {}, Ldev/flexy/controlcenter/LaunchTimerPanel;->ensureStrings()V

    .line 120
    const/16 v0, 0x78

    sget v1, Ldev/flexy/controlcenter/LaunchTimerPanel;->lastMinutes:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    .line 121
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    .line 122
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 123
    const/16 v0, 0x8

    .line 125
    :try_start_6e
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_6e .. :try_end_79} :catch_a7

    move-result v0

    .line 128
    :goto_7a
    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->slop:F

    .line 129
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durPaint:Landroid/text/TextPaint;

    const-string v1, "\'tnum\'"

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->triPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 131
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 132
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->hole(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Panel;

    .line 133
    return-void

    .line 126
    :catch_a7
    move-exception v1

    goto :goto_7a
.end method

.method private static band(F)F
    .registers 5

    .prologue
    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v2, 0x42f00000    # 120.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 381
    cmpg-float v0, p0, v1

    if-gez v0, :cond_13

    sub-float v0, p0, v1

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    add-float p0, v1, v0

    .line 383
    :cond_12
    :goto_12
    return p0

    .line 382
    :cond_13
    cmpl-float v0, p0, v2

    if-lez v0, :cond_12

    sub-float v0, p0, v2

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    add-float p0, v2, v0

    goto :goto_12
.end method

.method private drawRuler(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 31

    .prologue
    .line 295
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    .line 296
    const v4, 0x411ccccd    # 9.8f

    mul-float v14, v4, p4

    .line 297
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, p4

    add-float v15, v4, v5

    .line 298
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v5, v5, p4

    sub-float v16, v4, v5

    .line 299
    const/high16 v4, 0x42800000    # 64.0f

    mul-float v17, v4, p4

    .line 300
    sub-float v4, v16, v15

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v4, v5

    .line 301
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    div-float v7, v5, v14

    sub-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    add-int/lit8 v6, v6, -0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 302
    const/16 v6, 0x78

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    div-float/2addr v5, v14

    add-float/2addr v5, v7

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v5, v8

    add-int/lit8 v5, v5, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v18

    .line 303
    const v5, 0x404ccccd    # 3.2f

    mul-float v19, v5, p4

    .line 304
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x42700000    # 60.0f

    mul-float v6, v6, p4

    add-float v20, v5, v6

    .line 305
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x42bb0000    # 93.5f

    mul-float v6, v6, p4

    add-float v21, v5, v6

    .line 306
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x424e0000    # 51.5f

    mul-float v6, v6, p4

    add-float v8, v5, v6

    .line 307
    const v5, 0x3e0f5c29    # 0.14f

    const v6, 0x3ed1eb85    # 0.41f

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->motion:F

    mul-float/2addr v6, v7

    add-float v22, v5, v6

    move v12, v4

    .line 308
    :goto_8e
    move/from16 v0, v18

    if-gt v12, v0, :cond_1b7

    .line 309
    int-to-float v4, v12

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v14

    add-float v7, v13, v4

    .line 310
    sub-float v4, v7, v15

    div-float v4, v4, v17

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    sub-float v5, v16, v7

    div-float v5, v5, v17

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 311
    const v5, 0x3c23d70a    # 0.01f

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_ba

    .line 308
    :cond_b6
    :goto_b6
    add-int/lit8 v4, v12, 0x1

    move v12, v4

    goto :goto_8e

    .line 312
    :cond_ba
    mul-float v5, v4, v4

    const/high16 v6, 0x40400000    # 3.0f

    const/high16 v9, 0x40000000    # 2.0f

    mul-float/2addr v4, v9

    sub-float v4, v6, v4

    mul-float/2addr v5, v4

    .line 314
    const/high16 v4, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    int-to-float v9, v12

    sub-float/2addr v6, v9

    mul-float/2addr v4, v6

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v4, v6

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    .line 315
    mul-float v6, p3, v5

    const v9, 0x3ecccccd    # 0.4f

    const v10, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v10

    add-float/2addr v4, v9

    mul-float v11, v6, v4

    .line 316
    const/16 v4, -0x6dd0

    .line 317
    const/high16 v6, 0x3f800000    # 1.0f

    int-to-float v9, v12

    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    sub-float/2addr v6, v9

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    .line 318
    const/4 v9, 0x0

    cmpl-float v9, v6, v9

    if-lez v9, :cond_101

    const/16 v4, -0x6dd0

    const/4 v9, -0x1

    mul-float v6, v6, v22

    invoke-static {v4, v9, v6}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v4

    .line 320
    :cond_101
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v5, v6, v5

    .line 321
    const v6, 0x3ca3d70a    # 0.02f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_15f

    .line 322
    const/high16 v6, 0x3f800000    # 1.0f

    const v9, 0x3fcccccd    # 1.6f

    mul-float/2addr v9, v5

    add-float/2addr v6, v9

    mul-float v6, v6, v19

    .line 323
    const/high16 v9, 0x3fc00000    # 1.5f

    mul-float v9, v9, p4

    mul-float/2addr v9, v5

    .line 324
    move-object/from16 v0, p0

    iget-object v10, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v6, v23

    sub-float v23, v7, v23

    sub-float v24, v20, v9

    const/high16 v25, 0x40000000    # 2.0f

    div-float v25, v6, v25

    add-float v25, v25, v7

    add-float v9, v9, v21

    move/from16 v0, v23

    move/from16 v1, v24

    move/from16 v2, v25

    invoke-virtual {v10, v0, v1, v2, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 325
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v6, v10

    const/high16 v23, 0x40000000    # 2.0f

    div-float v6, v6, v23

    const v23, 0x3ee66666    # 0.45f

    mul-float v23, v23, v11

    mul-float v23, v23, v5

    .line 326
    move/from16 v0, v23

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v23

    move-object/from16 v0, p2

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v23

    .line 325
    move-object/from16 v0, p1

    move-object/from16 v1, v23

    invoke-virtual {v0, v9, v10, v6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 328
    :cond_15f
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v19, v9

    sub-float v9, v7, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v19, v10

    add-float/2addr v10, v7

    move/from16 v0, v20

    move/from16 v1, v21

    invoke-virtual {v6, v9, v0, v10, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 329
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v19, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v19, v10

    const/high16 v23, 0x3f800000    # 1.0f

    const v24, 0x3f0ccccd    # 0.55f

    mul-float v5, v5, v24

    sub-float v5, v23, v5

    mul-float/2addr v5, v11

    .line 330
    invoke-static {v4, v5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    move-object/from16 v0, p2

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v4

    .line 329
    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v9, v10, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 331
    rem-int/lit8 v4, v12, 0x5

    if-nez v4, :cond_b6

    .line 332
    sget-object v4, Ldev/flexy/controlcenter/LaunchTimerPanel;->labels:[Ljava/lang/String;

    div-int/lit8 v5, v12, 0x5

    aget-object v6, v4, v5

    const/high16 v9, 0x41800000    # 16.0f

    const/16 v10, 0x258

    const/16 v4, -0x6dd0

    .line 333
    invoke-static {v4, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v11

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    .line 332
    invoke-virtual/range {v4 .. v11}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    goto/16 :goto_b6

    .line 336
    :cond_1b7
    return-void
.end method

.method private endTouch(Ldev/flexy/controlcenter/CCView;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 496
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->down:Z

    .line 497
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    .line 498
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->onButton:Z

    .line 499
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 500
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->recycle()V

    .line 501
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 502
    return-void
.end method

.method private static ensureStrings()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 154
    sget-object v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durations:[Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 165
    :goto_5
    return-void

    .line 155
    :cond_6
    const/16 v0, 0x79

    new-array v3, v0, [Ljava/lang/String;

    move v2, v1

    .line 156
    :goto_b
    const/16 v0, 0x78

    if-gt v2, v0, :cond_59

    .line 157
    div-int/lit8 v0, v2, 0x3c

    .line 158
    rem-int/lit8 v4, v2, 0x3c

    .line 159
    if-lez v0, :cond_45

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ":"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v0, 0xa

    if-ge v4, v0, :cond_42

    const-string v0, "0"

    :goto_2a
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ":00"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3c
    aput-object v0, v3, v2

    .line 156
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_b

    .line 159
    :cond_42
    const-string v0, ""

    goto :goto_2a

    :cond_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ":00"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3c

    .line 161
    :cond_59
    const/16 v0, 0x19

    new-array v2, v0, [Ljava/lang/String;

    move v0, v1

    .line 162
    :goto_5e
    array-length v1, v2

    if-ge v0, v1, :cond_6c

    mul-int/lit8 v1, v0, 0x5

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5e

    .line 163
    :cond_6c
    sput-object v2, Ldev/flexy/controlcenter/LaunchTimerPanel;->labels:[Ljava/lang/String;

    .line 164
    sput-object v3, Ldev/flexy/controlcenter/LaunchTimerPanel;->durations:[Ljava/lang/String;

    goto :goto_5
.end method

.method static hole(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 10

    .prologue
    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v6, 0x40000000    # 2.0f

    .line 137
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 138
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->cutout()Landroid/graphics/Rect;

    move-result-object v1

    .line 139
    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4f

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x430c0000    # 140.0f

    mul-float/2addr v3, v0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4f

    .line 140
    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v0, v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 141
    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    .line 142
    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    div-float v3, v0, v6

    sub-float/2addr v1, v3

    .line 143
    div-float v3, v0, v6

    sub-float v3, v2, v3

    div-float v4, v0, v6

    sub-float v4, v1, v4

    div-float v5, v0, v6

    add-float/2addr v2, v5

    div-float/2addr v0, v6

    add-float/2addr v0, v1

    invoke-virtual {p1, v3, v4, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 150
    :goto_4e
    return-object p1

    .line 146
    :cond_4f
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenWPt()F

    move-result v1

    div-float/2addr v1, v6

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 147
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v2

    .line 148
    mul-float v3, v7, v0

    sub-float v3, v1, v3

    mul-float v4, v7, v0

    sub-float v4, v2, v4

    mul-float v5, v7, v0

    add-float/2addr v1, v5

    mul-float/2addr v0, v7

    add-float/2addr v0, v2

    invoke-virtual {p1, v3, v4, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_4e
.end method

.method private inButton(FFF)Z
    .registers 6

    .prologue
    .line 419
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr v0, p3

    .line 420
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v0

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_29

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_29

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v0

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_29

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, v1

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_29

    const/4 v0, 0x1

    :goto_28
    return v0

    :cond_29
    const/4 v0, 0x0

    goto :goto_28
.end method

.method static synthetic lambda$makeLight$0(Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .registers 2

    .prologue
    .line 282
    sput-object p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->sfLight:Landroid/graphics/Typeface;

    .line 283
    sput-object p1, Ldev/flexy/controlcenter/LaunchTimerPanel;->sfLightFor:Landroid/graphics/Typeface;

    .line 284
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    .line 285
    return-void
.end method

.method static synthetic lambda$makeLight$1(Landroid/graphics/Typeface;)V
    .registers 5

    .prologue
    .line 269
    const/4 v2, 0x0

    .line 270
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 271
    :try_start_5
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/SettingsProvider;->FONT_URI:Landroid/net/Uri;

    const-string v3, "r"

    .line 272
    invoke-virtual {v0, v1, v3}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_10} :catch_3e

    move-result-object v1

    .line 273
    if-eqz v1, :cond_4d

    .line 274
    :try_start_13
    new-instance v0, Landroid/graphics/Typeface$Builder;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/graphics/Typeface$Builder;-><init>(Ljava/io/FileDescriptor;)V

    const-string v3, "\'wght\' 300"

    .line 275
    invoke-virtual {v0, v3}, Landroid/graphics/Typeface$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/Typeface$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Typeface$Builder;->build()Landroid/graphics/Typeface;
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_25} :catch_37

    move-result-object v0

    .line 277
    :goto_26
    if-eqz v1, :cond_2b

    :try_start_28
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_2b} :catch_4b

    .line 281
    :cond_2b
    :goto_2b
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/LaunchTimerPanel$$Lambda$2;->lambdaFactory$(Landroid/graphics/Typeface;Landroid/graphics/Typeface;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 286
    return-void

    .line 271
    :catch_37
    move-exception v0

    if-eqz v1, :cond_3d

    :try_start_3a
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3d} :catch_46

    :cond_3d
    :goto_3d
    :try_start_3d
    throw v0
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3d .. :try_end_3e} :catch_3e

    .line 277
    :catch_3e
    move-exception v1

    move-object v0, v2

    .line 278
    :goto_40
    const-string v2, "timer: light SF Pro"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2b

    .line 271
    :catch_46
    move-exception v1

    :try_start_47
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_4a} :catch_3e

    goto :goto_3d

    .line 277
    :catch_4b
    move-exception v1

    goto :goto_40

    :cond_4d
    move-object v0, v2

    goto :goto_26
.end method

.method private static lightSf()Landroid/graphics/Typeface;
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 256
    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->text()Landroid/graphics/Typeface;

    move-result-object v1

    .line 257
    if-nez v1, :cond_8

    .line 263
    :cond_7
    :goto_7
    return-object v0

    .line 258
    :cond_8
    sget-object v2, Ldev/flexy/controlcenter/LaunchTimerPanel;->sfLightFor:Landroid/graphics/Typeface;

    if-ne v2, v1, :cond_f

    sget-object v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->sfLight:Landroid/graphics/Typeface;

    goto :goto_7

    .line 259
    :cond_f
    sget-object v2, Ldev/flexy/controlcenter/LaunchTimerPanel;->sfAskedFor:Landroid/graphics/Typeface;

    if-eq v2, v1, :cond_7

    .line 260
    sput-object v1, Ldev/flexy/controlcenter/LaunchTimerPanel;->sfAskedFor:Landroid/graphics/Typeface;

    .line 261
    invoke-static {v1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->makeLight(Landroid/graphics/Typeface;)V

    goto :goto_7
.end method

.method private static makeLight(Landroid/graphics/Typeface;)V
    .registers 3

    .prologue
    .line 268
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    invoke-static {p0}, Ldev/flexy/controlcenter/LaunchTimerPanel$$Lambda$1;->lambdaFactory$(Landroid/graphics/Typeface;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_c

    .line 290
    :goto_b
    return-void

    .line 287
    :catch_c
    move-exception v0

    .line 288
    const-string v1, "timer: light SF Pro"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b
.end method

.method private recycle()V
    .registers 2

    .prologue
    .line 505
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_c

    .line 506
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 507
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    .line 509
    :cond_c
    return-void
.end method

.method private release(Ldev/flexy/controlcenter/CCView;)V
    .registers 9

    .prologue
    const/16 v6, 0x78

    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 395
    .line 396
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_80

    .line 397
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 398
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    neg-float v0, v0

    const v2, 0x411ccccd    # 9.8f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v2, v3

    div-float/2addr v0, v2

    .line 400
    :goto_1f
    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    .line 401
    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_7c

    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    const/high16 v4, 0x42f00000    # 120.0f

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_7c

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7c

    .line 402
    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    const v4, 0x3effbe77    # 0.4995f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    .line 403
    iget v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    sub-float v4, v3, v4

    div-float/2addr v4, v0

    .line 404
    const v5, 0x3d75c28f    # 0.06f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_7c

    const/high16 v5, 0x3fc00000    # 1.5f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_7c

    .line 405
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelFrom:F

    .line 406
    iput v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTo:F

    .line 407
    iput v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTau:F

    .line 408
    iput v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelT:F

    .line 409
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    .line 414
    :goto_7b
    return-void

    .line 413
    :cond_7c
    invoke-direct {p0, v2, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->snapTo(FF)V

    goto :goto_7b

    :cond_80
    move v0, v1

    goto :goto_1f
.end method

.method private snapTo(FF)V
    .registers 6

    .prologue
    .line 387
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 388
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, -0x3e600000    # -20.0f

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 389
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3e99999a    # 0.3f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 390
    const/4 v0, 0x3

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    .line 391
    return-void
.end method

.method private start(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    .line 512
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    sput v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->lastMinutes:I

    .line 513
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 515
    :try_start_7
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchActions;->startTimer(I)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_c} :catch_d

    .line 519
    :goto_c
    return-void

    .line 516
    :catch_d
    move-exception v0

    .line 517
    const-string v1, "timer start"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method private tick(Ldev/flexy/controlcenter/CCView;)V
    .registers 5

    .prologue
    .line 373
    const/4 v0, 0x1

    const/16 v1, 0x78

    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 374
    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    if-eq v0, v1, :cond_1f

    .line 375
    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    .line 376
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->closing:Z

    if-nez v0, :cond_1f

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 378
    :cond_1f
    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 11

    .prologue
    const v6, 0x3a83126f    # 0.001f

    .line 197
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 198
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->closing:Z

    if-eqz v1, :cond_1c

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_16
    mul-float/2addr v0, p3

    .line 199
    cmpg-float v1, v0, v6

    if-gtz v1, :cond_1f

    .line 209
    :cond_1b
    :goto_1b
    return-void

    .line 198
    :cond_1c
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_16

    .line 200
    :cond_1f
    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->radius:F

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 201
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    const/high16 v1, -0x1000000

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    iget-boolean v5, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->continuous:Z

    move-object v0, p2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 202
    invoke-virtual {p0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->contentAlpha()F

    move-result v0

    mul-float/2addr v0, p3

    .line 203
    cmpl-float v1, v0, v6

    if-lez v1, :cond_1b

    .line 204
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 205
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 206
    invoke-virtual {p0, p1, p2, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 207
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_1b
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 16

    .prologue
    const/high16 v11, 0x42280000    # 42.0f

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v10, -0x6dd0

    .line 213
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v8

    .line 214
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    .line 215
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 216
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 217
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 218
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    neg-float v0, v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 219
    invoke-direct {p0, p1, p2, p3, v8}, Ldev/flexy/controlcenter/LaunchTimerPanel;->drawRuler(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 220
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->triPaint:Landroid/graphics/Paint;

    invoke-static {v10, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->triPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 223
    const v0, 0x3d23d70a    # 0.04f

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v0, v1

    sub-float v0, v3, v0

    .line 224
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float/2addr v1, v0

    div-float/2addr v1, v4

    .line 225
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v0, v2

    div-float v3, v0, v4

    .line 226
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v2, v1

    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float/2addr v4, v3

    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    add-float/2addr v1, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    .line 227
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    add-float/2addr v5, v3

    .line 226
    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 228
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    const v0, 0x3e19999a    # 0.15f

    const v1, 0x3dcccccd    # 0.1f

    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    mul-float/2addr v0, p3

    invoke-static {v10, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 230
    sget-object v2, Ldev/flexy/controlcenter/FeatureLaunchers$T;->START:Ljava/lang/String;

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->scratch:Landroid/graphics/RectF;

    .line 231
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v8

    add-float v4, v0, v1

    const/high16 v5, 0x41880000    # 17.0f

    const/16 v6, 0x258

    invoke-static {v10, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    move-object v0, p2

    move-object v1, p1

    .line 230
    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 233
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durPaint:Landroid/text/TextPaint;

    mul-float v1, v11, v8

    const/16 v2, 0x12c

    invoke-static {v10, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    invoke-static {v0, v1, v11, v2, v3}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 234
    invoke-static {}, Ldev/flexy/controlcenter/LaunchTimerPanel;->lightSf()Landroid/graphics/Typeface;

    move-result-object v0

    .line 235
    if-eqz v0, :cond_e0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 236
    :cond_e0
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durPaint:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 237
    sget-object v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durations:[Ljava/lang/String;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    aget-object v0, v0, v1

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x42000000    # 32.0f

    mul-float/2addr v2, v8

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const v3, 0x43144ccd    # 148.3f

    mul-float/2addr v3, v8

    add-float/2addr v2, v3

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->durPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 239
    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 240
    return-void
.end method

.method keepsOnRotation()Z
    .registers 2

    .prologue
    .line 524
    const/4 v0, 0x0

    return v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 11

    .prologue
    const v5, 0x43b78000    # 367.0f

    const v8, 0x4129999a    # 10.6f

    const v7, 0x40c33333    # 6.1f

    .line 171
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 174
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWPt()F

    move-result v1

    sub-float/2addr v1, v5

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 175
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {p1, v4}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v4

    add-float/2addr v1, v5

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    const/high16 v5, 0x433f0000    # 191.0f

    invoke-virtual {p1, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    invoke-virtual {v2, v3, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 176
    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v1, v0

    iput v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->toRadius:F

    .line 177
    const/high16 v1, 0x41880000    # 17.0f

    const/16 v2, 0x258

    const/4 v3, -0x1

    invoke-virtual {p1, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/FeatureLaunchers$T;->START:Ljava/lang/String;

    .line 178
    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 179
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41c80000    # 25.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 180
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->button:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const v5, 0x42e33334    # 113.600006f

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    add-float/2addr v1, v2

    const/high16 v5, 0x42040000    # 33.0f

    mul-float/2addr v5, v0

    add-float/2addr v1, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const v6, 0x4319999a    # 153.6f

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    invoke-virtual {v3, v2, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 182
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 183
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const v3, 0x42c8cccd    # 100.4f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 184
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->rewind()V

    .line 185
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 186
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    mul-float v4, v7, v0

    add-float/2addr v4, v1

    mul-float v5, v8, v0

    add-float/2addr v5, v2

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 187
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    mul-float v4, v7, v0

    sub-float/2addr v1, v4

    mul-float v4, v8, v0

    add-float/2addr v2, v4

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 188
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->tri:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 189
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->triPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/CornerPathEffect;

    const v3, 0x3fe66666    # 1.8f

    mul-float/2addr v0, v3

    invoke-direct {v2, v0}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 190
    return-void
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .prologue
    .line 529
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->value:I

    sput v0, Ldev/flexy/controlcenter/LaunchTimerPanel;->lastMinutes:I

    .line 530
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->recycle()V

    .line 531
    return-void
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 14

    .prologue
    const/16 v8, 0x78

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 426
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 427
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 428
    const/4 v2, 0x6

    if-ne v1, v2, :cond_1b

    .line 431
    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->downX:F

    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->lastX:F

    sub-float v3, p3, v3

    add-float/2addr v2, v3

    iput v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->downX:F

    .line 433
    :cond_1b
    iput p3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->lastX:F

    .line 434
    packed-switch v1, :pswitch_data_13e

    .line 493
    :cond_20
    :goto_20
    return-void

    .line 436
    :pswitch_21
    iput-boolean v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->down:Z

    .line 437
    iput-boolean v6, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    .line 438
    iput p3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->downX:F

    .line 439
    invoke-direct {p0, p3, p4, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->inButton(FFF)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->onButton:Z

    .line 440
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->onButton:Z

    if-eqz v0, :cond_3c

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3e4ccccd    # 0.2f

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v7, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 442
    :cond_3c
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    if-eqz v0, :cond_42

    iput v6, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    .line 443
    :cond_42
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->startPos:F

    .line 444
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->recycle()V

    .line 445
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    .line 446
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 447
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_20

    .line 450
    :pswitch_58
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->down:Z

    if-eqz v1, :cond_20

    .line 451
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_65

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 452
    :cond_65
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->onButton:Z

    if-eqz v1, :cond_80

    .line 453
    invoke-direct {p0, p3, p4, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->inButton(FFF)Z

    move-result v0

    if-nez v0, :cond_20

    .line 454
    iput-boolean v6, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->onButton:Z

    .line 455
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v5, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 456
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_20

    .line 460
    :cond_80
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    if-nez v1, :cond_9a

    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->downX:F

    sub-float v1, p3, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->slop:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_9a

    .line 461
    iput-boolean v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    .line 462
    iput p3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->downX:F

    .line 463
    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    iput v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->startPos:F

    .line 465
    :cond_9a
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    if-eqz v1, :cond_20

    .line 466
    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->startPos:F

    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->downX:F

    sub-float v2, p3, v2

    const v3, 0x411ccccd    # 9.8f

    mul-float/2addr v0, v3

    div-float v0, v2, v0

    sub-float v0, v1, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->band(F)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    .line 467
    iput v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    .line 468
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->tick(Ldev/flexy/controlcenter/CCView;)V

    .line 469
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_20

    .line 473
    :pswitch_bc
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->down:Z

    if-eqz v1, :cond_20

    .line 474
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_c9

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p2}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 475
    :cond_c9
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->onButton:Z

    if-eqz v1, :cond_db

    invoke-direct {p0, p3, p4, v0}, Ldev/flexy/controlcenter/LaunchTimerPanel;->inButton(FFF)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 476
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->start(Ldev/flexy/controlcenter/CCView;)V

    .line 482
    :cond_d6
    :goto_d6
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    goto/16 :goto_20

    .line 477
    :cond_db
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    if-eqz v0, :cond_e3

    .line 478
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->release(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_d6

    .line 479
    :cond_e3
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_fe

    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    cmpg-float v0, v0, v7

    if-ltz v0, :cond_fe

    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    const/high16 v1, 0x42f00000    # 120.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_d6

    .line 480
    :cond_fe
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0, v5}, Ldev/flexy/controlcenter/LaunchTimerPanel;->snapTo(FF)V

    goto :goto_d6

    .line 485
    :pswitch_111
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->dragging:Z

    if-nez v0, :cond_126

    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    if-eq v0, v4, :cond_126

    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_138

    .line 486
    :cond_126
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0, v5}, Ldev/flexy/controlcenter/LaunchTimerPanel;->snapTo(FF)V

    .line 488
    :cond_138
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    goto/16 :goto_20

    .line 434
    nop

    :pswitch_data_13e
    .packed-switch 0x0
        :pswitch_21
        :pswitch_bc
        :pswitch_58
        :pswitch_111
    .end packed-switch
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 10

    .prologue
    const/4 v6, 0x0

    const/4 v1, 0x1

    .line 342
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v0

    .line 343
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->btnPress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v2, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v2

    or-int/2addr v0, v2

    .line 344
    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_68

    .line 345
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelT:F

    add-float/2addr v0, p2

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelT:F

    .line 346
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTo:F

    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelFrom:F

    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTo:F

    sub-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelT:F

    neg-float v3, v3

    iget v4, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTau:F

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    .line 347
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTo:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_44

    .line 348
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->decelTo:F

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    .line 349
    iput v6, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    :cond_44
    move v0, v1

    .line 361
    :cond_45
    :goto_45
    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    if-nez v2, :cond_85

    const/4 v2, 0x0

    .line 362
    :goto_4a
    iget v3, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->motion:F

    cmpl-float v3, v3, v2

    if-eqz v3, :cond_95

    .line 363
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->motion:F

    cmpl-float v0, v2, v0

    if-lez v0, :cond_88

    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->motion:F

    const v3, 0x3dcccccd    # 0.1f

    div-float v3, p2, v3

    add-float/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 364
    :goto_62
    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->motion:F

    .line 367
    :goto_64
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchTimerPanel;->tick(Ldev/flexy/controlcenter/CCView;)V

    .line 368
    return v1

    .line 352
    :cond_68
    iget v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_45

    .line 353
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    .line 354
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v2, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    .line 355
    if-nez v0, :cond_83

    .line 356
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->snap:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->pos:F

    .line 357
    iput v6, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->mode:I

    :cond_83
    move v0, v1

    .line 359
    goto :goto_45

    .line 361
    :cond_85
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_4a

    .line 364
    :cond_88
    iget v0, p0, Ldev/flexy/controlcenter/LaunchTimerPanel;->motion:F

    const v3, 0x3eb33333    # 0.35f

    div-float v3, p2, v3

    sub-float/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_62

    :cond_95
    move v1, v0

    goto :goto_64
.end method
