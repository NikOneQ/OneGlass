.class Ldev/flexy/controlcenter/NotifCenter$13;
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


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3613
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 3616
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3300(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 3617
    return-void
.end method
