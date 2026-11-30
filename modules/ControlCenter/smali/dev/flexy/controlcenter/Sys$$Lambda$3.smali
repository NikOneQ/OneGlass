.class final synthetic Ldev/flexy/controlcenter/Sys$$Lambda$3;
.super Ljava/lang/Object;
.source "Sys.java"

# interfaces
.implements Ldev/flexy/controlcenter/SafeHook$Body;


# instance fields
.field private final arg$1:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/Sys$$Lambda$3;->arg$1:Ljava/lang/String;

    return-void
.end method

.method public static lambdaFactory$(Ljava/lang/String;)Ldev/flexy/controlcenter/SafeHook$Body;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/Sys$$Lambda$3;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/Sys$$Lambda$3;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    iget-object v0, p0, Ldev/flexy/controlcenter/Sys$$Lambda$3;->arg$1:Ljava/lang/String;

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/Sys;->lambda$catchInstances$2(Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method
