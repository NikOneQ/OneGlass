.class final Ldev/flexy/controlcenter/Glass$Spring;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Glass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Spring"
.end annotation


# instance fields
.field damping:F

.field stiffness:F

.field target:F

.field final threshold:F

.field value:F

.field velocity:F


# direct methods
.method constructor <init>(FFF)V
    .registers 4

    .prologue
    .line 2993
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2994
    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 2995
    iput p2, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 2996
    iput p3, p0, Ldev/flexy/controlcenter/Glass$Spring;->threshold:F

    .line 2997
    return-void
.end method


# virtual methods
.method animateTo(FFF)V
    .registers 5

    .prologue
    # 2.97: iOS 27 (Glasmio) springs by their (response, damping) pair unless "Старые анимации" (Motion)
    invoke-static {p2, p3}, Ldev/flexy/controlcenter/Motion;->springDamping(FF)F

    move-result v0

    invoke-static {p2, p3}, Ldev/flexy/controlcenter/Motion;->springResponse(FF)F

    move-result p2

    move p3, v0

    .line 3007
    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 3008
    invoke-static {p2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 3009
    iput p3, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 3010
    return-void
.end method

.method settled()Z
    .registers 3

    .prologue
    .line 3013
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v1, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    iget v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method snap(F)V
    .registers 3

    .prologue
    .line 3000
    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 3001
    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    .line 3002
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 3003
    return-void
.end method

.method step(F)Z
    .registers 13

    .prologue
    const/4 v1, 0x1

    const v6, 0x3d888889

    const/4 v10, 0x0

    const/4 v0, 0x0

    .line 3018
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v2, v2, v3

    if-nez v2, :cond_15

    iget v2, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    cmpl-float v2, v2, v10

    if-nez v2, :cond_15

    .line 3031
    :goto_14
    return v0

    .line 3019
    :cond_15
    const/high16 v2, 0x40000000    # 2.0f

    iget v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    mul-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v3, v4

    mul-float/2addr v3, v2

    .line 3020
    invoke-static {p1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v4, 0x43f00000    # 480.0f

    mul-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 3021
    invoke-static {p1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v5, v4

    div-float v5, v2, v5

    move v2, v0

    .line 3022
    :goto_3c
    if-ge v2, v4, :cond_5c

    .line 3023
    iget v6, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    iget v7, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    neg-float v7, v7

    iget v8, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v9, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    sub-float/2addr v8, v9

    mul-float/2addr v7, v8

    iget v8, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    mul-float/2addr v8, v3

    sub-float/2addr v7, v8

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    iput v6, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 3024
    iget v6, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v7, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    iput v6, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 3022
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    .line 3026
    :cond_5c
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->threshold:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_81

    iget v2, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->threshold:F

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_81

    .line 3027
    iget v1, p0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    iput v1, p0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 3028
    iput v10, p0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    goto :goto_14

    :cond_81
    move v0, v1

    .line 3031
    goto :goto_14
.end method
