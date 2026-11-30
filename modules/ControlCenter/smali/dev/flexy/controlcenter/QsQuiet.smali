.class final Ldev/flexy/controlcenter/QsQuiet;
.super Ljava/lang/Object;
.source "QsQuiet.java"


# static fields
.field private static final ADAPTER:Ljava/lang/String; = "com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter"

.field private static final ANIMATOR:Ljava/lang/String; = "com.android.systemui.qs.animator.PanelSplitOpenAnimator"

.field private static final COMPOSE_VIEW:Ljava/lang/String; = "androidx.compose.ui.platform.ComposeView"

.field private static final RUNE:Ljava/lang/String; = "com.android.systemui.QpRune"

.field private static final ZERO:Ljava/lang/Float;

.field private static broken:Z

.field private static volatile compose:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static composeBuild:I

.field private static held:I

.field private static installed:Z

.field private static loggedHeld:Z

.field private static loggedPassed:Z

.field private static runeField:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 90
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/QsQuiet;->ZERO:Ljava/lang/Float;

    .line 97
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/QsQuiet;->compose:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    return-void
.end method

.method private static composeBuild()Z
    .registers 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 230
    sget v0, Ldev/flexy/controlcenter/QsQuiet;->composeBuild:I

    if-nez v0, :cond_1a

    .line 233
    :try_start_6
    sget-object v0, Ldev/flexy/controlcenter/QsQuiet;->runeField:Ljava/lang/reflect/Field;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_c} :catch_1f

    move-result v0

    move v3, v0

    .line 237
    :goto_e
    if-eqz v3, :cond_27

    move v0, v1

    :goto_11
    sput v0, Ldev/flexy/controlcenter/QsQuiet;->composeBuild:I

    .line 238
    if-nez v3, :cond_1a

    const-string v0, "qs quiet: not a Compose quick panel, off"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 240
    :cond_1a
    sget v0, Ldev/flexy/controlcenter/QsQuiet;->composeBuild:I

    if-lez v0, :cond_29

    :goto_1e
    return v1

    .line 234
    :catch_1f
    move-exception v0

    .line 235
    const-string v3, "qs quiet: no QUICK_PANEL_COMPOSE, off"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v2

    goto :goto_e

    .line 237
    :cond_27
    const/4 v0, -0x1

    goto :goto_11

    :cond_29
    move v1, v2

    .line 240
    goto :goto_1e
.end method

.method private static composeRune(Ljava/lang/ClassLoader;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 163
    :try_start_2
    const-string v2, "com.android.systemui.QpRune"

    const/4 v3, 0x0

    invoke-static {v2, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "QUICK_PANEL_COMPOSE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_e
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_e} :catch_f
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_e} :catch_12

    .line 168
    :goto_e
    return v0

    .line 165
    :catch_f
    move-exception v0

    move v0, v1

    .line 166
    goto :goto_e

    .line 167
    :catch_12
    move-exception v1

    goto :goto_e
.end method

.method private static hidden()Z
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 223
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_7

    .line 225
    :goto_6
    return v1

    .line 224
    :cond_7
    sget-object v0, Ldev/flexy/controlcenter/QsQuiet;->compose:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 225
    if-eqz v0, :cond_20

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_20

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    :goto_1e
    move v1, v0

    goto :goto_6

    :cond_20
    move v0, v1

    goto :goto_1e
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 6

    .prologue
    .line 111
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-nez v0, :cond_a

    invoke-static {p0}, Ldev/flexy/controlcenter/QsQuiet;->composeRune(Ljava/lang/ClassLoader;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 115
    :cond_a
    const-string v0, "qs quiet: not needed (One UI 8.0: legacy quick settings, no Compose grid)"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 155
    :goto_f
    return-void

    .line 119
    :cond_10
    :try_start_10
    const-string v0, "com.android.systemui.qs.animator.PanelSplitOpenAnimator"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 120
    const-string v1, "setOverScrollAmount"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 121
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-eq v2, v3, :cond_51

    .line 122
    new-instance v0, Ljava/lang/NoSuchMethodException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setOverScrollAmount returns "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 123
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_4a} :catch_4a

    .line 152
    :catch_4a
    move-exception v0

    .line 153
    const-string v1, "qs quiet: off, One UI\'s quick settings as they are"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    .line 125
    :cond_51
    :try_start_51
    const-string v1, "setOverScrollAmount"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/QsQuiet;->only(Ljava/lang/Class;Ljava/lang/String;)V

    .line 127
    const-string v1, "overExpansionAmount"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq v1, v2, :cond_6c

    .line 128
    new-instance v0, Ljava/lang/NoSuchFieldException;

    const-string v1, "overExpansionAmount is not a float"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 130
    :cond_6c
    const-string v1, "overExpansionBarAnimators"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 131
    const-string v1, "com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 132
    const-string v2, "composeAdapter"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    if-eq v2, v1, :cond_8c

    .line 133
    new-instance v0, Ljava/lang/NoSuchFieldException;

    const-string v1, "composeAdapter is not the compose adapter"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 135
    :cond_8c
    const-string v2, "_overscrollFraction"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 136
    const-string v1, "com.android.systemui.QpRune"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "QUICK_PANEL_COMPOSE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 137
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v2, v3, :cond_ae

    .line 138
    new-instance v0, Ljava/lang/NoSuchFieldException;

    const-string v1, "QUICK_PANEL_COMPOSE is not a boolean"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 140
    :cond_ae
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 141
    sput-object v1, Ldev/flexy/controlcenter/QsQuiet;->runeField:Ljava/lang/reflect/Field;

    .line 143
    const-string v1, "com.android.systemui.samsung.quicksetting.SecQSPanelCompose"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 144
    const-string v2, "attachComposeView"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/QsQuiet;->only(Ljava/lang/Class;Ljava/lang/String;)V

    .line 145
    const-string v2, "attachComposeView"

    const-string v3, "qs quiet attach"

    invoke-static {}, Ldev/flexy/controlcenter/QsQuiet$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v4

    .line 146
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v3

    .line 145
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 147
    const-string v1, "setOverScrollAmount"

    const-string v2, "qs quiet overscroll"

    invoke-static {}, Ldev/flexy/controlcenter/QsQuiet$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    .line 148
    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    .line 147
    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 149
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/QsQuiet;->installed:Z

    .line 150
    const-string v0, "qs quiet: installed (One UI\'s overscroll held at 0 while its quick settings are hidden)"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_e6
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_e6} :catch_4a

    goto/16 :goto_f
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 146
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/QsQuiet;->onAttach(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 148
    invoke-static {p0}, Ldev/flexy/controlcenter/QsQuiet;->onOverScroll(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method private static onAttach(Ljava/lang/Object;)V
    .registers 7

    .prologue
    .line 186
    const/4 v2, 0x0

    .line 187
    invoke-static {p0}, Ldev/flexy/controlcenter/QsQuiet;->rootOf(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 188
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2e

    .line 189
    check-cast v0, Landroid/view/ViewGroup;

    .line 191
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    move v3, v1

    :goto_12
    if-ltz v3, :cond_2e

    if-nez v2, :cond_2e

    .line 192
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 193
    const-string v4, "androidx.compose.ui.platform.ComposeView"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 191
    :goto_2a
    add-int/lit8 v3, v3, -0x1

    move-object v2, v1

    goto :goto_12

    .line 197
    :cond_2e
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/QsQuiet;->compose:Ljava/lang/ref/WeakReference;

    .line 198
    return-void

    :cond_36
    move-object v1, v2

    goto :goto_2a
.end method

.method private static onOverScroll(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5

    .prologue
    const/4 v3, 0x1

    .line 245
    sget-boolean v0, Ldev/flexy/controlcenter/QsQuiet;->installed:Z

    if-eqz v0, :cond_9

    sget-boolean v0, Ldev/flexy/controlcenter/QsQuiet;->broken:Z

    if-eqz v0, :cond_a

    .line 270
    :cond_9
    :goto_9
    return-void

    .line 247
    :cond_a
    :try_start_a
    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    .line 248
    if-eqz v1, :cond_9

    array-length v0, v1

    if-ne v0, v3, :cond_9

    const/4 v0, 0x0

    aget-object v0, v1, v0

    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_9

    .line 250
    const/4 v0, 0x0

    aget-object v0, v1, v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_9

    .line 251
    invoke-static {}, Ldev/flexy/controlcenter/QsQuiet;->hidden()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Ldev/flexy/controlcenter/QsQuiet;->composeBuild()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 259
    const/4 v0, 0x0

    sget-object v2, Ldev/flexy/controlcenter/QsQuiet;->ZERO:Ljava/lang/Float;

    aput-object v2, v1, v0
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_37} :catch_38

    goto :goto_9

    .line 266
    :catch_38
    move-exception v0

    .line 267
    sput-boolean v3, Ldev/flexy/controlcenter/QsQuiet;->broken:Z

    .line 268
    const-string v1, "qs quiet: off"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method

.method private static only(Ljava/lang/Class;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 177
    .line 178
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    move v1, v2

    move v0, v2

    :goto_8
    if-ge v1, v4, :cond_1b

    aget-object v2, v3, v1

    .line 179
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    add-int/lit8 v0, v0, 0x1

    .line 178
    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 181
    :cond_1b
    const/4 v1, 0x1

    if-eq v0, v1, :cond_49

    new-instance v1, Ljava/lang/NoSuchMethodException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 182
    :cond_49
    return-void
.end method

.method private static rootOf(Ljava/lang/Object;)Landroid/view/View;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 202
    if-nez p0, :cond_4

    .line 214
    :cond_3
    :goto_3
    return-object v1

    .line 203
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object v2, v0

    :goto_9
    if-eqz v2, :cond_3

    .line 205
    :try_start_b
    const-string v0, "mView"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 206
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 207
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 208
    instance-of v3, v0, Landroid/view/View;

    if-eqz v3, :cond_21

    check-cast v0, Landroid/view/View;
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_1f} :catch_23
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_1f} :catch_2a

    :goto_1f
    move-object v1, v0

    goto :goto_3

    :cond_21
    move-object v0, v1

    goto :goto_1f

    .line 209
    :catch_23
    move-exception v0

    .line 203
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    move-object v2, v0

    goto :goto_9

    .line 210
    :catch_2a
    move-exception v0

    goto :goto_3
.end method
