.class final Ldev/flexy/controlcenter/DSTorchModule;
.super Ldev/flexy/controlcenter/ToggleModule;
.source "DSTorchModule.java"


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Modules$Info;)V
    .registers 9

    .prologue
    .line 14
    invoke-static {}, Ldev/flexy/controlcenter/DSTorchModule$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Bool;

    move-result-object v2

    invoke-static {}, Ldev/flexy/controlcenter/DSTorchModule$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$ModuleAction;

    move-result-object v3

    const v4, -0xff7701

    const-string v5, "flashlight"

    const-string v6, "flashlight.on"

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/ToggleModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Bool;Ldev/flexy/controlcenter/Fn$ModuleAction;ILjava/lang/String;Ljava/lang/String;)V

    .line 16
    invoke-static {}, Ldev/flexy/controlcenter/DSTorchModule$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$ModuleAction;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/DSTorchModule;->onHold(Ldev/flexy/controlcenter/Fn$ModuleAction;)Ldev/flexy/controlcenter/ToggleModule;

    .line 17
    return-void
.end method

.method static synthetic lambda$new$0()Z
    .registers 1

    .prologue
    .line 14
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$new$1(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 14
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->toggleTorch()V

    return-void
.end method

.method static synthetic lambda$new$2(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 16
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/FeatureDisplaySound;->onLongPress(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 5

    .prologue
    .line 22
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->torchUsable()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_c
    const/4 v0, 0x1

    .line 23
    :goto_d
    if-eqz v0, :cond_15

    :goto_f
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/ToggleModule;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 24
    return-void

    .line 22
    :cond_13
    const/4 v0, 0x0

    goto :goto_d

    .line 23
    :cond_15
    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p3, v0

    goto :goto_f
.end method
