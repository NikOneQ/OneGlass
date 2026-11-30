.class final synthetic Ldev/flexy/controlcenter/CtlControls$$Lambda$19;
.super Ljava/lang/Object;
.source "CtlControls.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Str;


# instance fields
.field private final arg$1:[Ljava/lang/String;


# direct methods
.method private constructor <init>([Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$19;->arg$1:[Ljava/lang/String;

    return-void
.end method

.method public static lambdaFactory$([Ljava/lang/String;)Ldev/flexy/controlcenter/Fn$Str;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/CtlControls$$Lambda$19;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/CtlControls$$Lambda$19;-><init>([Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public get()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ldev/flexy/controlcenter/CtlControls$$Lambda$19;->arg$1:[Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/CtlControls;->lambda$info$28([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
