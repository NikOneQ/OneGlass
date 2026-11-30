.class final synthetic Ldev/flexy/controlcenter/FocusModes$$Lambda$4;
.super Ljava/lang/Object;
.source "FocusModes.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/FocusModes$Mode;

.field private final arg$2:Z


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/FocusModes$Mode;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;->arg$1:Ldev/flexy/controlcenter/FocusModes$Mode;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;->arg$2:Z

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/FocusModes$Mode;Z)Ljava/lang/Runnable;
    .registers 3

    new-instance v0, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;

    invoke-direct {v0, p0, p1}, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;-><init>(Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;->arg$1:Ldev/flexy/controlcenter/FocusModes$Mode;

    iget-boolean v1, p0, Ldev/flexy/controlcenter/FocusModes$$Lambda$4;->arg$2:Z

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/FocusModes;->lambda$deactivate$3(Ldev/flexy/controlcenter/FocusModes$Mode;Z)V

    return-void
.end method
