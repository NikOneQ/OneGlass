.class Ldev/flexy/controlcenter/Motion$1;
.super Ljava/lang/Object;
.source "Motion.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Motion;->spring(Landroid/animation/ValueAnimator;FFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$total:F

.field final synthetic val$v0:F

.field final synthetic val$w:D

.field final synthetic val$z:D


# direct methods
.method constructor <init>(FFDD)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput p1, p0, Ldev/flexy/controlcenter/Motion$1;->val$total:F

    iput p2, p0, Ldev/flexy/controlcenter/Motion$1;->val$v0:F

    iput-wide p3, p0, Ldev/flexy/controlcenter/Motion$1;->val$z:D

    iput-wide p5, p0, Ldev/flexy/controlcenter/Motion$1;->val$w:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .registers 20

    .line 162
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/Motion$1;->val$total:F

    mul-float v1, v1, p1

    float-to-double v1, v1

    .line 163
    nop

    .line 164
    iget v3, v0, Ldev/flexy/controlcenter/Motion$1;->val$v0:F

    float-to-double v3, v3

    .line 166
    iget-wide v5, v0, Ldev/flexy/controlcenter/Motion$1;->val$z:D

    const-wide v7, 0x3fefff2e48e8a71eL    # 0.9999

    cmpl-double v5, v5, v7

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v8, -0x4010000000000000L    # -1.0

    if-ltz v5, :cond_2a

    .line 167
    iget-wide v10, v0, Ldev/flexy/controlcenter/Motion$1;->val$w:D

    mul-double/2addr v10, v8

    add-double/2addr v3, v10

    mul-double/2addr v3, v1

    add-double/2addr v3, v8

    iget-wide v8, v0, Ldev/flexy/controlcenter/Motion$1;->val$w:D

    neg-double v8, v8

    mul-double/2addr v8, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    mul-double/2addr v3, v0

    goto :goto_56

    .line 169
    :cond_2a
    iget-wide v10, v0, Ldev/flexy/controlcenter/Motion$1;->val$w:D

    iget-wide v12, v0, Ldev/flexy/controlcenter/Motion$1;->val$z:D

    iget-wide v14, v0, Ldev/flexy/controlcenter/Motion$1;->val$z:D

    mul-double/2addr v12, v14

    sub-double v12, v6, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    mul-double/2addr v10, v12

    .line 170
    iget-wide v12, v0, Ldev/flexy/controlcenter/Motion$1;->val$z:D

    iget-wide v14, v0, Ldev/flexy/controlcenter/Motion$1;->val$w:D

    mul-double/2addr v12, v14

    .line 171
    neg-double v14, v12

    mul-double/2addr v14, v1

    invoke-static {v14, v15}, Ljava/lang/Math;->exp(D)D

    move-result-wide v14

    mul-double/2addr v1, v10

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v8

    mul-double/2addr v12, v8

    add-double/2addr v3, v12

    div-double/2addr v3, v10

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v3, v0

    add-double v16, v16, v3

    mul-double v3, v14, v16

    .line 173
    :goto_56
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_5d

    goto :goto_5f

    :cond_5d
    add-double/2addr v3, v6

    double-to-float v0, v3

    :goto_5f
    return v0
.end method
