.class final Ldev/flexy/controlcenter/FocusModes$Mode;
.super Ljava/lang/Object;
.source "FocusModes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/FocusModes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mode"
.end annotation


# instance fields
.field about:Ljava/lang/String;

.field active:Z

.field activeText:Ljava/lang/String;

.field color:I

.field conditionId:Landroid/net/Uri;

.field dnd:Z

.field filters:Z

.field glyph:Ljava/lang/String;

.field id:Ljava/lang/String;

.field implicit:Z

.field kind:I

.field lastUsed:J

.field manual:Z

.field mask:Landroid/graphics/Bitmap;

.field name:Ljava/lang/String;

.field owner:Ljava/lang/String;

.field routine:Z

.field ruleType:I

.field selfActive:Z

.field sysName:Ljava/lang/String;

.field template:Z

.field twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

.field until:J

.field zen:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 137
    const-string v0, ""

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    .line 139
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->on()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 140
    const-string v0, "moon"

    iput-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 141
    const v0, -0xa4b00b

    iput v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    .line 142
    const/16 v0, 0xd

    iput v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    .line 146
    iput-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    .line 153
    iput-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    .line 169
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    return-void
.end method

.method private sameTwins(Ldev/flexy/controlcenter/FocusModes$Mode;)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 223
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-eqz v2, :cond_a

    iget-object v2, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-nez v2, :cond_16

    :cond_a
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-nez v2, :cond_14

    iget-object v2, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-nez v2, :cond_14

    :goto_12
    move v1, v0

    .line 230
    :cond_13
    :goto_13
    return v1

    :cond_14
    move v0, v1

    .line 223
    goto :goto_12

    .line 224
    :cond_16
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v2, v2

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v3, v3

    if-ne v2, v3, :cond_13

    iget-boolean v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    if-ne v2, v3, :cond_13

    move v2, v1

    .line 225
    :goto_25
    iget-object v3, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v3, v3

    if-ge v2, v3, :cond_4d

    .line 226
    iget-object v3, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v3, v3, v2

    iget-object v3, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v4, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v4, v4, v2

    iget-object v4, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v3, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v3, v3, v2

    iget-boolean v3, v3, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    iget-object v4, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    aget-object v4, v4, v2

    iget-boolean v4, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-ne v3, v4, :cond_13

    .line 225
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_4d
    move v1, v0

    .line 230
    goto :goto_13
.end method


# virtual methods
.method copy()Ldev/flexy/controlcenter/FocusModes$Mode;
    .registers 5

    .prologue
    .line 184
    new-instance v0, Ldev/flexy/controlcenter/FocusModes$Mode;

    invoke-direct {v0}, Ldev/flexy/controlcenter/FocusModes$Mode;-><init>()V

    .line 185
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    .line 186
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->zen:Ljava/lang/Object;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->zen:Ljava/lang/Object;

    .line 187
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    .line 188
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    .line 189
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    .line 190
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 191
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    .line 192
    iget v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    iput v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    .line 193
    iget v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    iput v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    .line 194
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    .line 195
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    .line 196
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    .line 197
    iget-wide v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    iput-wide v2, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    .line 198
    iget-wide v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    iput-wide v2, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    .line 199
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    .line 200
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    .line 201
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->template:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->template:Z

    .line 202
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    .line 203
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->owner:Ljava/lang/String;

    .line 204
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->sysName:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->sysName:Ljava/lang/String;

    .line 205
    iget v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    iput v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->ruleType:I

    .line 206
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->implicit:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->implicit:Z

    .line 207
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    iput-object v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    .line 208
    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    iput-boolean v1, v0, Ldev/flexy/controlcenter/FocusModes$Mode;->selfActive:Z

    .line 209
    return-object v0
.end method

.method hasDots()Z
    .registers 2

    .prologue
    .line 260
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->template:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method hasOptions()Z
    .registers 2

    .prologue
    .line 267
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    return v0
.end method

.method same(Ldev/flexy/controlcenter/FocusModes$Mode;)Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 236
    if-eqz p1, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->id:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v3}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->name:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v3}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v3}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 237
    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v3}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->glyph:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v3}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    iget v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    iget v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->color:I

    if-ne v0, v3, :cond_9d

    iget v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    iget v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->kind:I

    if-ne v0, v3, :cond_9d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->dnd:Z

    if-ne v0, v3, :cond_9d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-ne v0, v3, :cond_9d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->manual:Z

    if-ne v0, v3, :cond_9d

    iget-wide v4, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    iget-wide v6, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->until:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_9d

    iget-wide v4, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    iget-wide v6, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->lastUsed:J

    cmp-long v0, v4, v6

    if-nez v0, :cond_9d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->filters:Z

    if-ne v0, v3, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->conditionId:Landroid/net/Uri;

    .line 240
    # invokes: Ldev/flexy/controlcenter/FocusModes;->eq(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v3}, Ldev/flexy/controlcenter/FocusModes;->access$000(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->zen:Ljava/lang/Object;

    if-nez v0, :cond_99

    move v0, v1

    :goto_79
    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->zen:Ljava/lang/Object;

    if-nez v3, :cond_9b

    move v3, v1

    :goto_7e
    if-ne v0, v3, :cond_9d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->routine:Z

    if-ne v0, v3, :cond_9d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->template:Z

    iget-boolean v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->template:Z

    if-ne v0, v3, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    iget-object v3, p1, Ldev/flexy/controlcenter/FocusModes$Mode;->mask:Landroid/graphics/Bitmap;

    if-ne v0, v3, :cond_9d

    .line 242
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/FocusModes$Mode;->sameTwins(Ldev/flexy/controlcenter/FocusModes$Mode;)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 236
    :goto_98
    return v1

    :cond_99
    move v0, v2

    .line 240
    goto :goto_79

    :cond_9b
    move v3, v2

    goto :goto_7e

    :cond_9d
    move v1, v2

    .line 242
    goto :goto_98
.end method

.method subtitle()Ljava/lang/String;
    .registers 2

    .prologue
    .line 251
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->activeText:Ljava/lang/String;

    .line 252
    :goto_6
    return-object v0

    :cond_7
    iget-boolean v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->template:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->about:Ljava/lang/String;

    goto :goto_6

    :cond_e
    const-string v0, ""

    goto :goto_6
.end method

.method twinOn()Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 214
    iget-object v1, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    if-nez v1, :cond_6

    .line 218
    :cond_5
    :goto_5
    return v0

    .line 215
    :cond_6
    iget-object v2, p0, Ldev/flexy/controlcenter/FocusModes$Mode;->twins:[Ldev/flexy/controlcenter/FocusModes$Mode;

    array-length v3, v2

    move v1, v0

    :goto_a
    if-ge v1, v3, :cond_5

    aget-object v4, v2, v1

    .line 216
    if-eqz v4, :cond_16

    iget-boolean v4, v4, Ldev/flexy/controlcenter/FocusModes$Mode;->active:Z

    if-eqz v4, :cond_16

    const/4 v0, 0x1

    goto :goto_5

    .line 215
    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_a
.end method
