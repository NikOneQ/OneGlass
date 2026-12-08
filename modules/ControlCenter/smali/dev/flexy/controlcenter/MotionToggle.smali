.class final Ldev/flexy/controlcenter/MotionToggle;
.super Ljava/lang/Object;
.source "MotionToggle.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassToggle$Listener;


# instance fields
.field private final activity:Landroid/app/Activity;


# direct methods
.method private constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Ldev/flexy/controlcenter/MotionToggle;->activity:Landroid/app/Activity;

    .line 12
    return-void
.end method

.method static add(Landroid/app/Activity;Ljava/lang/Object;)V
    .registers 12

    .line 16
    :try_start_0
    const-string v0, "rows"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/MotionToggle;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 17
    invoke-static {p0}, Ldev/flexy/controlcenter/MotionToggle;->prefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "legacy_motion"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    move v1, v2

    goto :goto_17

    :cond_16
    move v1, v3

    .line 18
    :goto_17
    nop

    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_22
    if-ge v3, v5, :cond_3e

    aget-object v7, v4, v3

    .line 20
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "toggleRow"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3b

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    array-length v8, v8

    const/4 v9, 0x5

    if-ne v8, v9, :cond_3b

    .line 21
    move-object v6, v7

    .line 19
    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    .line 24
    :cond_3e
    invoke-virtual {v6, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 25
    const-string v2, "\u0421\u0442\u0430\u0440\u044b\u0435 \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438"

    const-string v3, "Old animations"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u041a\u0430\u043a \u0431\u044b\u043b\u043e \u0434\u043e \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0439 iOS 27 (Glasmio): \u043f\u0440\u0443\u0436\u0438\u043d\u044b, \u043e\u0442\u043a\u043b\u0438\u043a \u043d\u0430 \u043a\u0430\u0441\u0430\u043d\u0438\u0435, \u0437\u0430\u0434\u0435\u0440\u0436\u043a\u0438"

    const-string v4, "As before the iOS 27 motion (Glasmio): springs, touch response, delays"

    .line 26
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 28
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-instance v4, Ldev/flexy/controlcenter/MotionToggle;

    invoke-direct {v4, p0}, Ldev/flexy/controlcenter/MotionToggle;-><init>(Landroid/app/Activity;)V

    filled-new-array {p1, v2, v3, v1, v4}, [Ljava/lang/Object;

    move-result-object p0

    .line 25
    invoke-virtual {v6, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_61
    .catchall {:try_start_0 .. :try_end_61} :catchall_62

    .line 31
    goto :goto_68

    .line 29
    :catchall_62
    move-exception p0

    .line 30
    const-string p1, "legacy motion row"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 32
    :goto_68
    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 51
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 52
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static prefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;
    .registers 3

    .line 46
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 4

    .line 37
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/MotionToggle;->activity:Landroid/app/Activity;

    invoke-static {v0}, Ldev/flexy/controlcenter/MotionToggle;->prefs(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "legacy_motion"

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 38
    iget-object p1, p0, Ldev/flexy/controlcenter/MotionToggle;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "content://dev.flexy.controlcenter.settings"

    .line 39
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 38
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 42
    goto :goto_2f

    .line 40
    :catchall_29
    move-exception p1

    .line 41
    const-string v0, "legacy motion set"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 43
    :goto_2f
    return-void
.end method
