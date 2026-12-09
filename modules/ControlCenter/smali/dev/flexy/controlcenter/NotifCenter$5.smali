.class Ldev/flexy/controlcenter/NotifCenter$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->sheetAway(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private cancelled:Z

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

    .line 555
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    .line 560
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$5;->cancelled:Z

    .line 561
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    .line 565
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$5;->cancelled:Z

    if-nez p1, :cond_11

    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->closeShade()Z
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$500(Ldev/flexy/controlcenter/NotifCenter;)Z

    .line 566
    :cond_11
    return-void
.end method
