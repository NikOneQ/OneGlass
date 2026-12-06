.class Ldev/flexy/controlcenter/NotifCenter$12;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$dismiss:Z

.field final synthetic val$from:F

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$to:F


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 2733
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$key:Ljava/lang/String;

    iput p3, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$from:F

    iput p4, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$to:F

    iput-boolean p5, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$dismiss:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 7

    .line 2736
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 2737
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$key:Ljava/lang/String;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$from:F

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$to:F

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$from:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2738
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2739
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_63

    .line 2740
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$dismiss:Z

    if-eqz p1, :cond_53

    .line 2741
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$2900(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2742
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2743
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3002(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 2744
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$key:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3100(Ljava/lang/String;)V

    goto :goto_5e

    .line 2746
    :cond_53
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$12;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2748
    :goto_5e
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$12;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2750
    :cond_63
    return-void
.end method
