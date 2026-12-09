.class final Ldev/flexy/controlcenter/FoldPrefs;
.super Ljava/lang/Object;
.source "FoldPrefs.java"


# static fields
.field static final BIT_SWITCH:I = 0x20000

.field static volatile swipe:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Z)V
    .registers 4

    .line 24
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/FoldPrefs;->set(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Z)V

    return-void
.end method

.method static addSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 11

    .line 76
    const-string v0, "toggleRow"

    :try_start_2
    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 77
    const-string v3, "rows"

    invoke-static {p0, v3}, Ldev/flexy/controlcenter/FoldPrefs;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 78
    const-string v4, "section"

    const-string v5, "\u0421\u041a\u041b\u0410\u0414\u041d\u042b\u0415 \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u042b"

    const-string v6, "FOLDABLE PHONES"

    invoke-static {v5, v6}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0414\u043b\u044f Galaxy Z Fold \u0438 \u0434\u0440\u0443\u0433\u0438\u0445 \u0441\u043a\u043b\u0430\u0434\u043d\u044b\u0445: \u0432\u043d\u0435\u0448\u043d\u0438\u0439 \u044d\u043a\u0440\u0430\u043d \u0438 \u0431\u043e\u043b\u044c\u0448\u043e\u0439 \u0432\u043d\u0443\u0442\u0440\u0435\u043d\u043d\u0438\u0439. \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0432\u0441\u0451 \u043a\u0430\u043a \u0440\u0430\u043d\u044c\u0448\u0435."

    const-string v7, "For Galaxy Z Fold and other foldables: the cover screen and the big inner screen. Off: everything as before."

    .line 79
    invoke-static {v6, v7}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {p1, v5, v6}, [Ljava/lang/Object;

    move-result-object p1

    .line 78
    const/4 v5, 0x3

    invoke-static {v3, v4, v5, p1}, Ldev/flexy/controlcenter/FoldPrefs;->call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "card"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 83
    const-string v4, "\u041f\u0435\u0440\u0435\u0445\u043e\u0434 \u043f\u0430\u043b\u044c\u0446\u0435\u043c"

    const-string v5, "Switch with the finger"

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0423\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f \u21c4 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u0441\u0432\u0430\u0439\u043f\u043e\u043c \u0432\u0431\u043e\u043a \u0441 \u043b\u044e\u0431\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430 \u0432\u043d\u0435 \u043a\u0430\u0440\u0442\u043e\u0447\u0435\u043a: \u043f\u0430\u043d\u0435\u043b\u044c \u0438\u0434\u0451\u0442 \u0437\u0430 \u043f\u0430\u043b\u044c\u0446\u0435\u043c, \u043f\u043b\u0438\u0442\u043a\u0438 \u043f\u0430\u0434\u0430\u044e\u0442 \u0441\u0432\u0435\u0440\u0445\u0443. \u041d\u0430 \u0432\u043d\u0443\u0442\u0440\u0435\u043d\u043d\u0435\u043c \u044d\u043a\u0440\u0430\u043d\u0435 \u043e\u0431\u0435 \u043f\u0430\u043d\u0435\u043b\u0438 \u0441\u043c\u0435\u043d\u044f\u044e\u0442\u0441\u044f \u0432\u0441\u043b\u0435\u0434 \u0437\u0430 \u043f\u0430\u043b\u044c\u0446\u0435\u043c, \u0440\u044f\u0434\u044b \u043f\u0430\u0434\u0430\u044e\u0442 \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443"

    const-string v6, "Notifications \u21c4 Control Center by a sideways swipe anywhere off the cards: the panel follows the finger, the tiles fall in from above. On the inner screen both panels change with the finger, the rows dropping in one by one"

    .line 84
    invoke-static {v5, v6}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "fold_switch"

    .line 90
    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_53

    move v6, v7

    goto :goto_54

    :cond_53
    move v6, v2

    :goto_54
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-instance v8, Ldev/flexy/controlcenter/FoldPrefs$1;

    invoke-direct {v8, p0, v1}, Ldev/flexy/controlcenter/FoldPrefs$1;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    filled-new-array {p1, v4, v5, v6, v8}, [Ljava/lang/Object;

    move-result-object v4

    .line 83
    const/4 v5, 0x5

    invoke-static {v3, v0, v5, v4}, Ldev/flexy/controlcenter/FoldPrefs;->call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    const-string v4, "\u041a\u043e\u043b\u043e\u043d\u043a\u043e\u0439 \u0441\u043b\u0435\u0432\u0430"

    const-string v6, "Column on the left"

    invoke-static {v4, v6}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "\u0420\u0430\u0441\u043a\u0440\u044b\u0442\u044b\u0439 Fold \u0438 \u043f\u043b\u0430\u043d\u0448\u0435\u0442\u044b: \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f \u043a\u043e\u043b\u043e\u043d\u043a\u043e\u0439 \u0441\u043b\u0435\u0432\u0430, \u043a\u0430\u043a \u0431\u044b\u0441\u0442\u0440\u044b\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0441\u043f\u0440\u0430\u0432\u0430. \u0412\u044b\u043a\u043b. \u2014 \u043d\u0430 \u0432\u0435\u0441\u044c \u044d\u043a\u0440\u0430\u043d. \u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0441 \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u044b\u043c \u00ab\u041f\u0435\u0440\u0435\u0445\u043e\u0434\u043e\u043c \u043f\u0430\u043b\u044c\u0446\u0435\u043c\u00bb"

    const-string v8, "Unfolded Fold and tablets: notifications as a column on the left, like the quick settings on the right. Off: the whole screen. Works with \"Switch with the finger\" on"

    .line 97
    invoke-static {v6, v8}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "nc_column"

    .line 101
    invoke-interface {v1, v8, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    if-eqz v8, :cond_7e

    move v2, v7

    :cond_7e
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-instance v7, Ldev/flexy/controlcenter/FoldPrefs$2;

    invoke-direct {v7, p0, v1}, Ldev/flexy/controlcenter/FoldPrefs$2;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    filled-new-array {p1, v4, v6, v2, v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 96
    invoke-static {v3, v0, v5, p0}, Ldev/flexy/controlcenter/FoldPrefs;->call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8e
    .catchall {:try_start_2 .. :try_end_8e} :catchall_8f

    .line 109
    goto :goto_95

    .line 107
    :catchall_8f
    move-exception p0

    .line 108
    const-string p1, "fold section"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 110
    :goto_95
    return-void
.end method

.method static band(F)F
    .registers 2

    .line 148
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->band(F)F

    move-result p0

    :cond_8
    return p0
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 190
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_2b

    aget-object v3, v0, v2

    .line 191
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, p2, :cond_28

    .line 192
    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 193
    invoke-virtual {v3, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 190
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 196
    :cond_2b
    new-instance p0, Ljava/lang/NoSuchMethodException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static ccBackdropOff()Z
    .registers 2

    .line 143
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_b

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method static ccDim(F)F
    .registers 2

    .line 138
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->ccDim(F)F

    move-result p0

    :cond_8
    return p0
.end method

.method static ccStatus(F)F
    .registers 2

    .line 153
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Ldev/flexy/controlcenter/FingerSwitch;->ccStatus(F)F

    move-result p0

    :cond_8
    return p0
.end method

.method static ccTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 171
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_c

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FingerSwitch;->ccTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 201
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 202
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static onSplitState(Landroid/view/View;I)V
    .registers 3

    .line 126
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_7

    .line 127
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FixedBackdrop;->update(Landroid/view/View;I)V

    .line 129
    :cond_7
    return-void
.end method

.method static packWith(Landroid/content/Context;I)I
    .registers 4

    .line 36
    :try_start_0
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 37
    const-string v0, "fold_switch"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_11

    const/high16 v1, 0x20000

    :cond_11
    or-int v0, p1, v1

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->pack(Landroid/content/SharedPreferences;)I

    move-result p0
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_19

    or-int/2addr p0, v0

    return p0

    .line 38
    :catchall_19
    move-exception p0

    .line 39
    return p1
.end method

.method static replaying()Z
    .registers 1

    .line 176
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/NcSwitch;->replaying()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method static rowsOff()Z
    .registers 5

    .line 158
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/CcClose;->frame(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    .line 159
    return v1

    .line 161
    :cond_c
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_21

    invoke-static {}, Ldev/flexy/controlcenter/RowDrop;->active()Z

    move-result v0

    sget v3, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1c

    move v3, v1

    goto :goto_1d

    :cond_1c
    move v3, v2

    :goto_1d
    or-int/2addr v0, v3

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    move v1, v2

    :goto_22
    return v1
.end method

.method static scrimAlpha(I)I
    .registers 2

    .line 133
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->scrimAlpha(I)I

    move-result p0

    :cond_8
    return p0
.end method

.method private static set(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Z)V
    .registers 4

    .line 114
    :try_start_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz p3, :cond_8

    const/4 p3, 0x1

    goto :goto_9

    :cond_8
    const/4 p3, 0x0

    :goto_9
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 115
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "content://dev.flexy.controlcenter.settings"

    .line 116
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 115
    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 119
    goto :goto_36

    .line 117
    :catchall_1f
    move-exception p0

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "fold set "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 120
    :goto_36
    return-void
.end method

.method static startToNc(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;F)Z
    .registers 4

    .line 166
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_c

    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/FingerSwitch;->startToNc(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;F)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method static tintArgs([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 2

    .line 181
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->tintArgs([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    :cond_8
    return-object p0
.end method

.method static unpack(I)I
    .registers 3

    .line 46
    const/high16 v0, 0x20000

    and-int/2addr v0, p0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    :try_start_8
    sput-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    .line 47
    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->unpack(I)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_e

    .line 50
    goto :goto_14

    .line 48
    :catchall_e
    move-exception v0

    .line 49
    const-string v1, "fold prefs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 51
    :goto_14
    return p0
.end method

.method static update(Landroid/content/Context;Landroid/content/ContentValues;)Z
    .registers 9

    .line 56
    const/4 v0, 0x0

    if-eqz p1, :cond_55

    const-string v1, "fold_switch"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "nc_column"

    if-nez v2, :cond_14

    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_55

    .line 59
    :cond_14
    const-string v2, "controlcenter"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 60
    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    move v3, v0

    :goto_23
    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ge v3, v5, :cond_43

    aget-object v5, v1, v3

    .line 61
    invoke-virtual {p1, v5}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_40

    .line 62
    invoke-virtual {p1, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 63
    if-eqz v6, :cond_3c

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz v6, :cond_3c

    goto :goto_3d

    :cond_3c
    move v4, v0

    :goto_3d
    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 60
    :cond_40
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 66
    :cond_43
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 67
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "content://dev.flexy.controlcenter.settings"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 68
    return v4

    .line 57
    :cond_55
    :goto_55
    return v0
.end method

.method static windowBlur(F)F
    .registers 2

    .line 186
    sget-boolean v0, Ldev/flexy/controlcenter/FoldPrefs;->swipe:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Ldev/flexy/controlcenter/NcLayout;->windowBlur(F)F

    move-result p0

    :cond_8
    return p0
.end method
