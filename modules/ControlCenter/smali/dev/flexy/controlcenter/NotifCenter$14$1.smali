.class Ldev/flexy/controlcenter/NotifCenter$14$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$14;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$14;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$14;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3590
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3593
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3402(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3594
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3502(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3595
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v1, 0x0

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3300(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 3596
    return-void
.end method
