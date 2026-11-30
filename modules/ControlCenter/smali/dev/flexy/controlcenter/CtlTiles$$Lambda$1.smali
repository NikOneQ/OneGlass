.class final synthetic Ldev/flexy/controlcenter/CtlTiles$$Lambda$1;
.super Ljava/lang/Object;
.source "CtlTiles.java"

# interfaces
.implements Ldev/flexy/controlcenter/SafeHook$Body;


# instance fields
.field private final arg$1:I


# direct methods
.method private constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldev/flexy/controlcenter/CtlTiles$$Lambda$1;->arg$1:I

    return-void
.end method

.method public static lambdaFactory$(I)Ldev/flexy/controlcenter/SafeHook$Body;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/CtlTiles$$Lambda$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/CtlTiles$$Lambda$1;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    iget v0, p0, Ldev/flexy/controlcenter/CtlTiles$$Lambda$1;->arg$1:I

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/CtlTiles;->lambda$hookCtor$0(ILde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method
