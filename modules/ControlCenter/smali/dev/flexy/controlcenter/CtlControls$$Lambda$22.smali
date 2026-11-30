.class final synthetic Ldev/flexy/controlcenter/CtlControls$$Lambda$22;
.super Ljava/lang/Object;
.source "CtlControls.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$ModuleAction;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/EditTiles$Mirror;

.field private final arg$2:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/EditTiles$Mirror;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$22;->arg$1:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iput-object p2, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$22;->arg$2:Ljava/lang/String;

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/EditTiles$Mirror;Ljava/lang/String;)Ldev/flexy/controlcenter/Fn$ModuleAction;
    .registers 3

    new-instance v0, Ldev/flexy/controlcenter/CtlControls$$Lambda$22;

    invoke-direct {v0, p0, p1}, Ldev/flexy/controlcenter/CtlControls$$Lambda$22;-><init>(Ldev/flexy/controlcenter/EditTiles$Mirror;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public run(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$22;->arg$1:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget-object v1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$22;->arg$2:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2, p3}, Ldev/flexy/controlcenter/CtlControls;->lambda$screenRecording$32(Ldev/flexy/controlcenter/EditTiles$Mirror;Ljava/lang/String;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V

    return-void
.end method
