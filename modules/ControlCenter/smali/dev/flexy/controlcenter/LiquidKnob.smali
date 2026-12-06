.class final Ldev/flexy/controlcenter/LiquidKnob;
.super Ljava/lang/Object;
.source "LiquidKnob.java"


# static fields
.field private static final BACKDROP:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

.field static alpha:F

.field private static glass:Ldev/flexy/controlcenter/GlassPaint;

.field private static glassPt:F

.field private static final paint:Landroid/graphics/Paint;

.field private static final panel:Landroid/graphics/RectF;

.field private static final pill:Landroid/graphics/RectF;

.field private static pt:F

.field private static trackColor:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 18
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Ldev/flexy/controlcenter/LiquidKnob;->alpha:F

    .line 21
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v1, Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;

    .line 22
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/LiquidKnob;->panel:Landroid/graphics/RectF;

    .line 23
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    sput-object v1, Ldev/flexy/controlcenter/LiquidKnob;->pill:Landroid/graphics/RectF;

    .line 25
    sput v0, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    .line 26
    new-instance v0, Ldev/flexy/controlcenter/LiquidKnob$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/LiquidKnob$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/LiquidKnob;->BACKDROP:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static synthetic access$000()Landroid/graphics/Paint;
    .registers 1

    .line 13
    sget-object v0, Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;

    return-object v0
.end method

.method static synthetic access$100()Landroid/graphics/RectF;
    .registers 1

    .line 13
    sget-object v0, Ldev/flexy/controlcenter/LiquidKnob;->pill:Landroid/graphics/RectF;

    return-object v0
.end method

.method static synthetic access$200()Landroid/graphics/RectF;
    .registers 1

    .line 13
    sget-object v0, Ldev/flexy/controlcenter/LiquidKnob;->panel:Landroid/graphics/RectF;

    return-object v0
.end method

.method static synthetic access$300()I
    .registers 1

    .line 13
    sget v0, Ldev/flexy/controlcenter/LiquidKnob;->trackColor:I

    return v0
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)Z
    .registers 15

    .line 41
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/GlassPaint;->live()Z

    move-result v1

    if-eqz v1, :cond_105

    invoke-virtual {p0}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-eqz v1, :cond_105

    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, p4, v1

    if-gtz v1, :cond_16

    goto/16 :goto_105

    .line 42
    :cond_16
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x41e00000    # 28.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sput v1, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    .line 43
    sget-object v1, Ldev/flexy/controlcenter/LiquidKnob;->glass:Ldev/flexy/controlcenter/GlassPaint;

    if-eqz v1, :cond_31

    sget v1, Ldev/flexy/controlcenter/LiquidKnob;->glassPt:F

    sget v2, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_3e

    .line 44
    :cond_31
    new-instance v1, Ldev/flexy/controlcenter/GlassPaint;

    sget v2, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/GlassPaint;-><init>(F)V

    sput-object v1, Ldev/flexy/controlcenter/LiquidKnob;->glass:Ldev/flexy/controlcenter/GlassPaint;

    .line 45
    sget v1, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    sput v1, Ldev/flexy/controlcenter/LiquidKnob;->glassPt:F

    .line 47
    :cond_3e
    sput p3, Ldev/flexy/controlcenter/LiquidKnob;->trackColor:I

    .line 48
    sget-object p3, Ldev/flexy/controlcenter/LiquidKnob;->pill:Landroid/graphics/RectF;

    invoke-virtual {p3, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 49
    sget-object p3, Ldev/flexy/controlcenter/LiquidKnob;->panel:Landroid/graphics/RectF;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    sget v2, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/RectF;->top:F

    sget v4, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    iget v4, p2, Landroid/graphics/RectF;->right:F

    sget v5, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sget v5, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    mul-float/2addr v5, v3

    add-float/2addr p2, v5

    invoke-virtual {p3, v1, v2, v4, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 50
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 p4, 0x0

    invoke-static {p4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 51
    sget-object v1, Ldev/flexy/controlcenter/LiquidKnob;->glass:Ldev/flexy/controlcenter/GlassPaint;

    .line 52
    sub-float v2, p2, p3

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xffffff

    or-int/2addr v2, v4

    iput v2, v1, Ldev/flexy/controlcenter/GlassPaint;->surface:I

    .line 53
    sget v2, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v2, v4

    mul-float/2addr v2, p3

    iput v2, v1, Ldev/flexy/controlcenter/GlassPaint;->lensHeight:F

    .line 54
    sget v2, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v2, v4

    mul-float/2addr v2, p3

    iput v2, v1, Ldev/flexy/controlcenter/GlassPaint;->lensAmount:F

    .line 55
    const/4 v2, 0x1

    iput-boolean v2, v1, Ldev/flexy/controlcenter/GlassPaint;->dispersion:Z

    .line 56
    iput p4, v1, Ldev/flexy/controlcenter/GlassPaint;->blur:F

    .line 57
    iput p3, v1, Ldev/flexy/controlcenter/GlassPaint;->rimAlpha:F

    .line 58
    sget v4, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v4, v5

    mul-float/2addr v4, p3

    iput v4, v1, Ldev/flexy/controlcenter/GlassPaint;->innerRadius:F

    .line 59
    sget v4, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, p3

    iput v4, v1, Ldev/flexy/controlcenter/GlassPaint;->innerOffset:F

    .line 60
    const v4, 0x3e19999a    # 0.15f

    mul-float/2addr p3, v4

    iput p3, v1, Ldev/flexy/controlcenter/GlassPaint;->innerAlpha:F

    .line 61
    sget p3, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    mul-float/2addr p3, v5

    iput p3, v1, Ldev/flexy/controlcenter/GlassPaint;->shadowRadius:F

    .line 62
    sget p3, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    mul-float/2addr p3, p2

    iput p3, v1, Ldev/flexy/controlcenter/GlassPaint;->shadowOffset:F

    .line 63
    const p3, 0x3df5c28f    # 0.12f

    iput p3, v1, Ldev/flexy/controlcenter/GlassPaint;->shadowAlpha:F

    .line 64
    iput p4, v1, Ldev/flexy/controlcenter/GlassPaint;->pressAlpha:F

    .line 65
    sget p3, Ldev/flexy/controlcenter/LiquidKnob;->alpha:F

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p4, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 66
    nop

    .line 67
    const p3, 0x3f7fbe77    # 0.999f

    cmpg-float p3, p2, p3

    if-gez p3, :cond_f2

    .line 68
    sget p3, Ldev/flexy/controlcenter/LiquidKnob;->pt:F

    const/high16 p4, 0x41000000    # 8.0f

    mul-float/2addr p3, p4

    .line 69
    iget p4, p1, Landroid/graphics/RectF;->left:F

    sub-float v5, p4, p3

    iget p4, p1, Landroid/graphics/RectF;->top:F

    sub-float v6, p4, p3

    iget p4, p1, Landroid/graphics/RectF;->right:F

    add-float v7, p4, p3

    iget p4, p1, Landroid/graphics/RectF;->bottom:F

    add-float v8, p4, p3

    mul-float/2addr p2, v3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v9

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result p2

    goto :goto_f3

    .line 67
    :cond_f2
    const/4 p2, -0x1

    .line 71
    :goto_f3
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p3

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    sget-object p4, Ldev/flexy/controlcenter/LiquidKnob;->BACKDROP:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    invoke-virtual {v1, p0, p1, p3, p4}, Ldev/flexy/controlcenter/GlassPaint;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLdev/flexy/controlcenter/GlassPaint$Backdrop;)V

    .line 72
    if-ltz p2, :cond_104

    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_104
    .catchall {:try_start_1 .. :try_end_104} :catchall_106

    .line 73
    :cond_104
    return v2

    .line 41
    :cond_105
    :goto_105
    return v0

    .line 74
    :catchall_106
    move-exception p0

    .line 75
    const-string p1, "knob glass"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 76
    return v0
.end method
