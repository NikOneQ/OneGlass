.class Ldev/flexy/controlcenter/CcClose$2;
.super Ljava/lang/Object;
.source "CcClose.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/CcClose;->springTo(Ldev/flexy/controlcenter/CCView;FFZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cc:Ldev/flexy/controlcenter/CCView;

.field final synthetic val$from:F

.field final synthetic val$target:F


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Ldev/flexy/controlcenter/CcClose$2;->val$cc:Ldev/flexy/controlcenter/CCView;

    iput p2, p0, Ldev/flexy/controlcenter/CcClose$2;->val$from:F

    iput p3, p0, Ldev/flexy/controlcenter/CcClose$2;->val$target:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 198
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$2;->val$cc:Ldev/flexy/controlcenter/CCView;

    iget v1, p0, Ldev/flexy/controlcenter/CcClose$2;->val$from:F

    iget v2, p0, Ldev/flexy/controlcenter/CcClose$2;->val$target:F

    iget v3, p0, Ldev/flexy/controlcenter/CcClose$2;->val$from:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    # invokes: Ldev/flexy/controlcenter/CcClose;->setLift(Ldev/flexy/controlcenter/CCView;F)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CcClose;->access$100(Ldev/flexy/controlcenter/CCView;F)V

    .line 199
    iget-object v0, p0, Ldev/flexy/controlcenter/CcClose$2;->val$cc:Ldev/flexy/controlcenter/CCView;

    invoke-static {v0}, Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V

    .line 200
    # getter for: Ldev/flexy/controlcenter/CcClose;->out:Z
    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->access$200()Z

    move-result v0

    if-nez v0, :cond_32

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_32

    iget-object p1, p0, Ldev/flexy/controlcenter/CcClose$2;->val$cc:Ldev/flexy/controlcenter/CCView;

    # invokes: Ldev/flexy/controlcenter/CcClose;->reset(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/CcClose;->access$000(Ldev/flexy/controlcenter/CCView;)V

    .line 201
    :cond_32
    return-void
.end method
