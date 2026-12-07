.class Ldev/flexy/controlcenter/NotifCenter$15;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->endPage(Landroid/view/MotionEvent;FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private ended:Z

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

    .line 3670
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$jump:Z

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$jumped:[Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5

    .line 3675
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->ended:Z

    if-eqz p1, :cond_5

    return-void

    .line 3676
    :cond_5
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->ended:Z

    .line 3677
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$jump:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    .line 3678
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$jumped:[Z

    aget-boolean v0, v0, v1

    if-nez v0, :cond_1c

    .line 3679
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$jumped:[Z

    aput-boolean p1, v0, v1

    .line 3680
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->switchToControlCenter()V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3600(Ldev/flexy/controlcenter/NotifCenter;)V

    .line 3682
    :cond_1c
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$15$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$15$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$15;)V

    const-wide/16 v1, 0x1c2

    invoke-virtual {p1, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_39

    .line 3691
    :cond_29
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z
    invoke-static {p1, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3702(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3692
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z
    invoke-static {p1, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3802(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3693
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v0, 0x0

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3500(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 3695
    :goto_39
    return-void
.end method
