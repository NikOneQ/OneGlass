.class public final synthetic Ldev/flexy/controlcenter/NcSwitch$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:[Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/Object;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/NcSwitch$$ExternalSyntheticLambda0;->f$0:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/flexy/controlcenter/NcSwitch$$ExternalSyntheticLambda0;->f$0:[Ljava/lang/Object;

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/NcSwitch;->lambda$finish$0([Ljava/lang/Object;Landroid/animation/ValueAnimator;)V

    return-void
.end method
