.class final Ldev/flexy/controlcenter/FoldTouch;
.super Ljava/lang/Object;
.source "FoldTouch.java"


# static fields
.field private static fSelf:Ljava/lang/reflect/Field;

.field private static fShown:Ljava/lang/reflect/Field;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method static ncShown()Z
    .registers 4

    .line 19
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Ldev/flexy/controlcenter/FoldTouch;->fSelf:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    if-nez v1, :cond_22

    .line 20
    const-class v1, Ldev/flexy/controlcenter/NotifCenter;

    .line 21
    const-string v3, "self"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/FoldTouch;->fSelf:Ljava/lang/reflect/Field;

    .line 22
    sget-object v3, Ldev/flexy/controlcenter/FoldTouch;->fSelf:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 23
    const-string v3, "shown"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/FoldTouch;->fShown:Ljava/lang/reflect/Field;

    .line 24
    sget-object v1, Ldev/flexy/controlcenter/FoldTouch;->fShown:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 26
    :cond_22
    sget-object v1, Ldev/flexy/controlcenter/FoldTouch;->fSelf:Ljava/lang/reflect/Field;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 27
    if-nez v1, :cond_2c

    :goto_2b
    goto :goto_33

    :cond_2c
    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    goto :goto_2b

    .line 28
    :goto_33
    if-eqz v3, :cond_46

    sget-object v1, Ldev/flexy/controlcenter/FoldTouch;->fShown:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v1
    :try_end_43
    .catchall {:try_start_1 .. :try_end_43} :catchall_47

    if-eqz v1, :cond_46

    move v0, v2

    :cond_46
    return v0

    .line 29
    :catchall_47
    move-exception v1

    .line 30
    return v0
.end method
