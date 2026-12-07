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

    .line 3649
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 3652
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->replayControlCenter()V
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$3400()V

    .line 3653
    return-void
.end method
