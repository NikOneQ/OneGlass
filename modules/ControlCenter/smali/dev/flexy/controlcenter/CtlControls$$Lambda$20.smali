.class final synthetic Ldev/flexy/controlcenter/CtlControls$$Lambda$20;
.super Ljava/lang/Object;
.source "CtlControls.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Factory;


# instance fields
.field private final arg$1:Ljava/lang/String;

.field private final arg$2:Ldev/flexy/controlcenter/Fn$ModuleAction;

.field private final arg$3:Ldev/flexy/controlcenter/Fn$ModuleAction;

.field private final arg$4:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;Ldev/flexy/controlcenter/Fn$ModuleAction;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$1:Ljava/lang/String;

    iput-object p2, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$2:Ldev/flexy/controlcenter/Fn$ModuleAction;

    iput-object p3, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$3:Ldev/flexy/controlcenter/Fn$ModuleAction;

    iput-object p4, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$4:Ljava/lang/String;

    return-void
.end method

.method public static lambdaFactory$(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;Ldev/flexy/controlcenter/Fn$ModuleAction;Ljava/lang/String;)Ldev/flexy/controlcenter/Fn$Factory;
    .registers 5

    new-instance v0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;

    invoke-direct {v0, p0, p1, p2, p3}, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;Ldev/flexy/controlcenter/Fn$ModuleAction;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public create(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 6

    iget-object v0, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$1:Ljava/lang/String;

    iget-object v1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$2:Ldev/flexy/controlcenter/Fn$ModuleAction;

    iget-object v2, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$3:Ldev/flexy/controlcenter/Fn$ModuleAction;

    iget-object v3, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$20;->arg$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Ldev/flexy/controlcenter/CtlControls;->lambda$launcher$30(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;Ldev/flexy/controlcenter/Fn$ModuleAction;Ljava/lang/String;Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;

    move-result-object v0

    return-object v0
.end method
