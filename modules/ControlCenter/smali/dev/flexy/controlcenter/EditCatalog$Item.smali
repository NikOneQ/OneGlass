.class final Ldev/flexy/controlcenter/EditCatalog$Item;
.super Ljava/lang/Object;
.source "EditCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/EditCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final addH:I

.field final addW:I

.field fillColor:I

.field fillGlyph:Ljava/lang/String;

.field final glyph:Ljava/lang/String;

.field final h:I

.field final hit:Landroid/graphics/RectF;

.field icon:Landroid/graphics/drawable/Drawable;

.field iconVersion:I

.field final inner:Ljava/lang/String;

.field final innerSub:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final kind:Ljava/lang/String;

.field label:Landroid/text/StaticLayout;

.field labelTop:F

.field final r:Landroid/graphics/RectF;

.field final section:Ljava/lang/String;

.field shown:Z

.field steps:I

.field final tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

.field final title:Ljava/lang/String;

.field final w:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Mirror;IILjava/lang/String;)V
    .registers 12

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->iconVersion:I

    .line 95
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->r:Landroid/graphics/RectF;

    .line 96
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->hit:Landroid/graphics/RectF;

    .line 103
    iput-object p1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->kind:Ljava/lang/String;

    .line 104
    if-eqz p2, :cond_81

    :goto_1b
    iput-object p2, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    .line 105
    iput-object p3, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->glyph:Ljava/lang/String;

    .line 106
    iput-object p4, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    .line 107
    invoke-static {v3, p5}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->addW:I

    .line 108
    invoke-static {v3, p6}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->addH:I

    .line 109
    iget v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->addW:I

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->w:I

    .line 110
    iget v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->addH:I

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->h:I

    .line 111
    iput-object p7, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->section:Ljava/lang/String;

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p7, :cond_83

    move-object v0, p7

    :goto_53
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 113
    invoke-static {p1, p7, p4}, Ldev/flexy/controlcenter/CtlText;->searchExtra(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Mirror;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 112
    invoke-static {v0}, Ldev/flexy/controlcenter/EditCatalog;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->key:Ljava/lang/String;

    .line 114
    invoke-static {p1}, Ldev/flexy/controlcenter/CtlControls;->galleryText(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 115
    if-eqz v2, :cond_86

    const/4 v0, 0x0

    aget-object v0, v2, v0

    :goto_78
    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->inner:Ljava/lang/String;

    .line 116
    if-eqz v2, :cond_7e

    aget-object v1, v2, v3

    :cond_7e
    iput-object v1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->innerSub:Ljava/lang/String;

    .line 117
    return-void

    :cond_81
    move-object p2, p1

    .line 104
    goto :goto_1b

    .line 112
    :cond_83
    const-string v0, ""

    goto :goto_53

    :cond_86
    move-object v0, v1

    .line 115
    goto :goto_78
.end method


# virtual methods
.method copy()Ldev/flexy/controlcenter/EditCatalog$Item;
    .registers 9

    .prologue
    .line 120
    new-instance v0, Ldev/flexy/controlcenter/EditCatalog$Item;

    iget-object v1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->kind:Ljava/lang/String;

    iget-object v2, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->title:Ljava/lang/String;

    iget-object v3, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->glyph:Ljava/lang/String;

    iget-object v4, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget v5, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->addW:I

    iget v6, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->addH:I

    iget-object v7, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->section:Ljava/lang/String;

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/EditCatalog$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Mirror;IILjava/lang/String;)V

    .line 121
    iget-object v1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillGlyph:Ljava/lang/String;

    .line 122
    iget v1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I

    iput v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->fillColor:I

    .line 123
    iget v1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->steps:I

    iput v1, v0, Ldev/flexy/controlcenter/EditCatalog$Item;->steps:I

    .line 124
    return-object v0
.end method

.method icon()Landroid/graphics/drawable/Drawable;
    .registers 3

    .prologue
    .line 129
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    .line 135
    :goto_5
    return-object v0

    .line 130
    :cond_6
    iget v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->iconVersion:I

    iget-object v1, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget v1, v1, Ldev/flexy/controlcenter/EditTiles$Mirror;->iconVersion:I

    if-eq v0, v1, :cond_28

    .line 131
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget v0, v0, Ldev/flexy/controlcenter/EditTiles$Mirror;->iconVersion:I

    iput v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->iconVersion:I

    .line 132
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->tile:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditTiles$Mirror;->iconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Ldev/flexy/controlcenter/EditTileModule;->copy(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->icon:Landroid/graphics/drawable/Drawable;

    .line 133
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_28

    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->icon:Landroid/graphics/drawable/Drawable;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 135
    :cond_28
    iget-object v0, p0, Ldev/flexy/controlcenter/EditCatalog$Item;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_5
.end method
