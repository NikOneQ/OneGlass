.class Ldev/flexy/controlcenter/NotifCenter$13;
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

    .line 3250
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    iput p3, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$from:F

    iput p4, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$to:F

    iput-boolean p5, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$dismiss:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 7

    .line 3253
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 3254
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3300(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$from:F

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$to:F

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$from:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3255
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3256
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_90

    .line 3257
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$dismiss:Z

    if-eqz p1, :cond_80

    .line 3258
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3259
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3300(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3260
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3202(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3261
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3500(Ljava/lang/String;)V

    .line 3262
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3263
    if-eqz p1, :cond_7f

    .line 3264
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_66
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 3265
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3266
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3500(Ljava/lang/String;)V

    .line 3267
    goto :goto_66

    .line 3269
    :cond_7f
    goto :goto_8b

    .line 3270
    :cond_80
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3300(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3272
    :goto_8b
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3274
    :cond_90
    return-void
.end method
