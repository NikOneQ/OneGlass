.class final synthetic Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;
.super Ljava/lang/Object;
.source "DSBrightnessPanel.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Str;


# static fields
.field private static final instance:Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;

    invoke-direct {v0}, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;->instance:Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lambdaFactory$()Ldev/flexy/controlcenter/Fn$Str;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;->instance:Ldev/flexy/controlcenter/DSBrightnessPanel$$Lambda$4;

    return-object v0
.end method


# virtual methods
.method public get()Ljava/lang/String;
    .registers 2

    invoke-static {}, Ldev/flexy/controlcenter/DSBrightnessPanel;->lambda$new$3()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
