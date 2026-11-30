.class final Ldev/flexy/controlcenter/FeatureLaunchers;
.super Ljava/lang/Object;
.source "FeatureLaunchers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/FeatureLaunchers$CameraMenu;,
        Ldev/flexy/controlcenter/FeatureLaunchers$T;
    }
.end annotation


# static fields
.field private static final AREA:Landroid/graphics/RectF;

.field static final RESTART_GLYPH:Ljava/lang/String; = "arrow.clockwise"

.field private static final RESTART_PATH:Ljava/lang/String; = "M18.511 7.436A8.5 8.5 0 1 1 10.817 4.483L11.123 6.661A6.3 6.3 0 1 0 16.826 8.85ZM16.569 8.143A1.1 1.1 0 1 1 18.769 8.143A1.1 1.1 0 1 1 16.569 8.143ZM15.6 5.5L10.4 9.7L10.4 1.3Z"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 93
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FeatureLaunchers;->AREA:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    return-void
.end method

.method static hasLongPress(Ldev/flexy/controlcenter/Module;)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 155
    iget-object v3, p0, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    const/4 v2, -0x1

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_30

    :cond_c
    :goto_c
    packed-switch v2, :pswitch_data_3e

    move v0, v1

    .line 162
    :pswitch_10
    return v0

    .line 155
    :sswitch_11
    const-string v4, "timer"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    move v2, v1

    goto :goto_c

    :sswitch_1b
    const-string v4, "camera"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    move v2, v0

    goto :goto_c

    :sswitch_25
    const-string v4, "calculator"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/4 v2, 0x2

    goto :goto_c

    nop

    :sswitch_data_30
    .sparse-switch
        -0x51863cdb -> :sswitch_1b
        -0x43dc94fe -> :sswitch_25
        0x6940745 -> :sswitch_11
    .end sparse-switch

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_10
        :pswitch_10
        :pswitch_10
    .end packed-switch
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 1

    .prologue
    .line 78
    invoke-static {p0}, Ldev/flexy/controlcenter/LaunchActions;->installHooks(Ljava/lang/ClassLoader;)V

    .line 79
    return-void
.end method

.method static synthetic lambda$onLongPress$1()V
    .registers 1

    .prologue
    .line 175
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchActions;->camera(I)V

    return-void
.end method

.method static synthetic lambda$onLongPress$2()V
    .registers 1

    .prologue
    .line 177
    const/4 v0, 0x1

    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchActions;->camera(I)V

    return-void
.end method

.method static synthetic lambda$onLongPress$3()V
    .registers 1

    .prologue
    .line 179
    const/4 v0, 0x2

    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchActions;->camera(I)V

    return-void
.end method

.method static synthetic lambda$onLongPress$4()V
    .registers 1

    .prologue
    .line 181
    const/4 v0, 0x3

    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchActions;->camera(I)V

    return-void
.end method

.method static synthetic lambda$onLongPress$5()V
    .registers 0

    .prologue
    .line 189
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->timer()V

    return-void
.end method

.method static synthetic lambda$onLongPress$6()V
    .registers 0

    .prologue
    .line 191
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->stopwatch()V

    return-void
.end method

.method static synthetic lambda$onLongPress$7()V
    .registers 0

    .prologue
    .line 192
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->createAlarm()V

    return-void
.end method

.method static synthetic lambda$onLongPress$8()V
    .registers 0

    .prologue
    .line 198
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->calculator()V

    return-void
.end method

.method static synthetic lambda$register$0(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 2

    .prologue
    .line 88
    new-instance v0, Ldev/flexy/controlcenter/LaunchMirroringModule;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchMirroringModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;)V

    return-object v0
.end method

.method static varargs menuWidth(Ldev/flexy/controlcenter/CCView;F[Ljava/lang/String;)F
    .registers 9

    .prologue
    .line 105
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    .line 106
    const/4 v0, 0x0

    .line 108
    const/high16 v1, 0x41880000    # 17.0f

    const/16 v3, 0x190

    const/4 v4, -0x1

    :try_start_a
    invoke-virtual {p0, v1, v3, v4}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v3

    .line 109
    array-length v4, p2

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v4, :cond_27

    aget-object v5, p2, v1

    .line 110
    if-eqz v5, :cond_1e

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_1d} :catch_21

    move-result v0

    .line 109
    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 112
    :catch_21
    move-exception v1

    .line 113
    const-string v3, "launchers: menu width"

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 115
    :cond_27
    const v1, 0x427acccd    # 62.7f

    div-float/2addr v0, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float v1, v0

    .line 116
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    if-eqz v0, :cond_52

    sget-object v0, Ldev/flexy/controlcenter/FeatureLaunchers;->AREA:Landroid/graphics/RectF;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v0, v2

    .line 118
    :goto_49
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 117
    :cond_52
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    const/high16 v2, 0x42000000    # 32.0f

    sub-float/2addr v0, v2

    goto :goto_49
.end method

.method static onLongPress(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 168
    :try_start_3
    iget-object v4, p1, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_12c

    :cond_d
    move v0, v1

    :goto_e
    packed-switch v0, :pswitch_data_13a

    .line 202
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/FeatureLaunchers;->onTap(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V

    .line 208
    :goto_14
    return-void

    .line 168
    :sswitch_15
    const-string v2, "camera"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_e

    :sswitch_1e
    const-string v0, "timer"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_e

    :sswitch_28
    const-string v0, "calculator"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    move v0, v3

    goto :goto_e

    .line 170
    :pswitch_32
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->refreshShortcuts()V

    .line 171
    new-instance v0, Ldev/flexy/controlcenter/FeatureLaunchers$CameraMenu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/FeatureLaunchers$CameraMenu;-><init>()V

    invoke-virtual {v0, p0, p1}, Ldev/flexy/controlcenter/FeatureLaunchers$CameraMenu;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/FeatureLaunchers$CameraMenu;

    move-result-object v0

    const v1, 0x4372b333    # 242.7f

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    sget-object v4, Ldev/flexy/controlcenter/FeatureLaunchers$T;->PORTRAIT_SELFIE:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ldev/flexy/controlcenter/FeatureLaunchers$T;->PORTRAIT:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ldev/flexy/controlcenter/Text;->VIDEO:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    sget-object v4, Ldev/flexy/controlcenter/Text;->SELFIE:Ljava/lang/String;

    aput-object v4, v2, v3

    .line 172
    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/FeatureLaunchers;->menuWidth(Ldev/flexy/controlcenter/CCView;F[Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/FeatureLaunchers$CameraMenu;->width(F)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "f.circle"

    sget-object v2, Ldev/flexy/controlcenter/FeatureLaunchers$T;->PORTRAIT_SELFIE:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 174
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "f.circle"

    sget-object v2, Ldev/flexy/controlcenter/FeatureLaunchers$T;->PORTRAIT:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 176
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "video"

    sget-object v2, Ldev/flexy/controlcenter/Text;->VIDEO:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$4;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 178
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "selfie"

    sget-object v2, Ldev/flexy/controlcenter/Text;->SELFIE:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 180
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    .line 182
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;
    :try_end_93
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_93} :catch_94

    goto :goto_14

    .line 205
    :catch_94
    move-exception v0

    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "launcher hold "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_14

    .line 185
    :pswitch_af
    :try_start_af
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->refreshShortcuts()V

    .line 186
    new-instance v0, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Menu;-><init>()V

    invoke-virtual {v0, p0, p1}, Ldev/flexy/controlcenter/Menu;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const/high16 v1, 0x436c0000    # 236.0f

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    sget-object v4, Ldev/flexy/controlcenter/Text;->START_TIMER:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ldev/flexy/controlcenter/Text;->START_STOPWATCH:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ldev/flexy/controlcenter/Text;->CREATE_ALARM:Ljava/lang/String;

    aput-object v4, v2, v3

    .line 187
    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/FeatureLaunchers;->menuWidth(Ldev/flexy/controlcenter/CCView;F[Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Menu;->width(F)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "timer"

    sget-object v2, Ldev/flexy/controlcenter/Text;->START_TIMER:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 189
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "stopwatch"

    sget-object v2, Ldev/flexy/controlcenter/Text;->START_STOPWATCH:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$7;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 190
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "alarm"

    sget-object v2, Ldev/flexy/controlcenter/Text;->CREATE_ALARM:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$8;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 192
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    .line 193
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;

    goto/16 :goto_14

    .line 196
    :pswitch_100
    new-instance v0, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Menu;-><init>()V

    invoke-virtual {v0, p0, p1}, Ldev/flexy/controlcenter/Menu;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const/high16 v1, 0x43730000    # 243.0f

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    sget-object v4, Ldev/flexy/controlcenter/FeatureLaunchers$T;->OPEN_CALCULATOR:Ljava/lang/String;

    aput-object v4, v2, v3

    .line 197
    invoke-static {p0, v1, v2}, Ldev/flexy/controlcenter/FeatureLaunchers;->menuWidth(Ldev/flexy/controlcenter/CCView;F[Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Menu;->width(F)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    const-string v1, "calculator"

    sget-object v2, Ldev/flexy/controlcenter/FeatureLaunchers$T;->OPEN_CALCULATOR:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$9;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 198
    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    .line 199
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;
    :try_end_12a
    .catch Ljava/lang/Throwable; {:try_start_af .. :try_end_12a} :catch_94

    goto/16 :goto_14

    .line 168
    :sswitch_data_12c
    .sparse-switch
        -0x51863cdb -> :sswitch_15
        -0x43dc94fe -> :sswitch_28
        0x6940745 -> :sswitch_1e
    .end sparse-switch

    :pswitch_data_13a
    .packed-switch 0x0
        :pswitch_32
        :pswitch_af
        :pswitch_100
    .end packed-switch
.end method

.method static onPowerLongPress(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .prologue
    .line 216
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    .line 217
    instance-of v1, v0, Ldev/flexy/controlcenter/LaunchPowerOff;

    if-eqz v1, :cond_9

    .line 224
    :goto_8
    return-void

    .line 218
    :cond_9
    if-eqz v0, :cond_e

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    .line 219
    :cond_e
    new-instance v0, Ldev/flexy/controlcenter/LaunchPowerOff;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchPowerOff;-><init>(Ldev/flexy/controlcenter/CCView;)V

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_8

    .line 220
    :catch_17
    move-exception v0

    .line 221
    const-string v1, "power hold"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 222
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->onePowerMenu()V

    goto :goto_8
.end method

.method static onPowerTap(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 212
    return-void
.end method

.method static onTap(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 123
    :try_start_0
    iget-object v1, p1, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    const/4 v0, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_6e

    :cond_a
    :goto_a
    packed-switch v0, :pswitch_data_84

    .line 145
    :goto_d
    return-void

    .line 123
    :sswitch_e
    const-string v2, "timer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v0, 0x0

    goto :goto_a

    :sswitch_18
    const-string v2, "calculator"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v0, 0x1

    goto :goto_a

    :sswitch_22
    const-string v2, "camera"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v0, 0x2

    goto :goto_a

    :sswitch_2c
    const-string v2, "mirroring"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v0, 0x3

    goto :goto_a

    :sswitch_36
    const-string v2, "scanner"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v0, 0x4

    goto :goto_a

    .line 125
    :pswitch_40
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureLaunchers;->openTimer(Ldev/flexy/controlcenter/CCView;)V
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_43} :catch_44

    goto :goto_d

    .line 142
    :catch_44
    move-exception v0

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "launcher tap "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_d

    .line 128
    :pswitch_5e
    :try_start_5e
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->calculator()V

    goto :goto_d

    .line 131
    :pswitch_62
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->camera()V

    goto :goto_d

    .line 134
    :pswitch_66
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->mirroring()V

    goto :goto_d

    .line 137
    :pswitch_6a
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->scanner()V
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_6d} :catch_44

    goto :goto_d

    .line 123
    :sswitch_data_6e
    .sparse-switch
        -0x51863cdb -> :sswitch_22
        -0x43dc94fe -> :sswitch_18
        0x6940745 -> :sswitch_e
        0x13df1fc3 -> :sswitch_2c
        0x71e6f5fe -> :sswitch_36
    .end sparse-switch

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_40
        :pswitch_5e
        :pswitch_62
        :pswitch_66
        :pswitch_6a
    .end packed-switch
.end method

.method private static openTimer(Ldev/flexy/controlcenter/CCView;)V
    .registers 2

    .prologue
    .line 149
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    .line 150
    instance-of v0, v0, Ldev/flexy/controlcenter/LaunchTimerPanel;

    if-eqz v0, :cond_9

    .line 152
    :goto_8
    return-void

    .line 151
    :cond_9
    new-instance v0, Ldev/flexy/controlcenter/LaunchTimerPanel;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchTimerPanel;-><init>(Ldev/flexy/controlcenter/CCView;)V

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V

    goto :goto_8
.end method

.method static register()V
    .registers 5

    .prologue
    .line 82
    const-string v0, "arrow.clockwise"

    invoke-static {v0}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 83
    const-string v0, "arrow.clockwise"

    const/4 v1, 0x0

    const-string v2, "M18.511 7.436A8.5 8.5 0 1 1 10.817 4.483L11.123 6.661A6.3 6.3 0 1 0 16.826 8.85ZM16.569 8.143A1.1 1.1 0 1 1 18.769 8.143A1.1 1.1 0 1 1 16.569 8.143ZM15.6 5.5L10.4 9.7L10.4 1.3Z"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 86
    :cond_12
    const-string v0, "mirroring"

    invoke-static {v0}, Ldev/flexy/controlcenter/Modules;->info(Ljava/lang/String;)Ldev/flexy/controlcenter/Modules$Info;

    move-result-object v0

    .line 87
    if-eqz v0, :cond_21

    .line 88
    invoke-static {}, Ldev/flexy/controlcenter/FeatureLaunchers$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Factory;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Modules;->register(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Factory;)V

    .line 90
    :cond_21
    return-void
.end method
