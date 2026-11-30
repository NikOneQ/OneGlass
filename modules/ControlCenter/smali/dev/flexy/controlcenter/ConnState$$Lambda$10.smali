.class final synthetic Ldev/flexy/controlcenter/ConnState$$Lambda$10;
.super Ljava/lang/Object;
.source "ConnState.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final instance:Ldev/flexy/controlcenter/ConnState$$Lambda$10;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldev/flexy/controlcenter/ConnState$$Lambda$10;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ConnState$$Lambda$10;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnState$$Lambda$10;->instance:Ldev/flexy/controlcenter/ConnState$$Lambda$10;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lambdaFactory$()Ljava/lang/Runnable;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/ConnState$$Lambda$10;->instance:Ldev/flexy/controlcenter/ConnState$$Lambda$10;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 1

    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->lambda$probeQuickShareSettings$17()V

    return-void
.end method
