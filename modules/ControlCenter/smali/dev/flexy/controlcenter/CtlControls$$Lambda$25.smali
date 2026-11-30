.class final synthetic Ldev/flexy/controlcenter/CtlControls$$Lambda$25;
.super Ljava/lang/Object;
.source "CtlControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final arg$1:Z


# direct methods
.method private constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$25;->arg$1:Z

    return-void
.end method

.method public static lambdaFactory$(Z)Ljava/lang/Runnable;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/CtlControls$$Lambda$25;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/CtlControls$$Lambda$25;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$25;->arg$1:Z

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlControls;->lambda$lowPower$36(Z)V

    return-void
.end method
