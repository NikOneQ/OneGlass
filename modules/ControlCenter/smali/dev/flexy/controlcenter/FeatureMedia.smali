.class final Ldev/flexy/controlcenter/FeatureMedia;
.super Ljava/lang/Object;
.source "FeatureMedia.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/FeatureMedia$T;
    }
.end annotation


# static fields
.field static final AIRPODS:Ljava/lang/String; = "media.airpods"

.field static final AIRPODS_3:Ljava/lang/String; = "media.airpods.gen3"

.field static final AIRPODS_MAX:Ljava/lang/String; = "media.airpodsmax"

.field static final AIRPODS_PRO:Ljava/lang/String; = "media.airpodspro"

.field private static final ANCHOR:Landroid/graphics/RectF;

.field static final BEATS_BUDS:Ljava/lang/String; = "media.beats.studiobuds"

.field static final BEATS_HEADPHONES:Ljava/lang/String; = "media.beats.headphones"

.field private static final DETAIL:Ljava/lang/String; = "com.android.systemui.qs.tiles.detail.MediaOutputDetailAdapter"

.field private static final DIALOG_ACTION:Ljava/lang/String; = "com.android.systemui.action.LAUNCH_MEDIA_OUTPUT_DIALOG"

.field static final EARBUDS:Ljava/lang/String; = "media.earbuds"

.field private static final FROM_NOW_BAR:I = 0x3c

.field private static final LOGGED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final OPEN_ACTION:Ljava/lang/String; = "com.android.systemui.action.OPEN_MEDIA_OUTPUT"

.field static final OTHER_GLYPH:Ljava/lang/String; = "media.speakers.tv"

.field private static final SCENE:Ljava/lang/String; = "com.android.systemui.samsung.quicksetting.ui.details.MediaOutputScene"

.field static final SPEAKER_MIN:Ljava/lang/String; = "media.speaker.min"

.field private static final SYSTEM_DIALOG_ACTION:Ljava/lang/String; = "com.android.systemui.action.LAUNCH_SYSTEM_MEDIA_OUTPUT_DIALOG"

.field private static volatile detail:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile scene:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 162
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FeatureMedia;->LOGGED:Ljava/util/Set;

    .line 164
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/FeatureMedia;->ANCHOR:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    return-void
.end method

.method private static aospDialog(Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 436
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    if-eqz p0, :cond_1f

    const-string v0, "com.android.systemui.action.LAUNCH_MEDIA_OUTPUT_DIALOG"

    :goto_6
    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "com.android.systemui"

    .line 437
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 438
    if-eqz p0, :cond_16

    const-string v1, "package_name"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 439
    :cond_16
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 441
    const/4 v0, 0x1

    .line 444
    :goto_1e
    return v0

    .line 436
    :cond_1f
    const-string v0, "com.android.systemui.action.LAUNCH_SYSTEM_MEDIA_OUTPUT_DIALOG"
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_21} :catch_22

    goto :goto_6

    .line 442
    :catch_22
    move-exception v0

    .line 443
    const-string v1, "media output dialog"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 444
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method static budsGlyph(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 457
    if-nez p0, :cond_4

    .line 472
    :cond_3
    :goto_3
    return-object v0

    .line 458
    :cond_4
    const-string v1, "airpods"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 459
    const-string v0, "max"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "media.airpodsmax"

    goto :goto_3

    .line 460
    :cond_17
    const-string v0, "pro"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, "media.airpodspro"

    goto :goto_3

    .line 461
    :cond_22
    const-string v0, "3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_35

    :cond_32
    const-string v0, "media.airpods.gen3"

    goto :goto_3

    .line 462
    :cond_35
    const-string v0, "media.airpods"

    goto :goto_3

    .line 464
    :cond_38
    const-string v1, "beats"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5e

    .line 465
    const-string v0, "bud"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_58

    const-string v0, "fit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_58

    const-string v0, "powerbeats"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 466
    :cond_58
    const-string v0, "media.beats.studiobuds"

    goto :goto_3

    :cond_5b
    const-string v0, "media.beats.headphones"

    goto :goto_3

    .line 468
    :cond_5e
    const-string v1, "buds"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7e

    const-string v1, "pods"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7e

    const-string v1, "earbud"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7e

    const-string v1, "earphone"

    .line 469
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 470
    :cond_7e
    const-string v0, "media.airpodspro"

    goto :goto_3
.end method

.method private static catchOwner(Ljava/lang/ClassLoader;Ljava/lang/String;Z)V
    .registers 6

    .prologue
    .line 178
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 179
    const-string v1, "media output owner"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/FeatureMedia$$Lambda$1;->lambdaFactory$(ZLjava/lang/String;)Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_12
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_12} :catch_13
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_12} :catch_3b

    .line 195
    :goto_12
    return-void

    .line 187
    :catch_13
    move-exception v1

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "media: no "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p2, :cond_36

    const-string v0, " (One UI 8.0), the detail adapter\'s output window instead"

    .line 191
    :goto_27
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_39

    const/4 v0, 0x0

    .line 190
    :goto_32
    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 191
    :cond_36
    const-string v0, ""

    goto :goto_27

    :cond_39
    move-object v0, v1

    goto :goto_32

    .line 192
    :catch_3b
    move-exception v0

    .line 193
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "media: no "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 3

    .prologue
    .line 172
    const-string v0, "com.android.systemui.samsung.quicksetting.ui.details.MediaOutputScene"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/FeatureMedia;->catchOwner(Ljava/lang/ClassLoader;Ljava/lang/String;Z)V

    .line 173
    const-string v0, "com.android.systemui.qs.tiles.detail.MediaOutputDetailAdapter"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/FeatureMedia;->catchOwner(Ljava/lang/ClassLoader;Ljava/lang/String;Z)V

    .line 174
    return-void
.end method

.method static synthetic lambda$catchOwner$0(ZLjava/lang/String;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 180
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p2, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 181
    if-eqz p0, :cond_c

    sput-object v0, Ldev/flexy/controlcenter/FeatureMedia;->scene:Ljava/lang/ref/WeakReference;

    .line 186
    :goto_b
    return-void

    .line 182
    :cond_c
    sput-object v0, Ldev/flexy/controlcenter/FeatureMedia;->detail:Ljava/lang/ref/WeakReference;

    goto :goto_b
.end method

.method static synthetic lambda$openOutput$5(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 343
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia;->scene:Ljava/lang/ref/WeakReference;

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FeatureMedia;->showWindow(Landroid/content/Intent;Ljava/lang/ref/WeakReference;)Z

    move-result v0

    if-nez v0, :cond_10

    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia;->detail:Ljava/lang/ref/WeakReference;

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FeatureMedia;->showWindow(Landroid/content/Intent;Ljava/lang/ref/WeakReference;)Z

    move-result v0

    if-eqz v0, :cond_1f

    :cond_10
    const/4 v0, 0x1

    .line 344
    :goto_11
    if-nez v0, :cond_17

    invoke-static {p1}, Ldev/flexy/controlcenter/FeatureMedia;->aospDialog(Ljava/lang/String;)Z

    move-result v0

    .line 345
    :cond_17
    if-nez v0, :cond_1e

    const-string v0, "android.settings.SOUND_SETTINGS"

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->settings(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1e} :catch_21

    .line 349
    :cond_1e
    :goto_1e
    return-void

    .line 343
    :cond_1f
    const/4 v0, 0x0

    goto :goto_11

    .line 346
    :catch_21
    move-exception v0

    .line 347
    const-string v1, "media output: show"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1e
.end method

.method static synthetic lambda$register$1()Ljava/lang/String;
    .registers 1

    .prologue
    .line 201
    sget-object v0, Ldev/flexy/controlcenter/Text;->NOW_PLAYING:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic lambda$register$2(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 2

    .prologue
    .line 204
    new-instance v0, Ldev/flexy/controlcenter/MediaModule;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/MediaModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;)V

    return-object v0
.end method

.method static synthetic lambda$showMore$3()V
    .registers 0

    .prologue
    .line 296
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia;->openApp()V

    return-void
.end method

.method static synthetic lambda$showMore$4()V
    .registers 0

    .prologue
    .line 299
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia;->openOutput()V

    return-void
.end method

.method static logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 523
    sget-object v1, Ldev/flexy/controlcenter/FeatureMedia;->LOGGED:Ljava/util/Set;

    monitor-enter v1

    .line 524
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 528
    :goto_c
    return-void

    .line 525
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_14

    .line 526
    if-eqz p1, :cond_17

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 525
    :catchall_14
    move-exception v0

    :try_start_15
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v0

    .line 527
    :cond_17
    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto :goto_c
.end method

.method private static varargs method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class",
            "<*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .prologue
    .line 417
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 418
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_8
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_8} :catch_1a

    .line 425
    :goto_8
    return-object v0

    .line 426
    :catch_9
    move-exception v0

    .line 421
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    :goto_e
    if-eqz p0, :cond_19

    .line 423
    :try_start_10
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 424
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_18
    .catch Ljava/lang/NoSuchMethodException; {:try_start_10 .. :try_end_18} :catch_9

    goto :goto_8

    .line 429
    :cond_19
    throw v1

    .line 420
    :catch_1a
    move-exception v0

    move-object v1, v0

    goto :goto_e
.end method

.method static onLongPress(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 250
    invoke-static {p1}, Ldev/flexy/controlcenter/FeatureMedia;->page(Ldev/flexy/controlcenter/Module;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/MediaExpanded;->show(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    .line 251
    :cond_9
    return-void
.end method

.method static onTap(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 221
    if-nez p2, :cond_c

    .line 222
    invoke-static {p1}, Ldev/flexy/controlcenter/FeatureMedia;->page(Ldev/flexy/controlcenter/Module;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/MediaExpanded;->show(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    .line 247
    :cond_b
    :goto_b
    return-void

    .line 225
    :cond_c
    const/4 v0, -0x1

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_98

    :cond_14
    :goto_14
    packed-switch v0, :pswitch_data_ae

    goto :goto_b

    .line 228
    :pswitch_18
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_54

    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia;->openApp()V

    goto :goto_b

    .line 225
    :sswitch_22
    const-string v1, "artwork"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x0

    goto :goto_14

    :sswitch_2c
    const-string v1, "title"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x1

    goto :goto_14

    :sswitch_36
    const-string v1, "output"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x2

    goto :goto_14

    :sswitch_40
    const-string v1, "other"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x3

    goto :goto_14

    :sswitch_4a
    const-string v1, "more"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v0, 0x4

    goto :goto_14

    .line 229
    :cond_54
    invoke-static {p1}, Ldev/flexy/controlcenter/FeatureMedia;->page(Ldev/flexy/controlcenter/Module;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/MediaExpanded;->show(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    goto :goto_b

    .line 233
    :pswitch_5e
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia;->openOutput()V

    goto :goto_b

    .line 238
    :pswitch_62
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    if-eqz v0, :cond_89

    instance-of v0, p1, Ldev/flexy/controlcenter/MediaModule;

    if-eqz v0, :cond_89

    move-object v0, p1

    .line 239
    check-cast v0, Ldev/flexy/controlcenter/MediaModule;

    sget-object v1, Ldev/flexy/controlcenter/FeatureMedia;->ANCHOR:Landroid/graphics/RectF;

    invoke-virtual {v0, p0, v1}, Ldev/flexy/controlcenter/MediaModule;->moreAnchor(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v0

    .line 240
    :goto_75
    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_8c

    new-instance v1, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Menu;-><init>()V

    sget-object v2, Ldev/flexy/controlcenter/FeatureMedia;->ANCHOR:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v0}, Ldev/flexy/controlcenter/Menu;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    :goto_85
    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FeatureMedia;->showMore(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Menu;)V

    goto :goto_b

    .line 239
    :cond_89
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_75

    .line 241
    :cond_8c
    new-instance v0, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Menu;-><init>()V

    const-string v1, "more"

    invoke-virtual {v0, p0, p1, v1}, Ldev/flexy/controlcenter/Menu;->fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/Menu;

    move-result-object v0

    goto :goto_85

    .line 225
    :sswitch_data_98
    .sparse-switch
        -0x3beee6ff -> :sswitch_36
        -0x2ba0a80c -> :sswitch_22
        0x333b55 -> :sswitch_4a
        0x6527f10 -> :sswitch_40
        0x6942258 -> :sswitch_2c
    .end sparse-switch

    :pswitch_data_ae
    .packed-switch 0x0
        :pswitch_18
        :pswitch_18
        :pswitch_5e
        :pswitch_5e
        :pswitch_62
    .end packed-switch
.end method

.method static openApp()V
    .registers 8

    .prologue
    .line 267
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v0

    .line 268
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object v1

    .line 269
    if-eqz v0, :cond_c

    if-nez v1, :cond_d

    .line 284
    :cond_c
    :goto_c
    return-void

    .line 270
    :cond_d
    sget-object v2, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 271
    if-eqz v2, :cond_39

    .line 273
    :try_start_11
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v0

    .line 274
    if-eqz v0, :cond_39

    .line 275
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "postStartActivityDismissingKeyguard"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    const-class v7, Landroid/app/PendingIntent;

    aput-object v7, v5, v6

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/FeatureMedia;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 276
    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_32} :catch_33

    goto :goto_c

    .line 279
    :catch_33
    move-exception v0

    .line 280
    const-string v2, "media: session activity"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 283
    :cond_39
    invoke-static {v1}, Ldev/flexy/controlcenter/Launch;->open(Ljava/lang/String;)V

    goto :goto_c
.end method

.method static openOutput()V
    .registers 1

    .prologue
    .line 318
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FeatureMedia;->openOutput(Ljava/lang/String;)V

    .line 319
    return-void
.end method

.method static openOutput(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 323
    if-eqz p0, :cond_57

    .line 325
    :goto_2
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    .line 327
    :try_start_6
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/app/KeyguardManager;

    .line 328
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 329
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_17} :catch_5e

    move-result v0

    if-eqz v0, :cond_5c

    const/4 v0, 0x1

    :goto_1b
    or-int/2addr v0, v1

    .line 333
    :goto_1c
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.systemui.action.OPEN_MEDIA_OUTPUT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.android.systemui"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extra_cp_package"

    .line 334
    if-eqz p0, :cond_66

    move-object v1, p0

    :goto_2e
    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.extra.PACKAGE_NAME"

    .line 335
    invoke-virtual {v1, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "extra_from"

    const/16 v3, 0x3c

    .line 336
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "extra_isOccluded"

    .line 337
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 340
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 341
    invoke-static {v0, p0}, Ldev/flexy/controlcenter/FeatureMedia$$Lambda$6;->lambdaFactory$(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v0

    .line 350
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 351
    if-eqz v1, :cond_69

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 353
    :goto_56
    return-void

    .line 323
    :cond_57
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 329
    :cond_5c
    const/4 v0, 0x0

    goto :goto_1b

    .line 330
    :catch_5e
    move-exception v0

    .line 331
    const-string v2, "media output: keyguard"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_1c

    .line 334
    :cond_66
    const-string v1, ""

    goto :goto_2e

    .line 352
    :cond_69
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_56
.end method

.method static outputGlyph()Ljava/lang/String;
    .registers 1

    .prologue
    .line 213
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->glyph()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static outputName()Ljava/lang/String;
    .registers 1

    .prologue
    .line 217
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static page(Ldev/flexy/controlcenter/Module;)Z
    .registers 3

    .prologue
    .line 255
    if-eqz p0, :cond_9

    iget v0, p0, Ldev/flexy/controlcenter/Module;->h:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_9

    const/4 v0, 0x1

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method static register()V
    .registers 7

    .prologue
    .line 198
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia;->registerGlyphs()V

    .line 199
    const-string v0, "nowplaying"

    invoke-static {v0}, Ldev/flexy/controlcenter/Modules;->info(Ljava/lang/String;)Ldev/flexy/controlcenter/Modules$Info;

    move-result-object v0

    .line 200
    if-nez v0, :cond_1e

    .line 201
    new-instance v0, Ldev/flexy/controlcenter/Modules$Info;

    const-string v1, "nowplaying"

    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Str;

    move-result-object v2

    const-string v3, "music.notes"

    sget-object v4, Ldev/flexy/controlcenter/Modules;->MEDIA:[[I

    const-string v5, "\u041c\u0435\u0434\u0438\u0430"

    const-string v6, "music.notes"

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/Modules$Info;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Str;Ljava/lang/String;[[ILjava/lang/String;Ljava/lang/String;)V

    .line 204
    :cond_1e
    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Factory;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Modules;->register(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Factory;)V

    .line 206
    :try_start_25
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/MediaRoute;->install(Landroid/content/Context;)V
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_2c} :catch_2d

    .line 210
    :goto_2c
    return-void

    .line 207
    :catch_2d
    move-exception v0

    .line 208
    const-string v1, "media route install"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2c
.end method

.method private static registerGlyphs()V
    .registers 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 479
    const-string v0, "media.airpods"

    const-string v1, "media.earbuds"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const-string v0, "media.airpods.gen3"

    const-string v1, "media.earbuds"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    const-string v0, "media.airpodspro"

    const-string v1, "media.earbuds"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    const-string v0, "media.beats.studiobuds"

    const-string v1, "media.earbuds"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    const-string v0, "media.airpodsmax"

    const-string v1, "headphones"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    const-string v0, "media.beats.headphones"

    const-string v1, "headphones"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    const-string v0, "media.airpods"

    const-string v1, "airpods"

    const v2, 0x1007e5

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 486
    const-string v0, "media.airpods.gen3"

    const-string v1, "airpods.gen3"

    const v2, 0x101121

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 487
    const-string v0, "media.airpodspro"

    const-string v1, "airpodspro"

    const v2, 0x100ab7

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 488
    const-string v0, "media.airpodsmax"

    const-string v1, "airpodsmax"

    const v2, 0x100eb9

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 489
    const-string v0, "media.beats.studiobuds"

    const-string v1, "beats.studiobuds"

    const v2, 0x100fa2

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 490
    const-string v0, "media.beats.headphones"

    const-string v1, "beats.headphones"

    const v2, 0x100ead

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 491
    const-string v0, "media.earbuds"

    const-string v1, "earbuds"

    const v2, 0x100e38

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 492
    const-string v0, "media.speaker.min"

    const-string v1, "speaker"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/GlyphData;->alias(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    const-string v0, "media.speaker.min"

    const-string v1, "speaker.fill"

    const v2, 0x1002a1

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V

    .line 498
    const-string v0, "media.earbuds"

    const-string v1, "M7.4 4.9A3.6 3.6 0 0 1 7.4 12.1A3.6 3.6 0 0 1 7.4 4.9ZM8.6 8.5A1.2 1.2 0 0 1 9.8 9.7V18.3A1.2 1.2 0 0 1 7.4 18.3V9.7A1.2 1.2 0 0 1 8.6 8.5ZM16.6 4.9A3.6 3.6 0 0 1 16.6 12.1A3.6 3.6 0 0 1 16.6 4.9ZM15.4 8.5A1.2 1.2 0 0 1 16.6 9.7V18.3A1.2 1.2 0 0 1 14.2 18.3V9.7A1.2 1.2 0 0 1 15.4 8.5Z"

    invoke-static {v0, v4, v1, v5, v3}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 508
    const-string v0, "media.speakers.tv"

    const-string v1, "M3 4H14A2 2 0 0 1 16 6V12.5A2 2 0 0 1 14 14.5H3A2 2 0 0 1 1 12.5V6A2 2 0 0 1 3 4ZM6.3 16H10.7A0.8 0.8 0 0 1 10.7 17.6H6.3A0.8 0.8 0 0 1 6.3 16ZM19.3 6.5H21.2A1.8 1.8 0 0 1 23 8.3V18.2A1.8 1.8 0 0 1 21.2 20H19.3A1.8 1.8 0 0 1 17.5 18.2V8.3A1.8 1.8 0 0 1 19.3 6.5ZM20.25 13.7A1.9 1.9 0 0 0 20.25 17.5A1.9 1.9 0 0 0 20.25 13.7ZM20.25 9.3A0.9 0.9 0 0 0 20.25 11.1A0.9 0.9 0 0 0 20.25 9.3Z"

    invoke-static {v0, v4, v1, v5, v3}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 517
    return-void
.end method

.method static showMore(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Menu;)V
    .registers 7

    .prologue
    const/high16 v4, 0x43730000    # 243.0f

    .line 292
    invoke-static {}, Ldev/flexy/controlcenter/Media;->packageName()Ljava/lang/String;

    move-result-object v1

    .line 293
    const/4 v0, 0x0

    .line 294
    if-eqz v1, :cond_1e

    .line 295
    invoke-static {v1}, Ldev/flexy/controlcenter/MediaRoute;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/FeatureMedia$T;->open(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 296
    const-string v1, "music.notes"

    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia$$Lambda$4;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {p1, v1, v0, v2}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    .line 297
    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FeatureMedia;->textPt(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)F

    move-result v0

    .line 299
    :cond_1e
    invoke-static {}, Ldev/flexy/controlcenter/NowPlayingModule;->outputGlyph()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/FeatureMedia$T;->MEDIA_OUTPUT:Ljava/lang/String;

    invoke-static {}, Ldev/flexy/controlcenter/FeatureMedia$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {p1, v1, v2, v3}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    .line 300
    sget-object v1, Ldev/flexy/controlcenter/FeatureMedia$T;->MEDIA_OUTPUT:Ljava/lang/String;

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/FeatureMedia;->textPt(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 302
    const v1, 0x427acccd    # 62.7f

    add-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    add-float/2addr v0, v1

    .line 303
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    div-float/2addr v1, v2

    const/high16 v2, 0x42000000    # 32.0f

    sub-float/2addr v1, v2

    .line 304
    cmpl-float v2, v0, v4

    if-lez v2, :cond_5b

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/Menu;->width(F)Ldev/flexy/controlcenter/Menu;

    .line 305
    :cond_5b
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;

    .line 306
    return-void
.end method

.method private static showProvided(Landroid/content/Intent;Ljava/lang/Object;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 400
    const-string v2, "mediaOutputWindowProvider"

    invoke-static {p1, v2}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 401
    if-nez v2, :cond_b

    .line 407
    :cond_a
    :goto_a
    return v0

    .line 402
    :cond_b
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "get"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/FeatureMedia;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 403
    if-eqz v2, :cond_a

    .line 404
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "show"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v6, Landroid/content/Intent;

    aput-object v6, v5, v0

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/FeatureMedia;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    aput-object p0, v4, v0

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    const-string v0, "media output: One UI 8.0 path, MediaOutputDetailAdapter.mediaOutputWindowProvider\'s window"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 407
    goto :goto_a
.end method

.method private static showWindow(Landroid/content/Intent;Ljava/lang/ref/WeakReference;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 357
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 358
    :cond_9
    if-nez v0, :cond_d

    move v0, v1

    .line 390
    :goto_c
    return v0

    .line 360
    :cond_d
    :try_start_d
    const-string v3, "mediaOutputWindowFactory"

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 361
    if-nez v3, :cond_3e

    .line 364
    invoke-static {p0, v0}, Ldev/flexy/controlcenter/FeatureMedia;->showProvided(Landroid/content/Intent;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    move v0, v2

    goto :goto_c

    .line 365
    :cond_1d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "media output: no factory in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 366
    goto :goto_c

    .line 368
    :cond_3e
    const-string v4, "context"

    invoke-static {v0, v4}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 369
    instance-of v4, v0, Landroid/content/Context;

    if-eqz v4, :cond_8f

    check-cast v0, Landroid/content/Context;
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_4a} :catch_a7

    .line 373
    :goto_4a
    :try_start_4a
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "create"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/content/Context;

    aput-object v8, v6, v7

    invoke-static {v4, v5, v6}, Ldev/flexy/controlcenter/FeatureMedia;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    .line 374
    const-string v5, "show"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/content/Intent;

    aput-object v8, v6, v7

    invoke-static {v4, v5, v6}, Ldev/flexy/controlcenter/FeatureMedia;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_6d
    .catch Ljava/lang/Throwable; {:try_start_4a .. :try_end_6d} :catch_94

    move-result-object v4

    .line 383
    :try_start_6e
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "create"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Class;

    const/4 v8, 0x0

    const-class v9, Landroid/content/Context;

    aput-object v9, v7, v8

    invoke-static {v5, v6, v7}, Ldev/flexy/controlcenter/FeatureMedia;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v0, v6, v7

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 384
    if-nez v0, :cond_9b

    move v0, v1

    goto/16 :goto_c

    .line 369
    :cond_8f
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    goto :goto_4a

    .line 375
    :catch_94
    move-exception v3

    .line 379
    invoke-virtual {v0, p0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    move v0, v2

    .line 381
    goto/16 :goto_c

    .line 385
    :cond_9b
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v3, v5

    invoke-virtual {v4, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a4
    .catch Ljava/lang/Throwable; {:try_start_6e .. :try_end_a4} :catch_a7

    move v0, v2

    .line 387
    goto/16 :goto_c

    .line 388
    :catch_a7
    move-exception v0

    .line 389
    const-string v2, "media output window"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    .line 390
    goto/16 :goto_c
.end method

.method private static textPt(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)F
    .registers 5

    .prologue
    .line 310
    const/high16 v0, 0x41880000    # 17.0f

    const/16 v1, 0x190

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method
