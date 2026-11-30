.class final Ldev/flexy/controlcenter/ConnExpanded$Item;
.super Ljava/lang/Object;
.source "ConnExpanded.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/ConnExpanded;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field back:F

.field final base:Landroid/graphics/RectF;

.field glassBack:F

.field hidden:Z

.field final id:Ljava/lang/String;

.field final menu:Z

.field final press:Ldev/flexy/controlcenter/Glass$Press;

.field final shape:Landroid/graphics/RectF;

.field stateT:F

.field final tile:Z

.field title:Ljava/lang/String;

.field titleSize:F

.field final to:Landroid/graphics/RectF;

.field toR:F

.field final wobble:Ldev/flexy/controlcenter/Glass$Spring;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 8

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    const/high16 v3, -0x40800000    # -1.0f

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    .line 172
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->base:Landroid/graphics/RectF;

    .line 173
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    .line 174
    new-instance v0, Ldev/flexy/controlcenter/Glass$Press;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Press;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    .line 175
    iput v3, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    .line 178
    const/high16 v0, 0x41600000    # 14.0f

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->titleSize:F

    .line 182
    iput v3, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 184
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    .line 186
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v3, 0x3f0f5c29    # 0.56f

    const v4, 0x3ec7ae14    # 0.39f

    .line 187
    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v4

    const v5, 0x3951b717    # 2.0E-4f

    invoke-direct {v0, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    .line 190
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    .line 191
    const-string v0, "wifi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "share"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "cellular"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "bluetooth"

    .line 192
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    :cond_65
    move v0, v2

    :goto_66
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    .line 193
    const-string v0, "wifi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "share"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_80

    const-string v0, "bluetooth"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    :cond_80
    move v1, v2

    :cond_81
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded$Item;->menu:Z

    .line 194
    return-void

    :cond_84
    move v0, v1

    .line 192
    goto :goto_66
.end method
