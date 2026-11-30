.class final synthetic Ldev/flexy/controlcenter/SettingsActivity$$Lambda$14;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassToggle$Listener;


# instance fields
.field private final arg$1:Ldev/flexy/controlcenter/SettingsActivity;


# direct methods
.method private constructor <init>(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$14;->arg$1:Ldev/flexy/controlcenter/SettingsActivity;

    return-void
.end method

.method public static lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ldev/flexy/controlcenter/GlassToggle$Listener;
    .registers 2

    new-instance v0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$14;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$14;-><init>(Ldev/flexy/controlcenter/SettingsActivity;)V

    return-object v0
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 3

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$14;->arg$1:Ldev/flexy/controlcenter/SettingsActivity;

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->lambda$buildBackdrop$13(Ldev/flexy/controlcenter/SettingsActivity;Z)V

    return-void
.end method
