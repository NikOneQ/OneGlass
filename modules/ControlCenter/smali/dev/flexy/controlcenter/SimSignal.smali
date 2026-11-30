.class final Ldev/flexy/controlcenter/SimSignal;
.super Ljava/lang/Object;
.source "SimSignal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/SimSignal$Listener;
    }
.end annotation


# static fields
.field private static final INVALID:I = -0x1

.field private static cbA:Landroid/telephony/TelephonyCallback;

.field private static cbB:Landroid/telephony/TelephonyCallback;

.field private static failed:Z

.field private static volatile levelA:I

.field private static volatile levelB:I

.field private static volatile serviceA:Z

.field private static volatile serviceB:Z

.field private static volatile subA:I

.field private static volatile subB:I

.field private static tmA:Landroid/telephony/TelephonyManager;

.field private static tmB:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x1

    const/4 v0, -0x1

    .line 20
    sput v0, Ldev/flexy/controlcenter/SimSignal;->subA:I

    .line 21
    sput v0, Ldev/flexy/controlcenter/SimSignal;->subB:I

    .line 22
    sput v0, Ldev/flexy/controlcenter/SimSignal;->levelA:I

    .line 23
    sput v0, Ldev/flexy/controlcenter/SimSignal;->levelB:I

    .line 24
    sput-boolean v1, Ldev/flexy/controlcenter/SimSignal;->serviceA:Z

    .line 25
    sput-boolean v1, Ldev/flexy/controlcenter/SimSignal;->serviceB:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 17
    sget v0, Ldev/flexy/controlcenter/SimSignal;->subA:I

    return v0
.end method

.method static synthetic access$100()I
    .registers 1

    .prologue
    .line 17
    sget v0, Ldev/flexy/controlcenter/SimSignal;->levelA:I

    return v0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .prologue
    .line 17
    sput p0, Ldev/flexy/controlcenter/SimSignal;->levelA:I

    return p0
.end method

.method static synthetic access$200()Z
    .registers 1

    .prologue
    .line 17
    sget-boolean v0, Ldev/flexy/controlcenter/SimSignal;->serviceA:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 17
    sput-boolean p0, Ldev/flexy/controlcenter/SimSignal;->serviceA:Z

    return p0
.end method

.method static synthetic access$300()I
    .registers 1

    .prologue
    .line 17
    sget v0, Ldev/flexy/controlcenter/SimSignal;->subB:I

    return v0
.end method

.method static synthetic access$400()I
    .registers 1

    .prologue
    .line 17
    sget v0, Ldev/flexy/controlcenter/SimSignal;->levelB:I

    return v0
.end method

.method static synthetic access$402(I)I
    .registers 1

    .prologue
    .line 17
    sput p0, Ldev/flexy/controlcenter/SimSignal;->levelB:I

    return p0
.end method

.method static synthetic access$500()Z
    .registers 1

    .prologue
    .line 17
    sget-boolean v0, Ldev/flexy/controlcenter/SimSignal;->serviceB:Z

    return v0
.end method

.method static synthetic access$502(Z)Z
    .registers 1

    .prologue
    .line 17
    sput-boolean p0, Ldev/flexy/controlcenter/SimSignal;->serviceB:Z

    return p0
.end method

.method static inService(I)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 98
    const/4 v1, -0x1

    if-ne p0, v1, :cond_5

    .line 101
    :cond_4
    :goto_4
    return v0

    .line 99
    :cond_5
    sget v1, Ldev/flexy/controlcenter/SimSignal;->subA:I

    if-ne p0, v1, :cond_c

    sget-boolean v0, Ldev/flexy/controlcenter/SimSignal;->serviceA:Z

    goto :goto_4

    .line 100
    :cond_c
    sget v1, Ldev/flexy/controlcenter/SimSignal;->subB:I

    if-ne p0, v1, :cond_4

    sget-boolean v0, Ldev/flexy/controlcenter/SimSignal;->serviceB:Z

    goto :goto_4
.end method

.method static level(I)I
    .registers 3

    .prologue
    const/4 v0, -0x1

    .line 90
    if-ne p0, v0, :cond_4

    .line 93
    :cond_3
    :goto_3
    return v0

    .line 91
    :cond_4
    sget v1, Ldev/flexy/controlcenter/SimSignal;->subA:I

    if-ne p0, v1, :cond_b

    sget v0, Ldev/flexy/controlcenter/SimSignal;->levelA:I

    goto :goto_3

    .line 92
    :cond_b
    sget v1, Ldev/flexy/controlcenter/SimSignal;->subB:I

    if-ne p0, v1, :cond_3

    sget v0, Ldev/flexy/controlcenter/SimSignal;->levelB:I

    goto :goto_3
.end method

.method static listen(Landroid/content/Context;II)V
    .registers 7

    .prologue
    .line 40
    sget v0, Ldev/flexy/controlcenter/SimSignal;->subA:I

    if-ne p1, v0, :cond_9

    sget v0, Ldev/flexy/controlcenter/SimSignal;->subB:I

    if-ne p2, v0, :cond_9

    .line 66
    :cond_8
    :goto_8
    return-void

    .line 41
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->stop()V

    .line 42
    sput p1, Ldev/flexy/controlcenter/SimSignal;->subA:I

    .line 43
    sput p2, Ldev/flexy/controlcenter/SimSignal;->subB:I

    .line 44
    sget-boolean v0, Ldev/flexy/controlcenter/SimSignal;->failed:Z

    if-nez v0, :cond_8

    if-eqz p0, :cond_8

    .line 46
    :try_start_16
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 47
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 48
    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 49
    new-instance v2, Ldev/flexy/controlcenter/SimSignal$Listener;

    invoke-direct {v2, p1}, Ldev/flexy/controlcenter/SimSignal$Listener;-><init>(I)V

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 51
    sput-object v1, Ldev/flexy/controlcenter/SimSignal;->tmA:Landroid/telephony/TelephonyManager;

    .line 52
    sput-object v2, Ldev/flexy/controlcenter/SimSignal;->cbA:Landroid/telephony/TelephonyCallback;

    .line 54
    :cond_38
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 55
    invoke-virtual {v0, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 56
    new-instance v1, Ldev/flexy/controlcenter/SimSignal$Listener;

    invoke-direct {v1, p2}, Ldev/flexy/controlcenter/SimSignal$Listener;-><init>(I)V

    .line 57
    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 58
    sput-object v0, Ldev/flexy/controlcenter/SimSignal;->tmB:Landroid/telephony/TelephonyManager;

    .line 59
    sput-object v1, Ldev/flexy/controlcenter/SimSignal;->cbB:Landroid/telephony/TelephonyCallback;
    :try_end_52
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_52} :catch_53

    goto :goto_8

    .line 61
    :catch_53
    move-exception v0

    .line 62
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/SimSignal;->failed:Z

    .line 63
    invoke-static {}, Ldev/flexy/controlcenter/SimSignal;->stop()V

    .line 64
    const-string v1, "sim signal callbacks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method private static stop()V
    .registers 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 71
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/SimSignal;->tmA:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_12

    sget-object v0, Ldev/flexy/controlcenter/SimSignal;->cbA:Landroid/telephony/TelephonyCallback;

    if-eqz v0, :cond_12

    sget-object v0, Ldev/flexy/controlcenter/SimSignal;->tmA:Landroid/telephony/TelephonyManager;

    sget-object v1, Ldev/flexy/controlcenter/SimSignal;->cbA:Landroid/telephony/TelephonyCallback;

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_12} :catch_34

    .line 75
    :cond_12
    :goto_12
    :try_start_12
    sget-object v0, Ldev/flexy/controlcenter/SimSignal;->tmB:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_21

    sget-object v0, Ldev/flexy/controlcenter/SimSignal;->cbB:Landroid/telephony/TelephonyCallback;

    if-eqz v0, :cond_21

    sget-object v0, Ldev/flexy/controlcenter/SimSignal;->tmB:Landroid/telephony/TelephonyManager;

    sget-object v1, Ldev/flexy/controlcenter/SimSignal;->cbB:Landroid/telephony/TelephonyCallback;

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_21} :catch_32

    .line 78
    :cond_21
    :goto_21
    sput-object v2, Ldev/flexy/controlcenter/SimSignal;->tmA:Landroid/telephony/TelephonyManager;

    .line 79
    sput-object v2, Ldev/flexy/controlcenter/SimSignal;->tmB:Landroid/telephony/TelephonyManager;

    .line 80
    sput-object v2, Ldev/flexy/controlcenter/SimSignal;->cbA:Landroid/telephony/TelephonyCallback;

    .line 81
    sput-object v2, Ldev/flexy/controlcenter/SimSignal;->cbB:Landroid/telephony/TelephonyCallback;

    .line 82
    sput v3, Ldev/flexy/controlcenter/SimSignal;->levelA:I

    .line 83
    sput v3, Ldev/flexy/controlcenter/SimSignal;->levelB:I

    .line 84
    sput-boolean v4, Ldev/flexy/controlcenter/SimSignal;->serviceA:Z

    .line 85
    sput-boolean v4, Ldev/flexy/controlcenter/SimSignal;->serviceB:Z

    .line 86
    return-void

    .line 76
    :catch_32
    move-exception v0

    goto :goto_21

    .line 72
    :catch_34
    move-exception v0

    goto :goto_12
.end method
