.class final synthetic Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;
.super Ljava/lang/Object;
.source "SystemBlur.java"

# interfaces
.implements Ldev/flexy/controlcenter/SafeHook$Body;


# static fields
.field private static final instance:Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;

    invoke-direct {v0}, Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;->instance:Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;->instance:Ldev/flexy/controlcenter/SystemBlur$$Lambda$3;

    return-object v0
.end method


# virtual methods
.method public run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-static {p1}, Ldev/flexy/controlcenter/SystemBlur;->lambda$installHooks$2(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method
