.class Ldev/flexy/controlcenter/CtlControls$1;
.super Ldev/flexy/controlcenter/CtlLauncherModule;
.source "CtlControls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/CtlControls;->kinds()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Modules$Info;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;Ldev/flexy/controlcenter/Fn$ModuleAction;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Str;)V
    .registers 7

    .prologue
    .line 231
    invoke-direct/range {p0 .. p6}, Ldev/flexy/controlcenter/CtlLauncherModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;Ldev/flexy/controlcenter/Fn$ModuleAction;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Str;)V

    return-void
.end method


# virtual methods
.method step(FJ)Z
    .registers 6

    .prologue
    .line 235
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->refreshShortcuts()V

    .line 236
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/CtlLauncherModule;->step(FJ)Z

    move-result v0

    return v0
.end method
