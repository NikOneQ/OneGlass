.class Ldev/flexy/controlcenter/BottomGrip$1;
.super Ljava/lang/Object;
.source "BottomGrip.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/BottomGrip;->install(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .line 47
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 48
    const-string v0, "onInputEvent"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_29

    if-eqz p3, :cond_29

    array-length v0, p3

    if-ne v0, v2, :cond_29

    .line 49
    aget-object p1, p3, v3

    check-cast p1, Landroid/view/InputEvent;

    .line 50
    instance-of p2, p1, Landroid/view/MotionEvent;

    if-eqz p2, :cond_28

    .line 52
    :try_start_1c
    check-cast p1, Landroid/view/MotionEvent;

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->bottomEvent(Landroid/view/MotionEvent;)V
    :try_end_21
    .catchall {:try_start_1c .. :try_end_21} :catchall_22

    .line 55
    goto :goto_28

    .line 53
    :catchall_22
    move-exception p1

    .line 54
    const-string p2, "bottom grip event"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 57
    :cond_28
    :goto_28
    return-object v1

    .line 59
    :cond_29
    const-string v0, "hashCode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 60
    :cond_3a
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    aget-object p2, p3, v3

    if-ne p1, p2, :cond_47

    goto :goto_48

    :cond_47
    move v2, v3

    :goto_48
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 61
    :cond_4d
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    const-string p1, "BottomGrip"

    return-object p1

    .line 62
    :cond_58
    return-object v1
.end method
