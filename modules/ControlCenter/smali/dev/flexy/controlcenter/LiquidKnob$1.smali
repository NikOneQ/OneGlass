.class Ldev/flexy/controlcenter/LiquidKnob$1;
.super Ljava/lang/Object;
.source "LiquidKnob.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassPaint$Backdrop;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/LiquidKnob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 29
    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$000()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 30
    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$000()Landroid/graphics/Paint;

    move-result-object v0

    const v1, 0x24ffffff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 31
    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->pill:Landroid/graphics/RectF;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$100()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 32
    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->panel:Landroid/graphics/RectF;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$200()Landroid/graphics/RectF;

    move-result-object v1

    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$000()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 33
    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$000()Landroid/graphics/Paint;

    move-result-object v1

    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->trackColor:I
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$300()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->pill:Landroid/graphics/RectF;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$100()Landroid/graphics/RectF;

    move-result-object v1

    # getter for: Ldev/flexy/controlcenter/LiquidKnob;->paint:Landroid/graphics/Paint;
    invoke-static {}, Ldev/flexy/controlcenter/LiquidKnob;->access$000()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 35
    return-void
.end method
