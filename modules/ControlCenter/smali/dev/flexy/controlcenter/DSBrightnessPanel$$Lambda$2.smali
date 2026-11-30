.class final synthetic Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;
.super Ljava/lang/Object;
.source "DSBrightnessPanel.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Bool;


# static fields
.field private static final instance:Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;

    invoke-direct {v0}, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;->instance:Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;->instance:Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$2;

    return-object v0
.end method


# virtual methods
.method public get()Z
    .registers 2

    invoke-static {}, Ldev/flexy/controlcenter/DSBrightnessPanel;->lambda$new$1()Z

    move-result v0

    return v0
.end method
