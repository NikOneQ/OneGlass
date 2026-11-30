.class final synthetic Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;
.super Ljava/lang/Object;
.source "ConnMenus.java"

# interfaces
.implements Ldev/flexy/controlcenter/ConnMenu$Model;


# static fields
.field private static final instance:Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;->instance:Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;->instance:Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;

    return-object v0
.end method


# virtual methods
.method public build(Ldev/flexy/controlcenter/ConnMenu;)V
    .registers 2

    invoke-static {p1}, Ldev/flexy/controlcenter/ConnMenus;->lambda$vpn$30(Ldev/flexy/controlcenter/ConnMenu;)V

    return-void
.end method
