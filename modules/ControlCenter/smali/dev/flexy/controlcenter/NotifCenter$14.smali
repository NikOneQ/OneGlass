.class Ldev/flexy/controlcenter/NotifCenter$14;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->endPage(Landroid/view/MotionEvent;FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$jump:Z

.field final synthetic val$jumped:[Z


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Z[Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3659
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jump:Z

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jumped:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 3662
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3500(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 3664
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jump:Z

    if-eqz v0, :cond_2e

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jumped:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_2e

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2e

    .line 3665
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jumped:[Z

    const/4 v0, 0x1

    aput-boolean v0, p1, v1

    .line 3666
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->switchToControlCenter()V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3600(Ldev/flexy/controlcenter/NotifCenter;)V

    .line 3668
    :cond_2e
    return-void
.end method
