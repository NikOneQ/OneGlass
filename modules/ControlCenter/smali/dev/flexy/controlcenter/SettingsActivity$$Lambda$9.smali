.class final synthetic Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/SettingsActivity;

.field private final arg$2:[Ldev/flexy/controlcenter/Rows$Row;

.field private final arg$3:I


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;[Ldev/flexy/controlcenter/Rows$Row;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->arg$1:Ldev/flexy/controlcenter/SettingsActivity;

    iput-object p2, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->arg$2:[Ldev/flexy/controlcenter/Rows$Row;

    iput p3, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->arg$3:I

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;[Ldev/flexy/controlcenter/Rows$Row;I)Ljava/lang/Runnable;
    .registers 4

    new-instance v0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;

    invoke-direct {v0, p0, p1, p2}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;-><init>(Ldev/flexy/controlcenter/SettingsActivity;[Ldev/flexy/controlcenter/Rows$Row;I)V

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->arg$1:Ldev/flexy/controlcenter/SettingsActivity;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->arg$2:[Ldev/flexy/controlcenter/Rows$Row;

    iget v2, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->arg$3:I

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/SettingsActivity;->lambda$buildLanguage$8(Ldev/flexy/controlcenter/SettingsActivity;[Ldev/flexy/controlcenter/Rows$Row;I)V

    return-void
.end method
