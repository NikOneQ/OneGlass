.class final Ldev/flexy/controlcenter/EditTiles$Callback;
.super Ljava/lang/Object;
.source "EditTiles.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/EditTiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Callback"
.end annotation


# instance fields
.field private final m:Ldev/flexy/controlcenter/EditTiles$Mirror;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    .registers 2

    .prologue
    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 470
    iput-object p1, p0, Ldev/flexy/controlcenter/EditTiles$Callback;->m:Ldev/flexy/controlcenter/EditTiles$Mirror;

    .line 471
    return-void
.end method

.method static synthetic lambda$invoke$0(Ldev/flexy/controlcenter/EditTiles$Callback;Ldev/flexy/controlcenter/EditTiles$Snapshot;)V
    .registers 4

    .prologue
    .line 482
    .line 484
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/EditTiles$Callback;->m:Ldev/flexy/controlcenter/EditTiles$Mirror;

    # invokes: Ldev/flexy/controlcenter/EditTiles;->apply(Ldev/flexy/controlcenter/EditTiles$Mirror;Ldev/flexy/controlcenter/EditTiles$Snapshot;)V
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/EditTiles;->access$600(Ldev/flexy/controlcenter/EditTiles$Mirror;Ldev/flexy/controlcenter/EditTiles$Snapshot;)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6
    .catchall {:try_start_0 .. :try_end_5} :catchall_d

    .line 490
    :goto_5
    return-void

    .line 485
    :catch_6
    move-exception v0

    .line 486
    :try_start_7
    const-string v1, "tile state"

    # invokes: Ldev/flexy/controlcenter/EditTiles;->once(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/EditTiles;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_d

    goto :goto_5

    .line 488
    :catchall_d
    move-exception v0

    .line 489
    throw v0
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 476
    :try_start_2
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    .line 477
    const-string v3, "onStateChanged"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 478
    if-eqz p3, :cond_2c

    array-length v0, p3

    if-lez v0, :cond_2c

    const/4 v0, 0x0

    aget-object v0, p3, v0

    if-eqz v0, :cond_2c

    .line 479
    const/4 v0, 0x0

    aget-object v0, p3, v0

    # invokes: Ldev/flexy/controlcenter/EditTiles;->read(Ljava/lang/Object;)Ldev/flexy/controlcenter/EditTiles$Snapshot;
    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->access$400(Ljava/lang/Object;)Ldev/flexy/controlcenter/EditTiles$Snapshot;

    move-result-object v0

    .line 480
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 481
    if-eqz v1, :cond_2c

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditTiles$Callback$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/EditTiles$Callback;Ldev/flexy/controlcenter/EditTiles$Snapshot;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 492
    :cond_2c
    const/4 v0, 0x0

    .line 499
    :goto_2d
    return-object v0

    .line 494
    :cond_2e
    const-string v3, "equals"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    if-eqz p3, :cond_45

    array-length v2, p3

    if-ne v2, v0, :cond_45

    const/4 v2, 0x0

    aget-object v2, p3, v2

    if-ne p1, v2, :cond_45

    :goto_40
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_2d

    :cond_45
    move v0, v1

    goto :goto_40

    .line 495
    :cond_47
    const-string v0, "hashCode"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2d

    .line 496
    :cond_58
    const-string v0, "toString"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ControlCenterTile("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/EditTiles$Callback;->m:Ldev/flexy/controlcenter/EditTiles$Mirror;

    iget-object v1, v1, Ldev/flexy/controlcenter/EditTiles$Mirror;->spec:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    .line 497
    :cond_7e
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    # invokes: Ldev/flexy/controlcenter/EditTiles;->zero(Ljava/lang/Class;)Ljava/lang/Object;
    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->access$500(Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_85
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_85} :catch_87

    move-result-object v0

    goto :goto_2d

    .line 498
    :catch_87
    move-exception v0

    .line 499
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    # invokes: Ldev/flexy/controlcenter/EditTiles;->zero(Ljava/lang/Class;)Ljava/lang/Object;
    invoke-static {v0}, Ldev/flexy/controlcenter/EditTiles;->access$500(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_2d
.end method
