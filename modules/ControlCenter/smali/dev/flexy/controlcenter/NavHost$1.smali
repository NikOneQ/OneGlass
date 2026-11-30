.class Ldev/flexy/controlcenter/NavHost$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NavHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NavHost;->run(FFJLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private cancelled:Z

.field final synthetic this$0:Ldev/flexy/controlcenter/NavHost;

.field final synthetic val$end:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NavHost;Ljava/lang/Runnable;)V
    .registers 3

    .prologue
    .line 128
    iput-object p1, p0, Ldev/flexy/controlcenter/NavHost$1;->this$0:Ldev/flexy/controlcenter/NavHost;

    iput-object p2, p0, Ldev/flexy/controlcenter/NavHost$1;->val$end:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    .prologue
    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/NavHost$1;->cancelled:Z

    .line 134
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .prologue
    .line 138
    iget-object v0, p0, Ldev/flexy/controlcenter/NavHost$1;->this$0:Ldev/flexy/controlcenter/NavHost;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/NavHost;->moving:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NavHost;->access$002(Ldev/flexy/controlcenter/NavHost;Z)Z

    .line 139
    iget-object v0, p0, Ldev/flexy/controlcenter/NavHost$1;->this$0:Ldev/flexy/controlcenter/NavHost;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/NavHost;->animator:Landroid/animation/ValueAnimator;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NavHost;->access$102(Ldev/flexy/controlcenter/NavHost;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    .line 140
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NavHost$1;->cancelled:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Ldev/flexy/controlcenter/NavHost$1;->val$end:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 141
    :cond_15
    return-void
.end method
