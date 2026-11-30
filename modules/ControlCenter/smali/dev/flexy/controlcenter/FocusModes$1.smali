.class Ldev/flexy/controlcenter/FocusModes$1;
.super Landroid/database/ContentObserver;
.source "FocusModes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/FocusModes;->install()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .prologue
    .line 387
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .prologue
    .line 391
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/FocusModes;->changed()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 395
    :goto_3
    return-void

    .line 392
    :catch_4
    move-exception v0

    .line 393
    const-string v1, "focus observer"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
