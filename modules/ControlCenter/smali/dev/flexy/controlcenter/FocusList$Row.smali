.class final Ldev/flexy/controlcenter/FocusList$Row;
.super Ljava/lang/Object;
.source "FocusList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/FocusList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field final card:Landroid/graphics/RectF;

.field drawContent:F

.field drawGlass:F

.field final list:Landroid/graphics/RectF;

.field final look:Ldev/flexy/controlcenter/Glass$Look;

.field mode:Ldev/flexy/controlcenter/FocusModes$Mode;

.field final now:Landroid/graphics/RectF;

.field onT:F

.field final press:Ldev/flexy/controlcenter/Glass$Press;

.field final q:Ldev/flexy/controlcenter/Glass$Spring;

.field final shape:Landroid/graphics/RectF;

.field final slot:Landroid/graphics/RectF;

.field started:Z

.field sub1:Ljava/lang/String;

.field sub2:Ljava/lang/String;

.field subOf:Ljava/lang/String;

.field title:Ljava/lang/String;

.field titleOf:Ljava/lang/String;

.field vis:F


# direct methods
.method private constructor <init>()V
    .registers 5

    .prologue
    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 251
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->list:Landroid/graphics/RectF;

    .line 253
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->card:Landroid/graphics/RectF;

    .line 255
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->now:Landroid/graphics/RectF;

    .line 256
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->shape:Landroid/graphics/RectF;

    .line 257
    new-instance v0, Ldev/flexy/controlcenter/Glass$Press;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Press;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->press:Ldev/flexy/controlcenter/Glass$Press;

    .line 258
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->look:Ldev/flexy/controlcenter/Glass$Look;

    .line 260
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->onT:F

    .line 262
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->vis:F

    .line 267
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f451eb8    # 0.77f

    const v2, 0x3f11eb85    # 0.57f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->q:Ldev/flexy/controlcenter/Glass$Spring;

    .line 271
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->slot:Landroid/graphics/RectF;

    .line 276
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->title:Ljava/lang/String;

    .line 277
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusList$Row;->sub1:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/FocusList$1;)V
    .registers 2

    .prologue
    .line 248
    invoke-direct {p0}, Ldev/flexy/controlcenter/FocusList$Row;-><init>()V

    return-void
.end method
