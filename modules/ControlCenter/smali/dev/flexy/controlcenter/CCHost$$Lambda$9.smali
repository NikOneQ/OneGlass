.class final synthetic Ldev/flexy/controlcenter/CCHost$$Lambda$9;
.super Ljava/lang/Object;
.source "CCHost.java"

# interfaces
.implements Ldev/flexy/controlcenter/SafeHook$Body;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/CCHost$CtorBody;


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/CCHost$CtorBody;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/CCHost$$Lambda$9;->arg$1:Ldev/flexy/controlcenter/CCHost$CtorBody;

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/CCHost$CtorBody;)Ldev/flexy/controlcenter/SafeHook$Body;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/CCHost$$Lambda$9;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/CCHost$$Lambda$9;-><init>(Ldev/flexy/controlcenter/CCHost$CtorBody;)V

    return-object v0
.end method


# virtual methods
.method public run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    iget-object v0, p0, Ldev/flexy/controlcenter/CCHost$$Lambda$9;->arg$1:Ldev/flexy/controlcenter/CCHost$CtorBody;

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/CCHost;->lambda$hookCtor$13(Ldev/flexy/controlcenter/CCHost$CtorBody;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method
