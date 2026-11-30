.class Ldev/flexy/controlcenter/Controls$2;
.super Landroid/content/BroadcastReceiver;
.source "Controls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Controls;->install(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 134
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .prologue
    .line 138
    :try_start_0
    # invokes: Ldev/flexy/controlcenter/Controls;->receive(Landroid/content/Intent;)V
    invoke-static {p2}, Ldev/flexy/controlcenter/Controls;->access$700(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 142
    :goto_3
    return-void

    .line 139
    :catch_4
    move-exception v0

    .line 140
    const-string v1, "controls broadcast"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
