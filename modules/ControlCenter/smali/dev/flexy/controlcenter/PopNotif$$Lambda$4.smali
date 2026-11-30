.class final synthetic Ldev/flexy/controlcenter/PopNotif$$Lambda$4;
.super Ljava/lang/Object;
.source "PopNotif.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private final arg$1:F

.field private final arg$2:F

.field private final arg$3:F

.field private final arg$4:F


# direct methods
.method private constructor <init>(FFFF)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$1:F

    iput p2, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$2:F

    iput p3, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$3:F

    iput p4, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$4:F

    return-void
.end method

.method public static lambdaFactory$(FFFF)Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    .registers 5

    new-instance v0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;

    invoke-direct {v0, p0, p1, p2, p3}, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;-><init>(FFFF)V

    return-object v0
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    iget v0, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$1:F

    iget v1, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$2:F

    iget v2, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$3:F

    iget v3, p0, Ldev/flexy/controlcenter/PopNotif$$Lambda$4;->arg$4:F

    invoke-static {v0, v1, v2, v3, p1}, Ldev/flexy/controlcenter/PopNotif;->lambda$animate$3(FFFFLandroid/animation/ValueAnimator;)V

    return-void
.end method
