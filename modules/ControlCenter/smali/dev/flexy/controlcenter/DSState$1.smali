.class Ldev/flexy/controlcenter/DSState$1;
.super Landroid/database/ContentObserver;
.source "DSState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/DSState;->install()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .prologue
    .line 95
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .prologue
    .line 99
    :try_start_0
    # invokes: Ldev/flexy/controlcenter/DSState;->read()V
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->access$000()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 103
    :goto_3
    return-void

    .line 100
    :catch_4
    move-exception v0

    .line 101
    const-string v1, "ds: observer"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
