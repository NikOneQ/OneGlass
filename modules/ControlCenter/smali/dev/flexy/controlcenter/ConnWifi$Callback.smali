.class final Ldev/flexy/controlcenter/ConnWifi$Callback;
.super Ljava/lang/Object;
.source "ConnWifi.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/ConnWifi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Callback"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/ConnWifi$1;)V
    .registers 2

    .prologue
    .line 209
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnWifi$Callback;-><init>()V

    return-void
.end method

.method static synthetic lambda$invoke$0(ILjava/util/List;)V
    .registers 3

    .prologue
    .line 221
    # getter for: Ldev/flexy/controlcenter/ConnWifi;->started:Z
    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->access$300()Z

    move-result v0

    if-eqz v0, :cond_11

    # getter for: Ldev/flexy/controlcenter/ConnWifi;->generation:I
    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->access$100()I

    move-result v0

    if-ne p0, v0, :cond_11

    if-eqz p1, :cond_11

    # invokes: Ldev/flexy/controlcenter/ConnWifi;->onEntries(Ljava/util/List;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/ConnWifi;->access$400(Ljava/util/List;)V

    .line 222
    :cond_11
    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 213
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    .line 214
    const/4 v3, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_b} :catch_8e

    move-result v5

    sparse-switch v5, :sswitch_data_a2

    :cond_f
    :goto_f
    packed-switch v3, :pswitch_data_b4

    .line 238
    :goto_12
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    .line 239
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v3, :cond_96

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 241
    :goto_1e
    return-object v0

    .line 214
    :sswitch_1f
    :try_start_1f
    const-string v5, "onAccessPointsChanged"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    move v3, v2

    goto :goto_f

    :sswitch_29
    const-string v5, "equals"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    move v3, v0

    goto :goto_f

    :sswitch_33
    const-string v5, "hashCode"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/4 v3, 0x2

    goto :goto_f

    :sswitch_3d
    const-string v5, "toString"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/4 v3, 0x3

    goto :goto_f

    .line 217
    :pswitch_47
    if-eqz p3, :cond_6f

    array-length v0, p3

    if-lez v0, :cond_6f

    const/4 v0, 0x0

    aget-object v0, p3, v0

    instance-of v0, v0, Ljava/util/List;

    if-eqz v0, :cond_6f

    .line 218
    new-instance v3, Ljava/util/ArrayList;

    const/4 v0, 0x0

    aget-object v0, p3, v0

    check-cast v0, Ljava/util/List;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v3

    .line 219
    :goto_5e
    # getter for: Ldev/flexy/controlcenter/ConnWifi;->generation:I
    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->access$100()I

    move-result v3

    .line 220
    # invokes: Ldev/flexy/controlcenter/ConnWifi;->main()Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/ConnWifi;->access$200()Landroid/os/Handler;

    move-result-object v4

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/ConnWifi$Callback$$Lambda$1;->lambdaFactory$(ILjava/util/List;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-object v0, v1

    .line 223
    goto :goto_1e

    :cond_6f
    move-object v0, v1

    .line 218
    goto :goto_5e

    .line 226
    :pswitch_71
    if-eqz p3, :cond_80

    array-length v3, p3

    if-ne v3, v0, :cond_80

    const/4 v3, 0x0

    aget-object v3, p3, v3

    if-ne p1, v3, :cond_80

    :goto_7b
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_1e

    :cond_80
    move v0, v2

    goto :goto_7b

    .line 228
    :pswitch_82
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1e

    .line 230
    :pswitch_8b
    const-string v0, "ControlCenterWifiCallback"
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_8d} :catch_8e

    goto :goto_1e

    .line 235
    :catch_8e
    move-exception v0

    .line 236
    const-string v3, "conn: wifi callback"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_12

    .line 240
    :cond_96
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v3, :cond_9f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1e

    :cond_9f
    move-object v0, v1

    .line 241
    goto/16 :goto_1e

    .line 214
    :sswitch_data_a2
    .sparse-switch
        -0x70446312 -> :sswitch_1f
        -0x69e9ad94 -> :sswitch_3d
        -0x4d378041 -> :sswitch_29
        0x8cdac1b -> :sswitch_33
    .end sparse-switch

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_47
        :pswitch_71
        :pswitch_82
        :pswitch_8b
    .end packed-switch
.end method
