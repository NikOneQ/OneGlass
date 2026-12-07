.class Ldev/flexy/controlcenter/NotifCenter$14;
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


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3635
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jump:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5

    .line 3640
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->ended:Z

    if-eqz p1, :cond_5

    return-void

    .line 3641
    :cond_5
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->ended:Z

    .line 3642
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->val$jump:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_30

    .line 3644
    :try_start_d
    invoke-static {v0}, Ldev/flexy/controlcenter/PanelSwitch;->jumpTo(I)Z
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 3647
    goto :goto_17

    .line 3645
    :catchall_11
    move-exception p1

    .line 3646
    const-string v0, "notification center: panel switch jump"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3649
    :goto_17
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$14$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$14$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$14;)V

    const-wide/16 v1, 0x28

    invoke-virtual {p1, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3655
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$14$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$14$2;-><init>(Ldev/flexy/controlcenter/NotifCenter$14;)V

    const-wide/16 v1, 0x15e

    invoke-virtual {p1, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_40

    .line 3664
    :cond_30
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3502(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3665
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3602(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3666
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v0, 0x0

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3300(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 3668
    :goto_40
    return-void
.end method
