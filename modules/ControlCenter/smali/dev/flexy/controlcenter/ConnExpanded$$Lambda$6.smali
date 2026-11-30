.class final synthetic Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;
.super Ljava/lang/Object;
.source "ConnExpanded.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/ConnExpanded;

.field private final arg$2:Ldev/flexy/controlcenter/ConnMenu;

.field private final arg$3:Ldev/flexy/controlcenter/ConnExpanded$Item;


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/ConnExpanded;Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->arg$1:Ldev/flexy/controlcenter/ConnExpanded;

    iput-object p2, p0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->arg$2:Ldev/flexy/controlcenter/ConnMenu;

    iput-object p3, p0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->arg$3:Ldev/flexy/controlcenter/ConnExpanded$Item;

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/ConnExpanded;Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)Ljava/lang/Runnable;
    .registers 4

    new-instance v0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;

    invoke-direct {v0, p0, p1, p2}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;-><init>(Ldev/flexy/controlcenter/ConnExpanded;Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->arg$1:Ldev/flexy/controlcenter/ConnExpanded;

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->arg$2:Ldev/flexy/controlcenter/ConnMenu;

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->arg$3:Ldev/flexy/controlcenter/ConnExpanded$Item;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/ConnExpanded;->lambda$openMenu$5(Ldev/flexy/controlcenter/ConnExpanded;Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)V

    return-void
.end method
