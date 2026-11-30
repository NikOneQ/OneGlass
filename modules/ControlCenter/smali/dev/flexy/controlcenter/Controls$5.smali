.class Ldev/flexy/controlcenter/Controls$5;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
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
    .line 206
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 3

    .prologue
    .line 210
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->changed()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 214
    :goto_3
    return-void

    .line 211
    :catch_4
    move-exception v0

    .line 212
    const-string v1, "controls subscriptions"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
