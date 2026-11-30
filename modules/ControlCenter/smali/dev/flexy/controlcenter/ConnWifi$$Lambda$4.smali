.class final synthetic Ldev/flexy/controlcenter/ConnWifi$$Lambda$4;
.super Ljava/lang/Object;
.source "ConnWifi.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/ConnWifi$Net;


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/ConnWifi$Net;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/ConnWifi$$Lambda$4;->arg$1:Ldev/flexy/controlcenter/ConnWifi$Net;

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/ConnWifi$Net;)Ljava/lang/reflect/InvocationHandler;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/ConnWifi$$Lambda$4;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/ConnWifi$$Lambda$4;-><init>(Ldev/flexy/controlcenter/ConnWifi$Net;)V

    return-object v0
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnWifi$$Lambda$4;->arg$1:Ldev/flexy/controlcenter/ConnWifi$Net;

    invoke-static {v0, p1, p2, p3}, Ldev/flexy/controlcenter/ConnWifi;->lambda$connectCallback$5(Ldev/flexy/controlcenter/ConnWifi$Net;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
