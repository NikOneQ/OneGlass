.class Ldev/flexy/controlcenter/CtlControls$2;
.super Ldev/flexy/controlcenter/ToggleModule;
.source "CtlControls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/CtlControls;->screenRecording(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$mirror:Ldev/flexy/controlcenter/EditTiles$Mirror;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Bool;Ldev/flexy/controlcenter/Fn$ModuleAction;ILjava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    .registers 8

    .prologue
    .line 311
    iput-object p7, p0, Ldev/flexy/controlcenter/CtlControls$2;->val$mirror:Ldev/flexy/controlcenter/EditTiles$Mirror;

    invoke-direct/range {p0 .. p6}, Ldev/flexy/controlcenter/ToggleModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Bool;Ldev/flexy/controlcenter/Fn$ModuleAction;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method step(FJ)Z
    .registers 6

    .prologue
    .line 315
    iget-object v0, p0, Ldev/flexy/controlcenter/CtlControls$2;->val$mirror:Ldev/flexy/controlcenter/EditTiles$Mirror;

    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->refreshSoon(Ldev/flexy/controlcenter/EditTiles$Mirror;)V

    .line 316
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/ToggleModule;->step(FJ)Z

    move-result v0

    return v0
.end method
