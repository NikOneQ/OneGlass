.class final Ldev/flexy/controlcenter/LegacyQs;
.super Ljava/lang/Object;
.source "LegacyQs.java"


# static fields
.field private static final FRAGMENT_LISTENER:Ljava/lang/String; = "com.android.systemui.shade.QuickSettingsControllerImpl$QsFragmentListener"

.field private static final QS_SCROLL:Ldev/flexy/controlcenter/Entry$CachedField;

.field private static final SCROLL_ID:Ljava/lang/String; = "expanded_qs_scroll_view"

.field private static final SPLIT:Ljava/lang/String; = "com.android.systemui.shade.SecPanelSplitHelper"

.field private static final STATE:Ldev/flexy/controlcenter/Entry$CachedField;

.field private static final STATE_ON_DOWN:Ldev/flexy/controlcenter/Entry$CachedField;

.field private static final TRANSITION:Ljava/lang/String; = "com.android.systemui.qs.animator.PanelTransitionAnimator"

.field private static final TRANSITION_STATE:Ldev/flexy/controlcenter/Entry$CachedField;

.field static adapterSlid:Z

.field private static fallbackLogged:Z

.field private static refused:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 54
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "qsScrollView"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/LegacyQs;->QS_SCROLL:Ldev/flexy/controlcenter/Entry$CachedField;

    .line 55
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "currentState"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/LegacyQs;->STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    .line 56
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "panelTransitionState"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/LegacyQs;->TRANSITION_STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    .line 59
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/LegacyQs;->refused:Ljava/lang/ref/WeakReference;

    .line 200
    new-instance v0, Ldev/flexy/controlcenter/Entry$CachedField;

    const-string v1, "stateOnDown"

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Entry$CachedField;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/LegacyQs;->STATE_ON_DOWN:Ldev/flexy/controlcenter/Entry$CachedField;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;F)V
    .registers 2

    .prologue
    .line 45
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/LegacyQs;->draggedSlide(Ljava/lang/Object;F)V

    return-void
.end method

.method private static count(Ljava/util/Set;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set",
            "<*>;)I"
        }
    .end annotation

    .prologue
    .line 298
    if-nez p0, :cond_4

    const/4 v0, 0x0

    :goto_3
    return v0

    :cond_4
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    goto :goto_3
.end method

.method private static draggedSlide(Ljava/lang/Object;F)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    const/4 v4, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 250
    sget-object v0, Ldev/flexy/controlcenter/LegacyQs;->STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    const/4 v3, -0x1

    invoke-virtual {v0, p0, v3}, Ldev/flexy/controlcenter/Entry$CachedField;->getInt(Ljava/lang/Object;I)I

    move-result v0

    .line 252
    if-ne v0, v4, :cond_25

    move v0, v1

    .line 263
    :cond_e
    :goto_e
    sget-boolean v3, Ldev/flexy/controlcenter/LegacyQs;->fallbackLogged:Z

    if-nez v3, :cond_21

    cmpl-float v2, v0, v2

    if-lez v2, :cond_21

    cmpg-float v1, v0, v1

    if-gez v1, :cond_21

    .line 264
    sput-boolean v4, Ldev/flexy/controlcenter/LegacyQs;->fallbackLogged:Z

    .line 265
    const-string v1, "slide: One UI skipped setSlideFraction (a pinned heads-up notification?): the fraction from SecPanelSplitHelper\'s drag"

    invoke-static {v1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 268
    :cond_21
    invoke-static {v0, v4}, Ldev/flexy/controlcenter/ControlCenter;->onSlide(FZ)V

    .line 269
    :cond_24
    return-void

    .line 254
    :cond_25
    if-nez v0, :cond_29

    move v0, v2

    .line 255
    goto :goto_e

    .line 256
    :cond_29
    const/4 v3, 0x2

    if-ne v0, v3, :cond_24

    .line 257
    sget-object v0, Ldev/flexy/controlcenter/LegacyQs;->STATE_ON_DOWN:Ldev/flexy/controlcenter/Entry$CachedField;

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3}, Ldev/flexy/controlcenter/Entry$CachedField;->getInt(Ljava/lang/Object;I)I

    move-result v3

    .line 258
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 259
    if-ne v3, v4, :cond_e

    sub-float v0, v1, v0

    goto :goto_e
.end method

.method private static ensure(Landroid/view/ViewGroup;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 134
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->root()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_9

    .line 139
    :cond_8
    :goto_8
    return v0

    .line 135
    :cond_9
    sget-object v2, Ldev/flexy/controlcenter/LegacyQs;->refused:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_13

    move v0, v1

    goto :goto_8

    .line 136
    :cond_13
    invoke-static {p0}, Ldev/flexy/controlcenter/ControlCenter;->install(Landroid/view/ViewGroup;)V

    .line 137
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->root()Landroid/view/View;

    move-result-object v2

    if-eq v2, p0, :cond_8

    .line 138
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/LegacyQs;->refused:Ljava/lang/ref/WeakReference;

    move v0, v1

    .line 139
    goto :goto_8
.end method

.method private static fromFragment(Ljava/lang/Object;)V
    .registers 6

    .prologue
    .line 113
    instance-of v0, p0, Landroid/app/Fragment;

    if-nez v0, :cond_5

    .line 120
    :cond_4
    :goto_4
    return-void

    .line 114
    :cond_5
    check-cast p0, Landroid/app/Fragment;

    invoke-virtual {p0}, Landroid/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    .line 115
    if-eqz v0, :cond_4

    .line 116
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "expanded_qs_scroll_view"

    const-string v3, "id"

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 117
    if-eqz v1, :cond_4

    .line 118
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 119
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->ensure(Landroid/view/ViewGroup;)Z

    goto :goto_4
.end method

.method static hookSlide(Ljava/lang/ClassLoader;)I
    .registers 10

    .prologue
    const/4 v2, 0x0

    .line 164
    :try_start_1
    const-string v0, "com.android.systemui.qs.animator.PanelTransitionAnimator"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    .line 165
    const/4 v0, 0x0

    .line 166
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v6, v5

    move v3, v2

    :goto_f
    if-ge v3, v6, :cond_37

    aget-object v1, v5, v3

    .line 167
    const-string v7, "slide"

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_23

    .line 166
    :goto_1f
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_f

    .line 168
    :cond_23
    if-eqz v0, :cond_35

    new-instance v0, Ljava/lang/NoSuchMethodException;

    const-string v1, "slide x2"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2d} :catch_2d

    .line 191
    :catch_2d
    move-exception v0

    .line 192
    const-string v1, "slide: no PanelTransitionAnimator.slide either"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v2

    .line 193
    :cond_34
    :goto_34
    return v0

    :cond_35
    move-object v0, v1

    .line 169
    goto :goto_1f

    .line 171
    :cond_37
    if-nez v0, :cond_41

    :try_start_39
    new-instance v0, Ljava/lang/NoSuchMethodException;

    const-string v1, "no slide"

    invoke-direct {v0, v1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_41
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 173
    array-length v1, v0

    const/4 v3, 0x4

    if-ne v1, v3, :cond_67

    const/4 v1, 0x0

    aget-object v1, v0, v1

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v1, v3, :cond_67

    const/4 v1, 0x1

    aget-object v1, v0, v1

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v1, v3, :cond_67

    const/4 v1, 0x2

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/Class;->isEnum()Z

    move-result v1

    if-eqz v1, :cond_67

    const/4 v1, 0x3

    aget-object v1, v0, v1

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v1, v3, :cond_84

    .line 175
    :cond_67
    new-instance v1, Ljava/lang/NoSuchMethodException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "slide"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 177
    :cond_84
    const-string v0, "slide"

    const-string v1, "legacy slide"

    invoke-static {}, Ldev/flexy/controlcenter/LegacyQs$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    .line 178
    invoke-static {v1, v3}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    .line 177
    invoke-static {v4, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->count(Ljava/util/Set;)I

    move-result v0

    .line 186
    if-lez v0, :cond_34

    .line 187
    const-string v1, "slide: One UI 8.0 path (no SecQSPanelComposeAdapter.setSlideFraction): PanelTransitionAnimator.slide\'s fraction"

    invoke-static {v1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_9f
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_9f} :catch_2d

    goto :goto_34
.end method

.method static hookSlideFallback(Ljava/lang/ClassLoader;)I
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 215
    :try_start_1
    const-string v0, "com.android.systemui.shade.SecPanelSplitHelper"

    const/4 v2, 0x0

    invoke-static {v0, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 216
    const-string v2, "setDraggedFraction"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 217
    const-string v2, "setDraggedFraction"

    new-instance v3, Ldev/flexy/controlcenter/LegacyQs$1;

    invoke-direct {v3}, Ldev/flexy/controlcenter/LegacyQs$1;-><init>()V

    invoke-static {v0, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->count(Ljava/util/Set;)I

    move-result v0

    .line 237
    if-lez v0, :cond_2b

    .line 238
    const-string v2, "slide: SecPanelSplitHelper.setDraggedFraction backs the adapter\'s fraction"

    invoke-static {v2}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2b} :catch_2c

    .line 244
    :cond_2b
    :goto_2b
    return v0

    .line 242
    :catch_2c
    move-exception v0

    .line 243
    const-string v2, "slide: no SecPanelSplitHelper.setDraggedFraction (the adapter\'s only)"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 244
    goto :goto_2b
.end method

.method static installHooks(Ljava/lang/ClassLoader;)I
    .registers 6

    .prologue
    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 71
    :try_start_2
    const-string v2, "com.android.systemui.shade.SecPanelSplitHelper"

    const/4 v3, 0x0

    invoke-static {v2, v3, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 72
    const-string v3, "qsScrollView"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 73
    const-class v4, Landroid/view/View;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_18} :catch_65

    move-result v3

    if-nez v3, :cond_1c

    .line 108
    :goto_1b
    return v0

    .line 77
    :cond_1c
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    .line 81
    :try_start_1f
    const-string v0, "updateTransitionVisibility"

    const-string v3, "legacy qs transition"

    invoke-static {}, Ldev/flexy/controlcenter/LegacyQs$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v4

    .line 82
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v3

    .line 81
    invoke-static {v2, v0, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->count(Ljava/util/Set;)I
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_32} :catch_56

    move-result v0

    add-int/2addr v0, v1

    .line 97
    :goto_34
    :try_start_34
    const-string v1, "com.android.systemui.shade.QuickSettingsControllerImpl$QsFragmentListener"

    const/4 v2, 0x0

    invoke-static {v1, v2, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 98
    const-string v2, "onFragmentViewCreated"

    const-string v3, "legacy qs fragment"

    invoke-static {}, Ldev/flexy/controlcenter/LegacyQs$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v4

    .line 99
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v3

    .line 98
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/LegacyQs;->count(Ljava/util/Set;)I
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_4e} :catch_5e

    move-result v1

    add-int/2addr v0, v1

    .line 105
    :goto_50
    const-string v1, "quick settings: One UI 8.0 path (no SecQSPanelCompose.attachComposeView): the Control Center goes on SecPanelSplitHelper.qsScrollView (#expanded_qs_scroll_view), One UI\'s legacy panel stays laid out under it, not drawn"

    invoke-static {v1}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_1b

    .line 91
    :catch_56
    move-exception v0

    .line 92
    const-string v2, "legacy qs: transition hook"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_34

    .line 102
    :catch_5e
    move-exception v1

    .line 103
    const-string v2, "legacy qs: fragment hook"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_50

    .line 74
    :catch_65
    move-exception v1

    goto :goto_1b
.end method

.method static synthetic lambda$hookSlide$2(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 179
    .line 181
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/LegacyQs;->onSlide(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 185
    return-void

    .line 183
    :catchall_8
    move-exception v0

    .line 184
    throw v0
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 83
    .line 85
    :try_start_0
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->root(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_b

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->onRootVisibility(Landroid/view/View;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 90
    :cond_b
    return-void

    .line 88
    :catchall_c
    move-exception v0

    .line 89
    throw v0
.end method

.method static synthetic lambda$installHooks$1(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 100
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_d

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->fromFragment(Ljava/lang/Object;)V

    .line 101
    :cond_d
    return-void
.end method

.method private static onSlide(Ljava/lang/Object;[Ljava/lang/Object;)V
    .registers 9

    .prologue
    const/4 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 273
    if-eqz p1, :cond_18

    array-length v0, p1

    const/4 v1, 0x3

    if-lt v0, v1, :cond_18

    aget-object v0, p1, v4

    instance-of v0, v0, Ljava/lang/Float;

    if-eqz v0, :cond_18

    aget-object v0, p1, v5

    instance-of v0, v0, Ljava/lang/Float;

    if-nez v0, :cond_19

    .line 295
    :cond_18
    :goto_18
    return-void

    .line 277
    :cond_19
    aget-object v0, p1, v5

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_18

    .line 278
    aget-object v0, p1, v4

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 279
    sget-object v0, Ldev/flexy/controlcenter/LegacyQs;->TRANSITION_STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    const/4 v4, -0x1

    invoke-virtual {v0, p0, v4}, Ldev/flexy/controlcenter/Entry$CachedField;->getInt(Ljava/lang/Object;I)I

    move-result v0

    .line 281
    if-ne v0, v5, :cond_3b

    move v0, v3

    .line 294
    :goto_37
    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->onSlide(F)V

    goto :goto_18

    .line 283
    :cond_3b
    if-ne v0, v6, :cond_74

    .line 284
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->reversed()Z

    move-result v4

    .line 285
    aget-object v0, p1, v6

    instance-of v0, v0, Ljava/lang/Enum;

    if-eqz v0, :cond_66

    aget-object v0, p1, v6

    check-cast v0, Ljava/lang/Enum;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    .line 286
    :goto_4f
    const-string v5, "LEFT"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 287
    const-string v6, "RIGHT"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 288
    if-nez v4, :cond_5f

    if-nez v5, :cond_63

    :cond_5f
    if-eqz v4, :cond_68

    if-eqz v0, :cond_68

    :cond_63
    sub-float v0, v3, v1

    goto :goto_37

    .line 285
    :cond_66
    const/4 v0, 0x0

    goto :goto_4f

    .line 289
    :cond_68
    if-nez v4, :cond_6c

    if-nez v0, :cond_70

    :cond_6c
    if-eqz v4, :cond_72

    if-eqz v5, :cond_72

    :cond_70
    move v0, v1

    goto :goto_37

    :cond_72
    move v0, v2

    .line 290
    goto :goto_37

    :cond_74
    move v0, v2

    .line 292
    goto :goto_37
.end method

.method static root(Ljava/lang/Object;)Landroid/view/View;
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 127
    sget-object v0, Ldev/flexy/controlcenter/LegacyQs;->QS_SCROLL:Ldev/flexy/controlcenter/Entry$CachedField;

    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Entry$CachedField;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 128
    instance-of v0, v1, Landroid/view/ViewGroup;

    if-nez v0, :cond_c

    .line 129
    :goto_b
    return-object v2

    :cond_c
    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Ldev/flexy/controlcenter/LegacyQs;->ensure(Landroid/view/ViewGroup;)Z

    move-result v0

    if-eqz v0, :cond_19

    check-cast v1, Landroid/view/View;

    :goto_17
    move-object v2, v1

    goto :goto_b

    :cond_19
    move-object v1, v2

    goto :goto_17
.end method

.method static sync(Ljava/lang/Object;)V
    .registers 4

    .prologue
    .line 147
    invoke-static {p0}, Ldev/flexy/controlcenter/LegacyQs;->root(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 148
    if-nez v0, :cond_7

    .line 151
    :cond_6
    :goto_6
    return-void

    .line 149
    :cond_7
    sget-object v1, Ldev/flexy/controlcenter/LegacyQs;->STATE:Ldev/flexy/controlcenter/Entry$CachedField;

    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    invoke-virtual {v1, p0, v2}, Ldev/flexy/controlcenter/Entry$CachedField;->getInt(Ljava/lang/Object;I)I

    move-result v1

    .line 150
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-eq v1, v2, :cond_6

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/ControlCenter;->onSplitState(Landroid/view/View;I)V

    goto :goto_6
.end method
