.class final synthetic Ldev/flexy/controlcenter/CtlControls$$Lambda$21;
.super Ljava/lang/Object;
.source "CtlControls.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Bool;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/EditTiles$Mirror;


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$21;->arg$1:Ldev/flexy/controlcenter/EditTiles$Mirror;

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/EditTiles$Mirror;)Ldev/flexy/controlcenter/Fn$Bool;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/CtlControls$$Lambda$21;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/CtlControls$$Lambda$21;-><init>(Ldev/flexy/controlcenter/EditTiles$Mirror;)V

    return-object v0
.end method


# virtual methods
.method public get()Z
    .registers 2

    iget-object v0, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$21;->arg$1:Ldev/flexy/controlcenter/EditTiles$Mirror;

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlControls;->lambda$screenRecording$31(Ldev/flexy/controlcenter/EditTiles$Mirror;)Z

    move-result v0

    return v0
.end method
