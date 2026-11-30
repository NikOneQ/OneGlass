.class Ldev/flexy/controlcenter/PopNotif$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PopNotif.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/PopNotif;->animate(FFFFJLandroid/view/animation/PathInterpolator;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private cancelled:Z

.field final synthetic val$exit:Z

.field final synthetic val$inTo:F

.field final synthetic val$to:F


# direct methods
.method constructor <init>(FFZ)V
    .registers 4

    .prologue
    .line 434
    iput p1, p0, Ldev/flexy/controlcenter/PopNotif$2;->val$to:F

    iput p2, p0, Ldev/flexy/controlcenter/PopNotif$2;->val$inTo:F

    iput-boolean p3, p0, Ldev/flexy/controlcenter/PopNotif$2;->val$exit:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    .prologue
    .line 439
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/PopNotif$2;->cancelled:Z

    .line 440
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .prologue
    .line 444
    # getter for: Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$700()Landroid/animation/ValueAnimator;

    move-result-object v0

    if-eq v0, p1, :cond_7

    .line 455
    :cond_6
    :goto_6
    return-void

    .line 445
    :cond_7
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/PopNotif;->anim:Landroid/animation/ValueAnimator;
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$702(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 446
    iget-boolean v0, p0, Ldev/flexy/controlcenter/PopNotif$2;->cancelled:Z

    if-nez v0, :cond_6

    .line 447
    iget v0, p0, Ldev/flexy/controlcenter/PopNotif$2;->val$to:F

    # setter for: Ldev/flexy/controlcenter/PopNotif;->x:F
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$302(F)F

    .line 448
    iget v0, p0, Ldev/flexy/controlcenter/PopNotif$2;->val$inTo:F

    # setter for: Ldev/flexy/controlcenter/PopNotif;->in:F
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$802(F)F

    .line 449
    iget-boolean v0, p0, Ldev/flexy/controlcenter/PopNotif$2;->val$exit:Z

    if-eqz v0, :cond_21

    .line 450
    # invokes: Ldev/flexy/controlcenter/PopNotif;->backToControlCenter()V
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$900()V

    goto :goto_6

    .line 452
    :cond_21
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/PopNotif;->moving:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->access$202(Z)Z

    .line 453
    # invokes: Ldev/flexy/controlcenter/PopNotif;->push()V
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->access$500()V

    goto :goto_6
.end method
