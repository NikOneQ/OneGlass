.class final synthetic Ldev/flexy/controlcenter/CtlControls$$Lambda$26;
.super Ljava/lang/Object;
.source "CtlControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final arg$1:Landroid/content/Intent;


# direct methods
.method private constructor <init>(Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$26;->arg$1:Landroid/content/Intent;

    return-void
.end method

.method public static lambdaFactory$(Landroid/content/Intent;)Ljava/lang/Runnable;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/CtlControls$$Lambda$26;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/CtlControls$$Lambda$26;-><init>(Landroid/content/Intent;)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$26;->arg$1:Landroid/content/Intent;

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlControls;->lambda$magnifier$34(Landroid/content/Intent;)V

    return-void
.end method
