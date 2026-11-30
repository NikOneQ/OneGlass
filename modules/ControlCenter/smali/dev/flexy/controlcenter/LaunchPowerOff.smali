.class final Ldev/flexy/controlcenter/LaunchPowerOff;
.super Ldev/flexy/controlcenter/Panel;
.source "LaunchPowerOff.java"


# static fields
.field private static final CANCEL_D:F = 64.0f

.field private static final CANCEL_FROM_BOTTOM:F = 112.0f

.field private static final COMMIT:F = 0.85f

.field private static final DIM:I = -0x67000000

.field private static final GLASS:Ldev/flexy/controlcenter/Glass$Look;

.field private static final HOLD_MS:J = 0x1f4L

.field private static final KNOB_D:F = 56.0f

.field private static final KNOB_INSET:F = 4.0f

.field private static final SHIMMER_BAND:F = 100.0f

.field private static final SHIMMER_MS:J = 0xaf0L

.field private static final TEXT_SIZE:F = 17.0f

.field private static final TOGGLE_CY:F = 168.0f

.field private static final TOGGLE_H:F = 34.0f

.field private static final TOGGLE_PAD:F = 16.0f

.field private static final TOGGLE_TEXT:F = 15.0f

.field private static final TRACK_H:F = 64.0f

.field private static final TRACK_TOP:F = 70.0f

.field private static final TRACK_W:F = 320.0f


# instance fields
.field private final black:Ldev/flexy/controlcenter/Glass$Spring;

.field private final cancel:Landroid/graphics/RectF;

.field private final cancelNow:Landroid/graphics/RectF;

.field private final cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

.field private committed:Z

.field private downCancel:Z

.field private downEmpty:Z

.field private downToggle:Z

.field private downTrack:Z

.field private downX:F

.field private downY:F

.field private dragKnob:Z

.field private final hold:Ljava/lang/Runnable;

.field private final knob:Ldev/flexy/controlcenter/Glass$Spring;

.field private knobStart:F

.field private lastX:F

.field private lastY:F

.field private final modeT:Ldev/flexy/controlcenter/Glass$Spring;

.field private moved:Z

.field private owner:Ldev/flexy/controlcenter/CCView;

.field private final powerButton:Landroid/graphics/RectF;

.field private restart:Z

.field private final scratch:Landroid/graphics/RectF;

.field private final shimmer:Landroid/graphics/LinearGradient;

.field private final shimmerMatrix:Landroid/graphics/Matrix;

.field private final shine:Landroid/text/TextPaint;

.field private final slop:F

.field private final textSize:[F

.field private final textW:[F

.field private final timeout:Ljava/lang/Runnable;

.field private final toggle:Landroid/graphics/RectF;

.field private final togglePress:Ldev/flexy/controlcenter/Glass$Spring;

.field private final toggleW:[F

.field private final track:Landroid/graphics/RectF;

.field private final trackNow:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 59
    invoke-static {}, Ldev/flexy/controlcenter/LaunchPowerOff;->makeGlass()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->GLASS:Ldev/flexy/controlcenter/Glass$Look;

    return-void
.end method

.method constructor <init>(Ldev/flexy/controlcenter/CCView;)V
    .registers 11

    .prologue
    const/high16 v7, 0x3e800000    # 0.25f

    const/4 v8, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const v6, 0x3b03126f    # 0.002f

    const/4 v1, 0x0

    .line 104
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 61
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    .line 62
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    .line 63
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    .line 64
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggle:Landroid/graphics/RectF;

    .line 65
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    .line 66
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    .line 67
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f400000    # 0.75f

    const v4, 0x3ee66666    # 0.45f

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v4

    const v5, 0x3a83126f    # 0.001f

    invoke-direct {v0, v2, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    .line 68
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3e99999a    # 0.3f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v3, v2, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    .line 69
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v3, v2, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->black:Ldev/flexy/controlcenter/Glass$Spring;

    .line 70
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3f333333    # 0.7f

    invoke-static {v7}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v4

    invoke-direct {v0, v2, v4, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    .line 72
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3f333333    # 0.7f

    invoke-static {v7}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v4

    invoke-direct {v0, v2, v4, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    .line 74
    new-instance v0, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    .line 75
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v2, 0x3

    new-array v5, v2, [I

    fill-array-data v5, :array_f2

    const/4 v2, 0x3

    new-array v6, v2, [F

    fill-array-data v6, :array_fc

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v4, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shimmer:Landroid/graphics/LinearGradient;

    .line 78
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shimmerMatrix:Landroid/graphics/Matrix;

    .line 81
    new-array v0, v8, [F

    fill-array-data v0, :array_106

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:[F

    .line 82
    new-array v0, v8, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:[F

    .line 84
    new-array v0, v8, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggleW:[F

    .line 100
    invoke-static {p0}, Ldev/flexy/controlcenter/LaunchPowerOff$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/LaunchPowerOff;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    .line 101
    invoke-static {p0}, Ldev/flexy/controlcenter/LaunchPowerOff$$Lambda$2;->lambdaFactory$(Ldev/flexy/controlcenter/LaunchPowerOff;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    .line 295
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelNow:Landroid/graphics/RectF;

    .line 105
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->continuous:Z

    .line 106
    const/16 v0, 0x8

    .line 108
    :try_start_cf
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    :try_end_da
    .catch Ljava/lang/Throwable; {:try_start_cf .. :try_end_da} :catch_f0

    move-result v0

    .line 111
    :goto_db
    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->slop:F

    .line 112
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 113
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 114
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->black:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 116
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 117
    return-void

    .line 109
    :catch_f0
    move-exception v2

    goto :goto_db

    .line 75
    :array_f2
    .array-data 4
        -0x33000001    # -1.3421772E8f
        -0x1
        -0x33000001    # -1.3421772E8f
    .end array-data

    :array_fc
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    .line 81
    :array_106
    .array-data 4
        0x41880000    # 17.0f
        0x41880000    # 17.0f
    .end array-data
.end method

.method private commit(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 503
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 504
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3e800000    # 0.25f

    invoke-virtual {v0, v2, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 505
    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 506
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->restart:Z

    .line 508
    :try_start_13
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->powerNeedsUnlock()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 513
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 514
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 515
    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchPowerOff$$Lambda$3;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    .line 525
    :goto_26
    return-void

    .line 518
    :cond_27
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->black:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3eb33333    # 0.35f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 519
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/LaunchActions;->power(ZLjava/lang/Runnable;)V

    .line 520
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_43} :catch_44

    goto :goto_26

    .line 521
    :catch_44
    move-exception v0

    .line 522
    const-string v1, "launchers: power"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 523
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->giveUp()V

    goto :goto_26
.end method

.method private drawShimmer(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;ILjava/lang/String;FFF)V
    .registers 18

    .prologue
    .line 337
    const v0, 0x3b449ba6    # 0.003f

    cmpg-float v0, p7, v0

    if-gtz v0, :cond_8

    .line 355
    :goto_7
    return-void

    .line 338
    :cond_8
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 339
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:[F

    aget v1, v1, p3

    .line 340
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    mul-float v3, v1, v0

    const/16 v4, 0x190

    const/4 v5, -0x1

    invoke-static {v2, v3, v1, v4, v5}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 341
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:[F

    aget v2, v2, p3

    .line 342
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v2, v3

    sub-float v3, p5, v3

    .line 343
    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, v0

    .line 344
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0xaf0

    rem-long/2addr v6, v8

    long-to-float v5, v6

    const/high16 v6, 0x452f0000    # 2800.0f

    div-float/2addr v5, v6

    .line 347
    sub-float v6, v3, v4

    add-float/2addr v2, v4

    mul-float/2addr v2, v5

    add-float/2addr v2, v6

    .line 348
    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shimmer:Landroid/graphics/LinearGradient;

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 349
    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    const/high16 v5, 0x437f0000    # 255.0f

    invoke-static/range {p7 .. p7}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 350
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 351
    const/4 v5, 0x0

    invoke-virtual {p1, v2, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 352
    sub-float v2, v3, v2

    mul-float/2addr v0, v1

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v1

    add-float v0, v0, p6

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    invoke-virtual {p1, p4, v2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 353
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 354
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_7
.end method

.method private drawSlider(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 19

    .prologue
    .line 306
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    .line 307
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 308
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 309
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 310
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 311
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    neg-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 312
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v11

    .line 313
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 314
    const/high16 v2, 0x41e00000    # 28.0f

    mul-float v12, v2, p4

    .line 315
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, p4

    add-float/2addr v4, v12

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 316
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x40800000    # 4.0f

    mul-float v4, v4, p4

    add-float/2addr v3, v4

    add-float/2addr v3, v12

    mul-float/2addr v2, v1

    add-float v13, v3, v2

    .line 317
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    .line 319
    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    sub-float v1, v2, v1

    mul-float v9, p3, v1

    .line 320
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float v2, v2, p4

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v12

    add-float/2addr v1, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v2

    const/high16 v2, 0x41600000    # 14.0f

    mul-float v2, v2, p4

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v6, v1, v2

    .line 321
    const/4 v4, 0x0

    sget-object v5, Ldev/flexy/controlcenter/FeatureLaunchers$T;->SLIDE_POWER_OFF:Ljava/lang/String;

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v11

    mul-float v8, v9, v1

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawShimmer(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;ILjava/lang/String;FFF)V

    .line 322
    const/4 v4, 0x1

    sget-object v5, Ldev/flexy/controlcenter/FeatureLaunchers$T;->SLIDE_RESTART:Ljava/lang/String;

    mul-float v8, v9, v11

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawShimmer(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;ILjava/lang/String;FFF)V

    .line 323
    const/4 v1, -0x1

    move/from16 v0, p3

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    move-object/from16 v4, p2

    move-object v5, p1

    move v6, v13

    move v8, v12

    invoke-virtual/range {v4 .. v9}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 324
    const/high16 v1, 0x41f00000    # 30.0f

    mul-float v8, v1, p4

    .line 325
    const v1, 0x3f7fbe77    # 0.999f

    cmpg-float v1, v11, v1

    if-gez v1, :cond_e4

    .line 326
    const-string v5, "power"

    const v1, -0xc7c4

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v11

    mul-float v2, v2, p3

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    move-object/from16 v3, p2

    move-object v4, p1

    move v6, v13

    invoke-virtual/range {v3 .. v9}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 328
    :cond_e4
    const v1, 0x3a83126f    # 0.001f

    cmpl-float v1, v11, v1

    if-lez v1, :cond_fd

    .line 329
    const-string v5, "arrow.clockwise"

    const v1, -0xcb38a7

    mul-float v2, p3, v11

    .line 330
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    move-object/from16 v3, p2

    move-object v4, p1

    move v6, v13

    .line 329
    invoke-virtual/range {v3 .. v9}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 332
    :cond_fd
    invoke-virtual {p1, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 333
    return-void
.end method

.method private endTouch(Ldev/flexy/controlcenter/CCView;)V
    .registers 6

    .prologue
    const v3, 0x3f19999a    # 0.6f

    const v2, 0x3eb33333    # 0.35f

    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 469
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 470
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    .line 471
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 472
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 473
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 474
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 475
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 476
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 477
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 478
    return-void
.end method

.method private giveUp()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 530
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_2e

    .line 533
    :goto_a
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 534
    if-eqz v0, :cond_12

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-eqz v1, :cond_13

    .line 539
    :cond_12
    :goto_12
    return-void

    .line 535
    :cond_13
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 536
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->black:Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 537
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-virtual {v1, v4, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 538
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_12

    .line 531
    :catch_2e
    move-exception v0

    goto :goto_a
.end method

.method private static inflated(Landroid/graphics/RectF;FFF)Z
    .registers 5

    .prologue
    .line 375
    iget v0, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1e

    iget v0, p0, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, p1

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_1e

    iget v0, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p1

    cmpl-float v0, p3, v0

    if-ltz v0, :cond_1e

    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, p1

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_1e

    const/4 v0, 0x1

    :goto_1d
    return v0

    :cond_1e
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method static synthetic lambda$commit$2(Z)V
    .registers 2

    .prologue
    .line 515
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/LaunchActions;->power(ZLjava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$new$0(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 1

    .prologue
    .line 100
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->giveUp()V

    return-void
.end method

.method static synthetic lambda$new$1(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 1

    .prologue
    .line 101
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->onHold()V

    return-void
.end method

.method private static makeGlass()Ldev/flexy/controlcenter/Glass$Look;
    .registers 2

    .prologue
    .line 120
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    .line 121
    const/high16 v1, 0x3f000000    # 0.5f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 122
    const v1, 0x14ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 129
    const v1, 0x3eb33333    # 0.35f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 130
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    .line 131
    const v1, 0x17ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 132
    return-object v0
.end method

.method private onHold()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 492
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 493
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    if-eqz v1, :cond_11

    if-eqz v0, :cond_11

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v1, :cond_11

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-eqz v1, :cond_12

    .line 499
    :cond_11
    :goto_11
    return-void

    .line 494
    :cond_12
    iput-boolean v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 496
    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 497
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 498
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->onePowerMenu()V

    goto :goto_11
.end method

.method private onKnob(FFF)Z
    .registers 9

    .prologue
    const/high16 v4, 0x40800000    # 4.0f

    .line 365
    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr v0, p3

    .line 366
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, v4, p3

    add-float/2addr v3, v0

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    .line 367
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    mul-float v3, v4, p3

    add-float/2addr v2, v3

    add-float/2addr v2, v0

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    .line 368
    sub-float v1, p1, v1

    .line 369
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float v2, p2, v2

    .line 370
    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, p3

    add-float/2addr v0, v3

    .line 371
    mul-float/2addr v1, v1

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    mul-float/2addr v0, v0

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_3c

    const/4 v0, 0x1

    :goto_3b
    return v0

    :cond_3c
    const/4 v0, 0x0

    goto :goto_3b
.end method

.method private placeToggle(Ldev/flexy/controlcenter/CCView;)V
    .registers 11

    .prologue
    const/4 v5, 0x0

    const/high16 v8, 0x41880000    # 17.0f

    const/high16 v7, 0x40000000    # 2.0f

    .line 201
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 202
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 203
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggleW:[F

    aget v2, v2, v5

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggleW:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggleW:[F

    aget v4, v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    const/high16 v2, 0x42000000    # 32.0f

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 204
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    .line 205
    const/high16 v3, 0x43280000    # 168.0f

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    .line 206
    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggle:Landroid/graphics/RectF;

    div-float v5, v1, v7

    sub-float v5, v2, v5

    mul-float v6, v8, v0

    sub-float v6, v3, v6

    div-float/2addr v1, v7

    add-float/2addr v1, v2

    mul-float/2addr v0, v8

    add-float/2addr v0, v3

    invoke-virtual {v4, v5, v6, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 207
    return-void
.end method

.method private postHold(Z)V
    .registers 6

    .prologue
    .line 483
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 484
    if-eqz p1, :cond_16

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    .line 488
    :cond_16
    :goto_16
    return-void

    .line 485
    :catch_17
    move-exception v0

    .line 486
    const-string v1, "launchers: power hold timer"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16
.end method

.method private static scale(Landroid/graphics/RectF;FLandroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 8

    .prologue
    const/high16 v2, 0x40000000    # 2.0f

    .line 298
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float/2addr v0, p1

    div-float/2addr v0, v2

    .line 299
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v1, p1

    div-float/2addr v1, v2

    .line 300
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v3, v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    add-float/2addr v0, v4

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v1, v4

    invoke-virtual {p2, v2, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 301
    return-object p2
.end method

.method private sourceFromPower(Ldev/flexy/controlcenter/CCView;)V
    .registers 10

    .prologue
    const/high16 v7, 0x40000000    # 2.0f

    .line 187
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->powerRect()Landroid/graphics/RectF;

    move-result-object v0

    .line 188
    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    .line 189
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 196
    :goto_13
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->from:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 197
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v0, v7

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fromRadius:F

    .line 198
    return-void

    .line 191
    :cond_24
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 192
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 193
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    .line 194
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    div-float v4, v0, v7

    sub-float v4, v1, v4

    div-float v5, v0, v7

    sub-float v5, v2, v5

    div-float v6, v0, v7

    add-float/2addr v1, v6

    div-float/2addr v0, v7

    add-float/2addr v0, v2

    invoke-virtual {v3, v4, v5, v1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_13
.end method


# virtual methods
.method closesOnOutsideTap()Z
    .registers 2

    .prologue
    .line 216
    const/4 v0, 0x0

    return v0
.end method

.method contains(FF)Z
    .registers 4

    .prologue
    .line 211
    const/4 v0, 0x1

    return v0
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 25

    .prologue
    .line 248
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v17

    .line 249
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v11, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 250
    invoke-static {v11}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v18

    .line 251
    mul-float v5, p3, v18

    const v6, 0x3a83126f    # 0.001f

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_18

    .line 293
    :cond_17
    :goto_17
    return-void

    .line 252
    :cond_18
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    int-to-float v8, v5

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v5

    int-to-float v9, v5

    const/high16 v5, -0x67000000

    mul-float v10, p3, v18

    invoke-static {v5, v10}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p2

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v10

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 254
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    sub-float/2addr v7, v8

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v11

    add-float/2addr v7, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget-object v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    sub-float/2addr v9, v10

    mul-float/2addr v9, v11

    add-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget-object v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget-object v12, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->powerButton:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v10, v12

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 258
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_ae

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_b9

    :cond_ae
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v5, v6}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 259
    :cond_b9
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->contentAlpha()F

    move-result v5

    mul-float v19, v5, p3

    .line 260
    sget-object v7, Ldev/flexy/controlcenter/LaunchPowerOff;->GLASS:Ldev/flexy/controlcenter/Glass$Look;

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->trackNow:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v9, v5, v6

    const/4 v10, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v5, v5, v18

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    mul-float v11, p3, v5

    const/4 v12, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v12}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 263
    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3d23d70a    # 0.04f

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v7, v7, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v6, v7

    sub-float/2addr v5, v6

    .line 264
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggle:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    invoke-static {v6, v5, v7}, Ldev/flexy/controlcenter/LaunchPowerOff;->scale(Landroid/graphics/RectF;FLandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 265
    sget-object v7, Ldev/flexy/controlcenter/LaunchPowerOff;->GLASS:Ldev/flexy/controlcenter/Glass$Look;

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v9, v5, v6

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    move/from16 v11, v19

    invoke-virtual/range {v5 .. v12}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 266
    const v5, 0x3f19999a    # 0.6f

    const v6, 0x3ecccccd    # 0.4f

    mul-float v6, v6, v18

    add-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3d75c28f    # 0.06f

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    mul-float v20, v5, v6

    .line 267
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelNow:Landroid/graphics/RectF;

    move/from16 v0, v20

    invoke-static {v5, v0, v6}, Ldev/flexy/controlcenter/LaunchPowerOff;->scale(Landroid/graphics/RectF;FLandroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v8

    .line 268
    sget-object v7, Ldev/flexy/controlcenter/LaunchPowerOff;->GLASS:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v9, v5, v6

    const/4 v10, 0x0

    mul-float v11, p3, v18

    const/4 v12, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v12}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 270
    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, v19, v5

    if-lez v5, :cond_1c9

    .line 271
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, v19

    move/from16 v4, v17

    invoke-direct {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawSlider(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 272
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    .line 273
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const v7, 0x40a9999a    # 5.3f

    mul-float v7, v7, v17

    add-float v13, v6, v7

    .line 274
    const/4 v6, -0x1

    .line 275
    const v7, 0x3f7fbe77    # 0.999f

    cmpg-float v7, v5, v7

    if-gez v7, :cond_1a7

    .line 276
    sget-object v11, Ldev/flexy/controlcenter/FeatureLaunchers$T;->RESTART:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    const/high16 v14, 0x41700000    # 15.0f

    const/16 v15, 0x258

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v5

    mul-float v7, v7, v19

    .line 277
    invoke-static {v6, v7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v16

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    .line 276
    invoke-virtual/range {v9 .. v16}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 279
    :cond_1a7
    const v7, 0x3a83126f    # 0.001f

    cmpl-float v7, v5, v7

    if-lez v7, :cond_1c9

    .line 280
    sget-object v11, Ldev/flexy/controlcenter/FeatureLaunchers$T;->POWER_OFF:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->scratch:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    const/high16 v14, 0x41700000    # 15.0f

    const/16 v15, 0x258

    mul-float v5, v5, v19

    .line 281
    invoke-static {v6, v5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v16

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    .line 280
    invoke-virtual/range {v9 .. v16}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 284
    :cond_1c9
    const-string v7, "xmark"

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float v5, v5, v17

    mul-float v10, v5, v20

    const/4 v5, -0x1

    mul-float v6, p3, v18

    .line 285
    invoke-static {v5, v6}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v11

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    move v8, v12

    .line 284
    invoke-virtual/range {v5 .. v11}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 286
    sget-object v7, Ldev/flexy/controlcenter/FeatureLaunchers$T;->CANCEL:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float v6, v6, v17

    add-float v9, v5, v6

    const/high16 v10, 0x41700000    # 15.0f

    const/16 v11, 0x190

    const/4 v5, -0x1

    mul-float v6, p3, v18

    .line 287
    invoke-static {v5, v6}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v12

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    .line 286
    invoke-virtual/range {v5 .. v12}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 288
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->black:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    .line 289
    const v6, 0x3a83126f    # 0.001f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_17

    .line 290
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, -0x1000000

    mul-float v5, v5, p3

    .line 291
    invoke-static {v10, v5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p2

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v10

    move-object/from16 v5, p1

    .line 290
    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_17
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .prologue
    .line 360
    return-void
.end method

.method keepsOnRotation()Z
    .registers 2

    .prologue
    .line 544
    const/4 v0, 0x1

    return v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 15

    .prologue
    const/high16 v12, 0x43200000    # 160.0f

    const/high16 v11, 0x41700000    # 15.0f

    const/4 v3, 0x0

    const/4 v10, -0x1

    const/4 v9, 0x0

    .line 139
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 140
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v0

    int-to-float v0, v0

    .line 141
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v1

    int-to-float v1, v1

    .line 142
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    invoke-virtual {p1, v9}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v5

    invoke-virtual {p1, v9}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v6

    div-float v7, v0, v4

    invoke-virtual {p1, v7}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v7

    div-float v8, v1, v4

    invoke-virtual {p1, v8}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 145
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->tablet()Z

    move-result v2

    if-eqz v2, :cond_43

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v9, v9, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 146
    :cond_43
    iput v9, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toRadius:F

    .line 149
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shimmerMatrix:Landroid/graphics/Matrix;

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v5, v4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 150
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shimmer:Landroid/graphics/LinearGradient;

    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shimmerMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v5}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 151
    div-float/2addr v0, v4

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v0

    .line 152
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    mul-float v5, v12, v4

    sub-float v5, v0, v5

    const/high16 v6, 0x428c0000    # 70.0f

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v6

    mul-float v7, v12, v4

    add-float/2addr v7, v0

    const/high16 v8, 0x43060000    # 134.0f

    .line 153
    invoke-virtual {p1, v8}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v8

    .line 152
    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 154
    div-float/2addr v1, v4

    const/high16 v2, 0x42e00000    # 112.0f

    sub-float/2addr v1, v2

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    .line 155
    const/high16 v2, 0x42000000    # 32.0f

    mul-float/2addr v2, v4

    .line 156
    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    sub-float v6, v0, v2

    sub-float v7, v1, v2

    add-float/2addr v0, v2

    add-float/2addr v1, v2

    invoke-virtual {v5, v6, v7, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 158
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x42ac0000    # 86.0f

    mul-float/2addr v1, v4

    sub-float v5, v0, v1

    .line 159
    const/4 v0, 0x2

    new-array v6, v0, [Ljava/lang/String;

    sget-object v0, Ldev/flexy/controlcenter/FeatureLaunchers$T;->SLIDE_POWER_OFF:Ljava/lang/String;

    aput-object v0, v6, v3

    const/4 v0, 0x1

    sget-object v1, Ldev/flexy/controlcenter/FeatureLaunchers$T;->SLIDE_RESTART:Ljava/lang/String;

    aput-object v1, v6, v0

    move v2, v3

    .line 160
    :goto_a4
    const/4 v0, 0x2

    if-ge v2, v0, :cond_e5

    .line 161
    const/high16 v1, 0x41880000    # 17.0f

    .line 162
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    mul-float v7, v1, v4

    const/16 v8, 0x190

    invoke-static {v0, v7, v1, v8, v10}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 163
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    aget-object v7, v6, v2

    invoke-virtual {v0, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 164
    :goto_ba
    cmpl-float v7, v0, v5

    if-lez v7, :cond_d9

    const/high16 v7, 0x41500000    # 13.0f

    cmpl-float v7, v1, v7

    if-lez v7, :cond_d9

    .line 165
    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr v1, v0

    .line 166
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    mul-float v7, v1, v4

    const/16 v8, 0x190

    invoke-static {v0, v7, v1, v8, v10}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 167
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Landroid/text/TextPaint;

    aget-object v7, v6, v2

    invoke-virtual {v0, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    goto :goto_ba

    .line 169
    :cond_d9
    iget-object v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:[F

    aput v1, v7, v2

    .line 170
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:[F

    aput v0, v1, v2

    .line 160
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_a4

    .line 172
    :cond_e5
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggleW:[F

    const/16 v1, 0x258

    invoke-virtual {p1, v11, v1, v10}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/FeatureLaunchers$T;->RESTART:Ljava/lang/String;

    .line 173
    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    aput v1, v0, v3

    .line 174
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggleW:[F

    const/4 v1, 0x1

    const/16 v2, 0x258

    invoke-virtual {p1, v11, v2, v10}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    sget-object v3, Ldev/flexy/controlcenter/FeatureLaunchers$T;->POWER_OFF:Ljava/lang/String;

    .line 175
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    aput v2, v0, v1

    .line 176
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->placeToggle(Ldev/flexy/controlcenter/CCView;)V

    .line 177
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->sourceFromPower(Ldev/flexy/controlcenter/CCView;)V

    .line 178
    return-void
.end method

.method onBack(Ldev/flexy/controlcenter/CCView;)Z
    .registers 3

    .prologue
    .line 222
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    return v0
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    .line 572
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 573
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_12} :catch_16

    .line 576
    :goto_12
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 577
    return-void

    .line 574
    :catch_16
    move-exception v0

    goto :goto_12
.end method

.method onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .prologue
    const v4, 0x3f19999a    # 0.6f

    const v2, 0x3eb33333    # 0.35f

    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 555
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 556
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 557
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    .line 558
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 559
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 560
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 561
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 562
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 563
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v3, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 564
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v3, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 565
    if-eqz v0, :cond_33

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v0, :cond_33

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 566
    :cond_33
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 567
    return-void
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 15

    .prologue
    const v8, 0x3e4ccccd    # 0.2f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 380
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 381
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    .line 382
    const/4 v6, 0x6

    if-ne v5, v6, :cond_25

    .line 387
    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastX:F

    sub-float v7, p3, v7

    add-float/2addr v6, v7

    iput v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    .line 388
    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastY:F

    sub-float v7, p4, v7

    add-float/2addr v6, v7

    iput v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    .line 390
    :cond_25
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastX:F

    .line 391
    iput p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastY:F

    .line 392
    packed-switch v5, :pswitch_data_1b0

    .line 466
    :cond_2c
    :goto_2c
    return-void

    .line 394
    :pswitch_2d
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 395
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    .line 396
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 397
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 398
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 399
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 400
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    .line 401
    iput p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    .line 402
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v1, :cond_2c

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_2c

    .line 403
    invoke-direct {p0, p3, p4, v4}, Ldev/flexy/controlcenter/LaunchPowerOff;->onKnob(FFF)Z

    move-result v1

    if-eqz v1, :cond_60

    .line 404
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 405
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    .line 406
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 421
    :goto_5c
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_2c

    .line 407
    :cond_60
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggle:Landroid/graphics/RectF;

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v4

    invoke-static {v1, v3, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 408
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    .line 409
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v2, v8, v1}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_5c

    .line 410
    :cond_76
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v4

    invoke-static {v1, v3, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 411
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 412
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v2, v8, v1}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_5c

    .line 413
    :cond_8c
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v4

    invoke-static {v1, v2, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result v1

    if-nez v1, :cond_9a

    .line 415
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    goto :goto_5c

    .line 418
    :cond_9a
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 419
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    goto :goto_5c

    .line 424
    :pswitch_a0
    iget-boolean v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-nez v5, :cond_bb

    iget v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    sub-float v5, p3, v5

    float-to-double v6, v5

    iget v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    sub-float v5, p4, v5

    float-to-double v8, v5

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    iget v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->slop:F

    float-to-double v8, v5

    cmpl-double v5, v6, v8

    if-lez v5, :cond_bb

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 425
    :cond_bb
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    if-eqz v0, :cond_c8

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-eqz v0, :cond_c8

    .line 426
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 427
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 429
    :cond_c8
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz v0, :cond_fd

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v0, :cond_fd

    .line 430
    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr v0, v4

    .line 431
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v4, v5

    add-float/2addr v0, v4

    mul-float/2addr v0, v3

    sub-float v0, v1, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 432
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    sub-float v3, p3, v3

    div-float v0, v3, v0

    add-float/2addr v0, v2

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 433
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_2c

    .line 434
    :cond_fd
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    if-eqz v0, :cond_11e

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toggle:Landroid/graphics/RectF;

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v4

    invoke-static {v0, v2, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result v0

    if-nez v0, :cond_11e

    .line 435
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    .line 436
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 437
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_2c

    .line 438
    :cond_11e
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v4

    invoke-static {v0, v2, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 439
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 440
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 441
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_2c

    .line 446
    :pswitch_13f
    iget-boolean v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz v4, :cond_165

    iget-boolean v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v4, :cond_165

    .line 447
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v1, 0x3f59999a    # 0.85f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_15a

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->commit(Ldev/flexy/controlcenter/CCView;)V

    .line 457
    :cond_155
    :goto_155
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    goto/16 :goto_2c

    .line 448
    :cond_15a
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_155

    .line 449
    :cond_165
    iget-boolean v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downToggle:Z

    if-eqz v4, :cond_181

    .line 450
    iget-boolean v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->restart:Z

    if-nez v4, :cond_17d

    :goto_16d
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->restart:Z

    .line 451
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->restart:Z

    if-eqz v0, :cond_17f

    move v0, v2

    :goto_176
    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {v1, v0, v3, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_155

    :cond_17d
    move v0, v1

    .line 450
    goto :goto_16d

    :cond_17f
    move v0, v3

    .line 451
    goto :goto_176

    .line 452
    :cond_181
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    if-eqz v0, :cond_189

    .line 453
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_155

    .line 454
    :cond_189
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    if-eqz v0, :cond_155

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-nez v0, :cond_155

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v0, :cond_155

    .line 455
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_155

    .line 460
    :pswitch_199
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz v0, :cond_1ab

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v0, :cond_1ab

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 461
    :cond_1ab
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    goto/16 :goto_2c

    .line 392
    :pswitch_data_1b0
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_13f
        :pswitch_a0
        :pswitch_199
    .end packed-switch
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 229
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v0

    .line 230
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v3, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    or-int/2addr v0, v3

    .line 231
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->black:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v3, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    or-int/2addr v0, v3

    .line 232
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->togglePress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v3, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    or-int/2addr v0, v3

    .line 233
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v3, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    or-int/2addr v0, v3

    .line 234
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->modeT:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v3, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 235
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->placeToggle(Ldev/flexy/controlcenter/CCView;)V

    move v0, v1

    .line 240
    :cond_2e
    iget-boolean v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v3, :cond_4e

    iget-boolean v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v3, :cond_4e

    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    const v4, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_4e

    move v3, v1

    .line 241
    :goto_49
    if-nez v0, :cond_4d

    if-eqz v3, :cond_50

    :cond_4d
    :goto_4d
    return v1

    :cond_4e
    move v3, v2

    .line 240
    goto :goto_49

    :cond_50
    move v1, v2

    .line 241
    goto :goto_4d
.end method
