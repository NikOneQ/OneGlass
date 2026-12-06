.class final Ldev/flexy/controlcenter/LiquidToggle;
.super Ljava/lang/Object;
.source "LiquidToggle.java"


# static fields
.field static final H:F = 28.0f

.field static final HOLD_MS:J = 0x9c4L

.field static final PAD:F = 2.0f

.field private static final PRESSED:F = 1.5f

.field static final THUMB_H:F = 24.0f

.field static final THUMB_W:F = 40.0f

.field static final TRACK_OFF:I = 0x5c787880

.field static final TRAVEL:F = 20.0f

.field static final W:F = 64.0f


# instance fields
.field private down:Z

.field private downX:F

.field private dragged:Z

.field private fraction:F

.field private holdUntil:J

.field private init:Z

.field private lastValue:F

.field private lastX:F

.field private final look:Ldev/flexy/controlcenter/Glass$Look;

.field private final press:Ldev/flexy/controlcenter/Glass$Spring;

.field private pt:F

.field private releasePending:Z

.field private final scaleX:Ldev/flexy/controlcenter/Glass$Spring;

.field private final scaleY:Ldev/flexy/controlcenter/Glass$Spring;

.field private final thumb:Landroid/graphics/RectF;

.field private final track:Landroid/graphics/RectF;

.field private final value:Ldev/flexy/controlcenter/Glass$Spring;

.field private final velocity:Ldev/flexy/controlcenter/Glass$Spring;


# direct methods
.method constructor <init>()V
    .registers 8

    .prologue
    const/high16 v3, 0x437a0000    # 250.0f

    const/high16 v6, 0x41200000    # 10.0f

    const v2, 0x3a83126f    # 0.001f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x447a0000    # 1000.0f

    invoke-direct {v0, v5, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    .line 55
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x447a0000    # 1000.0f

    invoke-direct {v0, v5, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    .line 56
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f19999a    # 0.6f

    invoke-direct {v0, v1, v3, v2}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    .line 57
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f333333    # 0.7f

    invoke-direct {v0, v1, v3, v2}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    .line 58
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x43960000    # 300.0f

    const v3, 0x3c23d70a    # 0.01f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->velocity:Ldev/flexy/controlcenter/Glass$Spring;

    .line 59
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    .line 61
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    .line 62
    iput v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    .line 75
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 76
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 77
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 78
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 79
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v6, v0, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    .line 80
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v6, v0, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    .line 81
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    .line 82
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v5, v0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    .line 83
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/4 v1, 0x1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    .line 84
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3eaaaaab

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    .line 85
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3e2aaaab

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    .line 86
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v1, 0x40000000    # 2.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    .line 87
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 88
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 89
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v1, 0x40800000    # 4.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    .line 90
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3f2aaaab

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    .line 91
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3d4ccccd    # 0.05f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    .line 95
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 96
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    .line 97
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    .line 98
    return-void
.end method

.method private animateTo(F)V
    .registers 3

    .prologue
    .line 161
    iput p1, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 162
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iput p1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 163
    invoke-direct {p0}, Ldev/flexy/controlcenter/LiquidToggle;->pressIn()V

    .line 164
    invoke-direct {p0}, Ldev/flexy/controlcenter/LiquidToggle;->releaseLater()V

    .line 165
    return-void
.end method

.method private applyPress(F)V
    .registers 5

    .prologue
    const/high16 v2, 0x40800000    # 4.0f

    .line 315
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, p1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 316
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, p1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 317
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, p1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    .line 318
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iput p1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 319
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    mul-float v1, v2, p1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    .line 320
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    mul-float v1, v2, p1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    .line 321
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr v1, p1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    .line 322
    return-void
.end method

.method private pressIn()V
    .registers 4

    .prologue
    const/high16 v2, 0x3fc00000    # 1.5f

    .line 149
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 150
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iput v2, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 151
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iput v2, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 152
    return-void
.end method

.method private releaseLater()V
    .registers 2

    .prologue
    .line 156
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    .line 157
    return-void
.end method


# virtual methods
.method cancel(Z)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 250
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    if-nez v0, :cond_6

    .line 256
    :goto_5
    return-void

    .line 251
    :cond_6
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    .line 252
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    .line 253
    if-eqz p1, :cond_1a

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_e
    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 254
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 255
    invoke-direct {p0}, Ldev/flexy/controlcenter/LiquidToggle;->releaseLater()V

    goto :goto_5

    .line 253
    :cond_1a
    const/4 v0, 0x0

    goto :goto_e
.end method

.method down(F)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 201
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    .line 202
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    .line 203
    iput p1, p0, Ldev/flexy/controlcenter/LiquidToggle;->downX:F

    .line 204
    iput p1, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastX:F

    .line 205
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    .line 206
    invoke-direct {p0}, Ldev/flexy/controlcenter/LiquidToggle;->pressIn()V

    .line 207
    return-void
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 16

    .prologue
    const v7, -0x41b33333    # -0.2f

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/high16 v10, 0x40000000    # 2.0f

    const/high16 v9, 0x3f800000    # 1.0f

    .line 272
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_11

    .line 311
    :goto_10
    return-void

    .line 273
    :cond_11
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v9, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 274
    const v1, 0x5c787880

    const v2, -0xcf2ea8

    invoke-static {v1, v2, v0}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v6

    .line 275
    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v3, v0, v10

    invoke-static {v6, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    move-object v0, p2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 277
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->velocity:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/high16 v1, 0x42480000    # 50.0f

    div-float/2addr v0, v1

    .line 278
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v2, 0x3e4ccccd    # 0.2f

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v2, v9, v2

    div-float/2addr v1, v2

    .line 279
    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v0, v9, v0

    mul-float/2addr v0, v2

    .line 280
    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x41a00000    # 20.0f

    iget-object v7, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v7, v7, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    iget v4, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 281
    iget-object v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 282
    const/high16 v4, 0x41a00000    # 20.0f

    iget v7, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    mul-float/2addr v4, v7

    mul-float/2addr v1, v4

    .line 283
    const/high16 v4, 0x41400000    # 12.0f

    iget v7, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    mul-float/2addr v4, v7

    mul-float/2addr v0, v4

    .line 284
    iget-object v4, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    sub-float v7, v2, v1

    sub-float v8, v3, v0

    add-float/2addr v1, v2

    add-float/2addr v0, v3

    invoke-virtual {v4, v7, v8, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 285
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v9, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 286
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->glassReady()Z

    move-result v1

    if-eqz v1, :cond_b3

    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_ec

    .line 288
    :cond_b3
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->glassReady()Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 289
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/4 v1, -0x1

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 290
    invoke-direct {p0, v11}, Ldev/flexy/controlcenter/LiquidToggle;->applyPress(F)V

    .line 291
    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v4, v0, v10

    const/4 v7, 0x0

    move-object v0, p2

    move-object v1, p1

    move v6, p3

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    goto/16 :goto_10

    .line 293
    :cond_d6
    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v3, v0, v10

    const/4 v0, -0x1

    invoke-static {v0, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    move-object v0, p2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    goto/16 :goto_10

    .line 298
    :cond_ec
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->glassSamples()Z

    move-result v1

    if-eqz v1, :cond_12d

    .line 300
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v2, 0x437f0000    # 255.0f

    sub-float v3, v9, v0

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    const v3, 0xffffff

    or-int/2addr v2, v3

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 301
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LiquidToggle;->applyPress(F)V

    .line 302
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    const v2, 0x3f2aaaab

    const v3, 0x3daaaaa8

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v0, v3

    invoke-virtual {p2, v1, v6, v2, v0}, Ldev/flexy/controlcenter/CCView;->glassUnderlay(Landroid/graphics/RectF;IFF)V

    .line 310
    :goto_118
    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v4, v0, v10

    const/4 v7, 0x0

    move-object v0, p2

    move-object v1, p1

    move v6, p3

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    goto/16 :goto_10

    .line 307
    :cond_12d
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->look:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v2, 0x437f0000    # 255.0f

    const v3, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v0

    sub-float v3, v9, v3

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    const v3, 0xffffff

    or-int/2addr v2, v3

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 308
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LiquidToggle;->applyPress(F)V

    sput p3, Ldev/flexy/controlcenter/LiquidKnob;->alpha:F

    move-object v1, p1

    iget-object v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->thumb:Landroid/graphics/RectF;

    iget-object v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    move v4, v6

    move v5, v0

    invoke-static {v1, v2, v3, v4, v5}, Ldev/flexy/controlcenter/LiquidKnob;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)Z

    move-result v1

    if-nez v1, :goto_10

    const/4 v5, 0x0

    goto :goto_118
.end method

.method flip(Z)V
    .registers 6

    .prologue
    .line 260
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x9c4

    add-long/2addr v0, v2

    iput-wide v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->holdUntil:J

    .line 261
    if-eqz p1, :cond_11

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_d
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LiquidToggle;->animateTo(F)V

    .line 262
    return-void

    .line 261
    :cond_11
    const/4 v0, 0x0

    goto :goto_d
.end method

.method held()Z
    .registers 2

    .prologue
    .line 265
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    return v0
.end method

.method hit(FF)Z
    .registers 5

    .prologue
    .line 140
    const/high16 v0, 0x41000000    # 8.0f

    iget v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    mul-float/2addr v0, v1

    .line 141
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v0

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_2b

    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_2b

    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v0

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_2b

    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, v1

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_2b

    const/4 v0, 0x1

    :goto_2a
    return v0

    :cond_2b
    const/4 v0, 0x0

    goto :goto_2a
.end method

.method layout(FFF)V
    .registers 8

    .prologue
    const/high16 v3, 0x41600000    # 14.0f

    .line 124
    iput p3, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    .line 125
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    const/high16 v1, 0x42800000    # 64.0f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    mul-float v2, v3, p3

    sub-float v2, p2, v2

    mul-float/2addr v3, p3

    add-float/2addr v3, p2

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 126
    return-void
.end method

.method layoutCentered(FFF)V
    .registers 5

    .prologue
    .line 130
    const/high16 v0, 0x42000000    # 32.0f

    mul-float/2addr v0, p3

    add-float/2addr v0, p1

    invoke-virtual {p0, v0, p2, p3}, Ldev/flexy/controlcenter/LiquidToggle;->layout(FFF)V

    .line 131
    return-void
.end method

.method move(FF)V
    .registers 7

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    .line 211
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    if-nez v0, :cond_7

    .line 222
    :cond_6
    :goto_6
    return-void

    .line 212
    :cond_7
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    if-nez v0, :cond_28

    iget v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->downX:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, p2

    if-lez v0, :cond_28

    .line 213
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    .line 214
    iget v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->downX:F

    iget v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->downX:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastX:F

    .line 216
    :cond_28
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    if-eqz v0, :cond_6

    .line 217
    iget v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastX:F

    sub-float v0, p1, v0

    const/high16 v1, 0x41a00000    # 20.0f

    iget v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->pt:F

    mul-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    .line 218
    iput p1, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastX:F

    .line 219
    const/4 v1, 0x0

    iget v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    add-float/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 220
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 221
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x9c4

    add-long/2addr v0, v2

    iput-wide v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->holdUntil:J

    goto :goto_6
.end method

.method step(FZ)Z
    .registers 13

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 169
    if-eqz p2, :cond_86

    move v0, v1

    .line 170
    :goto_8
    iget-boolean v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->init:Z

    if-nez v5, :cond_88

    .line 171
    iput-boolean v4, p0, Ldev/flexy/controlcenter/LiquidToggle;->init:Z

    .line 172
    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 173
    iget-object v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 174
    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastValue:F

    .line 179
    :cond_17
    :goto_17
    cmpg-float v0, p1, v2

    if-gtz v0, :cond_1e

    const p1, 0x3c088889

    .line 180
    :cond_1e
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    .line 182
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v6, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastValue:F

    sub-float/2addr v0, v6

    div-float/2addr v0, p1

    .line 183
    iget-object v6, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v6, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastValue:F

    .line 184
    iget-object v6, p0, Ldev/flexy/controlcenter/LiquidToggle;->velocity:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz v5, :cond_a1

    :goto_36
    iput v0, v6, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 185
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    if-eqz v0, :cond_62

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    if-nez v0, :cond_62

    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget-object v6, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    sub-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v6, 0x3ccccccd    # 0.025f

    cmpg-float v0, v0, v6

    if-gez v0, :cond_62

    .line 186
    iput-boolean v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    .line 187
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iput v2, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 188
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 189
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 191
    :cond_62
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    or-int/2addr v0, v5

    .line 192
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 193
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 194
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->velocity:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 195
    if-nez v0, :cond_84

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    if-eqz v0, :cond_a3

    :cond_84
    move v0, v4

    :goto_85
    return v0

    :cond_86
    move v0, v2

    .line 169
    goto :goto_8

    .line 175
    :cond_88
    iget-boolean v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    if-nez v5, :cond_17

    iget v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    cmpl-float v5, v5, v0

    if-eqz v5, :cond_17

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Ldev/flexy/controlcenter/LiquidToggle;->holdUntil:J

    cmp-long v5, v6, v8

    if-ltz v5, :cond_17

    .line 177
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LiquidToggle;->animateTo(F)V

    goto/16 :goto_17

    :cond_a1
    move v0, v2

    .line 184
    goto :goto_36

    :cond_a3
    move v0, v3

    .line 195
    goto :goto_85
.end method

.method takeFrom(Ldev/flexy/controlcenter/LiquidToggle;)V
    .registers 4

    .prologue
    .line 102
    if-eqz p1, :cond_4

    if-ne p1, p0, :cond_5

    .line 118
    :cond_4
    :goto_4
    return-void

    .line 103
    :cond_5
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 104
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 105
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 106
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 107
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 108
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 109
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->scaleX:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 110
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 111
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->scaleY:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 112
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->velocity:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p1, Ldev/flexy/controlcenter/LiquidToggle;->velocity:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 113
    iget v0, p1, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 114
    iget-boolean v0, p1, Ldev/flexy/controlcenter/LiquidToggle;->init:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->init:Z

    .line 115
    iget-boolean v0, p1, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->releasePending:Z

    .line 116
    iget-wide v0, p1, Ldev/flexy/controlcenter/LiquidToggle;->holdUntil:J

    iput-wide v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->holdUntil:J

    .line 117
    iget v0, p1, Ldev/flexy/controlcenter/LiquidToggle;->lastValue:F

    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->lastValue:F

    goto :goto_4
.end method

.method track()Landroid/graphics/RectF;
    .registers 2

    .prologue
    .line 135
    iget-object v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->track:Landroid/graphics/RectF;

    return-object v0
.end method

.method up(ZZ)I
    .registers 11

    .prologue
    const/4 v2, 0x1

    const/4 v4, -0x1

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 229
    iget-boolean v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    if-nez v5, :cond_b

    .line 245
    :goto_a
    return v4

    .line 230
    :cond_b
    iput-boolean v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->down:Z

    .line 232
    iget-boolean v5, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    if-eqz v5, :cond_3d

    .line 233
    iget v4, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_1a

    move v0, v1

    :cond_1a
    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 234
    iget v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3b

    move v0, v2

    .line 241
    :goto_23
    iget-object v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->value:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 242
    if-ltz v0, :cond_34

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x9c4

    add-long/2addr v4, v6

    iput-wide v4, p0, Ldev/flexy/controlcenter/LiquidToggle;->holdUntil:J

    .line 243
    :cond_34
    iput-boolean v3, p0, Ldev/flexy/controlcenter/LiquidToggle;->dragged:Z

    .line 244
    invoke-direct {p0}, Ldev/flexy/controlcenter/LiquidToggle;->releaseLater()V

    move v4, v0

    .line 245
    goto :goto_a

    :cond_3b
    move v0, v3

    .line 234
    goto :goto_23

    .line 235
    :cond_3d
    if-eqz p2, :cond_4f

    .line 236
    if-eqz p1, :cond_4b

    :goto_41
    iput v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    .line 237
    iget v0, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_4d

    :goto_49
    move v0, v2

    goto :goto_23

    :cond_4b
    move v0, v1

    .line 236
    goto :goto_41

    :cond_4d
    move v2, v3

    .line 237
    goto :goto_49

    .line 239
    :cond_4f
    if-eqz p1, :cond_55

    :goto_51
    iput v1, p0, Ldev/flexy/controlcenter/LiquidToggle;->fraction:F

    move v0, v4

    goto :goto_23

    :cond_55
    move v1, v0

    goto :goto_51
.end method
