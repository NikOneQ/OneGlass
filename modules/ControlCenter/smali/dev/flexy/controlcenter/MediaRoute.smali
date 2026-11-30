.class final Ldev/flexy/controlcenter/MediaRoute;
.super Ljava/lang/Object;
.source "MediaRoute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/MediaRoute$Result;
    }
.end annotation


# static fields
.field private static final CALLBACK:Landroid/media/session/MediaController$Callback;

.field private static final LOCK:Ljava/lang/Object;

.field private static final MEDIA:Landroid/media/AudioAttributes;

.field private static final READ:Ljava/lang/Runnable;

.field private static again:Z

.field private static devicesFor:Ljava/lang/reflect/Method;

.field private static devicesForMissing:Z

.field private static dirty:Z

.field private static glyph:Ljava/lang/String;

.field private static installed:Z

.field private static label:Ljava/lang/String;

.field private static labelPkg:Ljava/lang/String;

.field private static name:Ljava/lang/String;

.field private static queued:Z

.field private static readAt:J

.field private static readFor:Landroid/media/session/MediaController;

.field private static remote:Z

.field private static remoteCur:I

.field private static remoteFixed:Z

.field private static remoteMax:I

.field private static remotePosted:Z

.field private static remoteTarget:Landroid/media/session/MediaController;

.field private static remoteWant:I

.field private static sliderGlyph:Ljava/lang/String;

.field private static swapPosted:Z

.field private static watched:Landroid/media/session/MediaController;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x1

    .line 39
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 40
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->MEDIA:Landroid/media/AudioAttributes;

    .line 43
    const-string v0, "airplay.audio"

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->glyph:Ljava/lang/String;

    .line 49
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->THIS_PHONE:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->name:Ljava/lang/String;

    .line 58
    sput-boolean v1, Ldev/flexy/controlcenter/MediaRoute;->dirty:Z

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    .line 68
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/MediaRoute;->remoteWant:I

    .line 72
    new-instance v0, Ldev/flexy/controlcenter/MediaRoute$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MediaRoute$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->CALLBACK:Landroid/media/session/MediaController$Callback;

    .line 213
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->READ:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    return-void
.end method

.method static synthetic access$000(Landroid/media/session/MediaController$PlaybackInfo;)V
    .registers 1

    .prologue
    .line 38
    invoke-static {p0}, Ldev/flexy/controlcenter/MediaRoute;->setRemote(Landroid/media/session/MediaController$PlaybackInfo;)V

    return-void
.end method

.method private static apply(Ldev/flexy/controlcenter/MediaRoute$Result;)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 489
    .line 490
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->session:Landroid/media/session/MediaController;

    sget-object v3, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    if-ne v2, v3, :cond_1e

    .line 491
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->info:Landroid/media/session/MediaController$PlaybackInfo;

    if-eqz v2, :cond_1e

    .line 492
    sget-boolean v2, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    .line 493
    sget v3, Ldev/flexy/controlcenter/MediaRoute;->remoteCur:I

    .line 494
    iget-object v4, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->info:Landroid/media/session/MediaController$PlaybackInfo;

    invoke-static {v4}, Ldev/flexy/controlcenter/MediaRoute;->setRemote(Landroid/media/session/MediaController$PlaybackInfo;)V

    .line 495
    sget-boolean v4, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    if-ne v2, v4, :cond_1d

    sget v2, Ldev/flexy/controlcenter/MediaRoute;->remoteCur:I

    if-eq v3, v2, :cond_1e

    :cond_1d
    move v0, v1

    .line 498
    :cond_1e
    const/4 v2, 0x0

    .line 500
    :try_start_1f
    iget-object v3, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    iget-boolean v4, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->cast:Z

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/StateGlyphs;->routeGlyph(Ljava/lang/String;Z)Ljava/lang/String;
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_26} :catch_6e

    move-result-object v2

    .line 504
    :goto_27
    iget-object v3, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    sget-object v4, Ldev/flexy/controlcenter/MediaRoute;->glyph:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    iget-object v3, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    sget-object v4, Ldev/flexy/controlcenter/MediaRoute;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    sget-object v3, Ldev/flexy/controlcenter/MediaRoute;->sliderGlyph:Ljava/lang/String;

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/MediaRoute;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4e

    .line 505
    :cond_43
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->glyph:Ljava/lang/String;

    .line 506
    sput-object v2, Ldev/flexy/controlcenter/MediaRoute;->sliderGlyph:Ljava/lang/String;

    .line 507
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->name:Ljava/lang/String;

    move v0, v1

    .line 510
    :cond_4e
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->pkg:Ljava/lang/String;

    if-eqz v1, :cond_68

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->pkg:Ljava/lang/String;

    sget-object v2, Ldev/flexy/controlcenter/MediaRoute;->labelPkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_60

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->label:Ljava/lang/String;

    if-eqz v1, :cond_68

    .line 511
    :cond_60
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->pkg:Ljava/lang/String;

    sput-object v1, Ldev/flexy/controlcenter/MediaRoute;->labelPkg:Ljava/lang/String;

    .line 512
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->label:Ljava/lang/String;

    sput-object v1, Ldev/flexy/controlcenter/MediaRoute;->label:Ljava/lang/String;

    .line 514
    :cond_68
    if-eqz v0, :cond_6d

    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    .line 515
    :cond_6d
    return-void

    .line 501
    :catch_6e
    move-exception v3

    .line 502
    const-string v4, "media route: slider glyph"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_27
.end method

.method private static builtIn(I)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 360
    const/4 v1, 0x2

    if-eq p0, v1, :cond_a

    if-eq p0, v0, :cond_a

    const/16 v1, 0x18

    if-ne p0, v1, :cond_b

    :cond_a
    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method static changed()V
    .registers 1

    .prologue
    .line 146
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->dirty:Z

    .line 147
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->read()V

    .line 148
    :cond_c
    return-void
.end method

.method private static describe(Ldev/flexy/controlcenter/MediaRoute$Result;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 400
    packed-switch p2, :pswitch_data_fe

    .line 482
    :cond_4
    :goto_4
    :pswitch_4
    return-void

    .line 408
    :pswitch_5
    const/4 v1, -0x1

    .line 410
    :try_start_6
    const-class v0, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    .line 411
    if-eqz v0, :cond_63

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 412
    :goto_14
    if-eqz v0, :cond_fb

    if-eqz p3, :cond_fb

    .line 413
    invoke-static {p3}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_fb

    .line 414
    invoke-virtual {v0, p3}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    .line 415
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v2

    .line 416
    if-nez v2, :cond_2c

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    .line 417
    :cond_2c
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v0

    .line 418
    if-eqz v0, :cond_fb

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_35} :catch_65

    move-result v0

    :goto_36
    move v3, v0

    .line 423
    :goto_37
    if-eqz v2, :cond_6d

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6d

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 424
    :goto_47
    if-eqz v1, :cond_6f

    move-object v0, v1

    :goto_4a
    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    .line 425
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 426
    const/16 v2, 0x17

    if-ne p2, v2, :cond_72

    .line 427
    const-string v0, "hearing"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 428
    if-nez v1, :cond_4

    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->HEARING_AIDS:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto :goto_4

    :cond_63
    move-object v0, v2

    .line 411
    goto :goto_14

    .line 420
    :catch_65
    move-exception v0

    .line 421
    const-string v3, "media route: bluetooth device"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v3, v1

    goto :goto_37

    :cond_6d
    move-object v1, p4

    .line 423
    goto :goto_47

    .line 424
    :cond_6f
    sget-object v0, Ldev/flexy/controlcenter/Text;->BLUETOOTH:Ljava/lang/String;

    goto :goto_4a

    .line 429
    :cond_72
    const/16 v1, 0x420

    if-ne v3, v1, :cond_7b

    .line 430
    const-string v0, "car"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    goto :goto_4

    .line 431
    :cond_7b
    const/16 v1, 0x1b

    if-eq p2, v1, :cond_8b

    const/16 v1, 0x414

    if-eq v3, v1, :cond_8b

    const/16 v1, 0x428

    if-eq v3, v1, :cond_8b

    const/16 v1, 0x41c

    if-ne v3, v1, :cond_91

    .line 435
    :cond_8b
    const-string v0, "speaker.device"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    goto/16 :goto_4

    .line 436
    :cond_91
    const/16 v1, 0x43c

    if-eq v3, v1, :cond_99

    const/16 v1, 0x438

    if-ne v3, v1, :cond_9f

    .line 438
    :cond_99
    const-string v0, "tv"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    goto/16 :goto_4

    .line 440
    :cond_9f
    invoke-static {v0}, Ldev/flexy/controlcenter/FeatureMedia;->budsGlyph(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 441
    if-eqz v0, :cond_a9

    :goto_a5
    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    goto/16 :goto_4

    :cond_a9
    const-string v0, "headphones"

    goto :goto_a5

    .line 446
    :pswitch_ac
    const-string v0, "headphones"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 447
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->HEADPHONES:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto/16 :goto_4

    .line 450
    :pswitch_b6
    const-string v0, "headphones"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 451
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->HEADSET:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto/16 :goto_4

    .line 456
    :pswitch_c0
    const-string v0, "headphones"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 457
    if-eqz p4, :cond_ca

    :goto_c6
    iput-object p4, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto/16 :goto_4

    :cond_ca
    sget-object p4, Ldev/flexy/controlcenter/FeatureMedia$T;->USB_AUDIO:Ljava/lang/String;

    goto :goto_c6

    .line 462
    :pswitch_cd
    const-string v0, "tv"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 463
    if-eqz p4, :cond_d7

    :goto_d3
    iput-object p4, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto/16 :goto_4

    :cond_d7
    sget-object p4, Ldev/flexy/controlcenter/FeatureMedia$T;->EXTERNAL:Ljava/lang/String;

    goto :goto_d3

    .line 466
    :pswitch_da
    const-string v0, "speaker.device"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 467
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->DOCK:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto/16 :goto_4

    .line 472
    :pswitch_e4
    const-string v0, "speaker.device"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 473
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->EXTERNAL:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    goto/16 :goto_4

    .line 476
    :pswitch_ee
    const-string v0, "tv"

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 477
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->CAST:Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    .line 478
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/MediaRoute$Result;->cast:Z

    goto/16 :goto_4

    :cond_fb
    move v0, v1

    goto/16 :goto_36

    .line 400
    :pswitch_data_fe
    .packed-switch 0x3
        :pswitch_b6
        :pswitch_ac
        :pswitch_e4
        :pswitch_e4
        :pswitch_5
        :pswitch_5
        :pswitch_cd
        :pswitch_cd
        :pswitch_c0
        :pswitch_c0
        :pswitch_da
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_e4
        :pswitch_4
        :pswitch_4
        :pswitch_c0
        :pswitch_5
        :pswitch_4
        :pswitch_ee
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_cd
        :pswitch_5
    .end packed-switch
.end method

.method static glyph()Ljava/lang/String;
    .registers 1

    .prologue
    .line 532
    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->glyph:Ljava/lang/String;

    return-object v0
.end method

.method static install(Landroid/content/Context;)V
    .registers 7

    .prologue
    .line 89
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->installed:Z

    if-nez v0, :cond_6

    if-nez p0, :cond_7

    .line 142
    :cond_6
    :goto_6
    return-void

    .line 90
    :cond_7
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->installed:Z

    .line 91
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v4

    .line 93
    :try_start_e
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 94
    new-instance v1, Ldev/flexy/controlcenter/MediaRoute$2;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MediaRoute$2;-><init>()V

    invoke-virtual {v0, v1, v4}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1e} :catch_57

    .line 117
    :goto_1e
    :try_start_1e
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 118
    const-string v0, "android.bluetooth.a2dp.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    const-string v0, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 120
    const-string v0, "android.bluetooth.action.LE_AUDIO_ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 121
    const-string v0, "android.bluetooth.hearingaid.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 122
    const-string v0, "android.bluetooth.device.action.ALIAS_CHANGED"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 123
    const-string v0, "android.intent.action.HEADSET_PLUG"

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 124
    new-instance v1, Ldev/flexy/controlcenter/MediaRoute$3;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MediaRoute$3;-><init>()V

    const/4 v3, 0x0

    const/4 v5, 0x2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_4c} :catch_5e

    .line 138
    :goto_4c
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/Controls$Listener;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Controls;->listen(Ldev/flexy/controlcenter/Controls$Listener;)V

    .line 141
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->changed()V

    goto :goto_6

    .line 113
    :catch_57
    move-exception v0

    .line 114
    const-string v1, "media route: device callback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1e

    .line 134
    :catch_5e
    move-exception v0

    .line 135
    const-string v1, "media route: receiver"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4c
.end method

.method static label(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 555
    if-eqz p0, :cond_d

    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->labelPkg:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->label:Ljava/lang/String;

    :goto_c
    return-object v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method static synthetic lambda$install$0()V
    .registers 4

    .prologue
    .line 139
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->dirty:Z

    if-nez v0, :cond_11

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/MediaRoute;->readAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->read()V

    .line 140
    :cond_14
    return-void
.end method

.method static synthetic lambda$setVolume$4()V
    .registers 4

    .prologue
    .line 595
    :cond_0
    :goto_0
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 596
    :try_start_3
    sget v0, Ldev/flexy/controlcenter/MediaRoute;->remoteWant:I

    .line 597
    sget-object v2, Ldev/flexy/controlcenter/MediaRoute;->remoteTarget:Landroid/media/session/MediaController;

    .line 598
    const/4 v3, -0x1

    sput v3, Ldev/flexy/controlcenter/MediaRoute;->remoteWant:I

    .line 599
    if-gez v0, :cond_11

    .line 600
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remotePosted:Z

    .line 601
    monitor-exit v1

    return-void

    .line 603
    :cond_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_20

    .line 605
    if-eqz v2, :cond_0

    const/4 v1, 0x0

    :try_start_15
    invoke-virtual {v2, v0, v1}, Landroid/media/session/MediaController;->setVolumeTo(II)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_18} :catch_19

    goto :goto_0

    .line 606
    :catch_19
    move-exception v0

    .line 607
    const-string v1, "media route: remote volume"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 603
    :catchall_20
    move-exception v0

    :try_start_21
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw v0
.end method

.method static synthetic lambda$static$2(Ldev/flexy/controlcenter/MediaRoute$Result;)V
    .registers 1

    .prologue
    .line 231
    invoke-static {p0}, Ldev/flexy/controlcenter/MediaRoute;->apply(Ldev/flexy/controlcenter/MediaRoute$Result;)V

    return-void
.end method

.method static synthetic lambda$static$3()V
    .registers 4

    .prologue
    .line 216
    :goto_0
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 217
    const/4 v0, 0x0

    :try_start_4
    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->again:Z

    .line 218
    sget-object v2, Ldev/flexy/controlcenter/MediaRoute;->readFor:Landroid/media/session/MediaController;

    .line 219
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_2d

    .line 221
    const/4 v0, 0x0

    .line 222
    if-eqz v2, :cond_10

    .line 224
    :try_start_c
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_f} :catch_30

    move-result-object v0

    .line 229
    :cond_10
    :goto_10
    :try_start_10
    invoke-static {v2, v0}, Ldev/flexy/controlcenter/MediaRoute;->readNow(Landroid/media/session/MediaController;Ljava/lang/String;)Ldev/flexy/controlcenter/MediaRoute$Result;

    move-result-object v0

    .line 230
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v1

    .line 231
    if-eqz v1, :cond_21

    invoke-static {v0}, Ldev/flexy/controlcenter/MediaRoute$$Lambda$4;->lambdaFactory$(Ldev/flexy/controlcenter/MediaRoute$Result;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_21} :catch_37

    .line 235
    :cond_21
    :goto_21
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 236
    :try_start_24
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->again:Z

    if-nez v0, :cond_3e

    .line 237
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->queued:Z

    .line 238
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_24 .. :try_end_2c} :catchall_40

    return-void

    .line 219
    :catchall_2d
    move-exception v0

    :try_start_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw v0

    .line 225
    :catch_30
    move-exception v1

    .line 226
    :try_start_31
    const-string v3, "media route: package"

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_36} :catch_37

    goto :goto_10

    .line 232
    :catch_37
    move-exception v0

    .line 233
    const-string v1, "media route read"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_21

    .line 240
    :cond_3e
    :try_start_3e
    monitor-exit v1

    goto :goto_0

    :catchall_40
    move-exception v0

    monitor-exit v1
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_40

    throw v0
.end method

.method static synthetic lambda$sync$1()V
    .registers 0

    .prologue
    .line 165
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->swap()V

    return-void
.end method

.method static languageChanged()V
    .registers 1

    .prologue
    .line 152
    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->name:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/FeatureMedia$T;->relocalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->name:Ljava/lang/String;

    .line 153
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->changed()V

    .line 154
    return-void
.end method

.method static name()Ljava/lang/String;
    .registers 1

    .prologue
    .line 550
    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->name:Ljava/lang/String;

    return-object v0
.end method

.method private static rank(I)I
    .registers 2

    .prologue
    .line 367
    packed-switch p0, :pswitch_data_14

    .line 393
    :pswitch_3
    const v0, 0x7fffffff

    :goto_6
    return v0

    .line 369
    :pswitch_7
    const/4 v0, 0x0

    goto :goto_6

    .line 374
    :pswitch_9
    const/4 v0, 0x1

    goto :goto_6

    .line 377
    :pswitch_b
    const/4 v0, 0x2

    goto :goto_6

    .line 381
    :pswitch_d
    const/4 v0, 0x3

    goto :goto_6

    .line 389
    :pswitch_f
    const/4 v0, 0x4

    goto :goto_6

    .line 391
    :pswitch_11
    const/16 v0, 0x9

    goto :goto_6

    .line 367
    :pswitch_data_14
    .packed-switch 0x2
        :pswitch_11
        :pswitch_b
        :pswitch_b
        :pswitch_f
        :pswitch_f
        :pswitch_3
        :pswitch_9
        :pswitch_f
        :pswitch_f
        :pswitch_d
        :pswitch_d
        :pswitch_f
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_f
        :pswitch_3
        :pswitch_3
        :pswitch_d
        :pswitch_7
        :pswitch_3
        :pswitch_3
        :pswitch_9
        :pswitch_9
        :pswitch_3
        :pswitch_f
        :pswitch_9
    .end packed-switch
.end method

.method private static read()V
    .registers 4

    .prologue
    .line 198
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v0

    .line 199
    if-nez v0, :cond_7

    .line 211
    :goto_6
    return-void

    .line 200
    :cond_7
    const/4 v1, 0x0

    sput-boolean v1, Ldev/flexy/controlcenter/MediaRoute;->dirty:Z

    .line 201
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Ldev/flexy/controlcenter/MediaRoute;->readAt:J

    .line 202
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 203
    :try_start_13
    sget-object v2, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    sput-object v2, Ldev/flexy/controlcenter/MediaRoute;->readFor:Landroid/media/session/MediaController;

    .line 204
    sget-boolean v2, Ldev/flexy/controlcenter/MediaRoute;->queued:Z

    if-eqz v2, :cond_23

    .line 205
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->again:Z

    .line 206
    monitor-exit v1

    goto :goto_6

    .line 209
    :catchall_20
    move-exception v0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_13 .. :try_end_22} :catchall_20

    throw v0

    .line 208
    :cond_23
    const/4 v2, 0x1

    :try_start_24
    sput-boolean v2, Ldev/flexy/controlcenter/MediaRoute;->queued:Z

    .line 209
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_20

    .line 210
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->READ:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6
.end method

.method private static readNow(Landroid/media/session/MediaController;Ljava/lang/String;)Ldev/flexy/controlcenter/MediaRoute$Result;
    .registers 13

    .prologue
    .line 262
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v9

    .line 263
    new-instance v6, Ldev/flexy/controlcenter/MediaRoute$Result;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Ldev/flexy/controlcenter/MediaRoute$Result;-><init>(Ldev/flexy/controlcenter/MediaRoute$1;)V

    .line 264
    iput-object p0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->session:Landroid/media/session/MediaController;

    .line 265
    iput-object p1, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->pkg:Ljava/lang/String;

    .line 266
    if-eqz p0, :cond_16

    .line 268
    :try_start_10
    invoke-virtual {p0}, Landroid/media/session/MediaController;->getPlaybackInfo()Landroid/media/session/MediaController$PlaybackInfo;

    move-result-object v0

    iput-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->info:Landroid/media/session/MediaController$PlaybackInfo;
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_16} :catch_4f

    .line 273
    :cond_16
    :goto_16
    if-eqz p1, :cond_2d

    .line 275
    :try_start_18
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 276
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 277
    if-eqz v0, :cond_56

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2b
    iput-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->label:Ljava/lang/String;
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_2d} :catch_15d

    .line 282
    :cond_2d
    :goto_2d
    const-string v0, "airplay.audio"

    iput-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 283
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->THIS_PHONE:Ljava/lang/String;

    iput-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    .line 284
    iget-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->info:Landroid/media/session/MediaController$PlaybackInfo;

    if-eqz v0, :cond_58

    iget-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->info:Landroid/media/session/MediaController$PlaybackInfo;

    .line 285
    invoke-virtual {v0}, Landroid/media/session/MediaController$PlaybackInfo;->getPlaybackType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_58

    .line 286
    const-string v0, "tv"

    iput-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->glyph:Ljava/lang/String;

    .line 287
    sget-object v0, Ldev/flexy/controlcenter/FeatureMedia$T;->CAST:Ljava/lang/String;

    iput-object v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->name:Ljava/lang/String;

    .line 288
    const/4 v0, 0x1

    iput-boolean v0, v6, Ldev/flexy/controlcenter/MediaRoute$Result;->cast:Z

    move-object v0, v6

    .line 356
    :goto_4e
    return-object v0

    .line 269
    :catch_4f
    move-exception v0

    .line 270
    const-string v1, "media route: playback info"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16

    .line 277
    :cond_56
    const/4 v0, 0x0

    goto :goto_2b

    .line 291
    :cond_58
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {v9, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 292
    const/4 v3, -0x1

    .line 293
    const/4 v2, 0x0

    .line 295
    sget-boolean v1, Ldev/flexy/controlcenter/MediaRoute;->devicesForMissing:Z

    if-nez v1, :cond_e1

    .line 297
    :try_start_66
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->devicesFor:Ljava/lang/reflect/Method;

    if-nez v1, :cond_7c

    .line 298
    const-class v1, Landroid/media/AudioManager;

    const-string v4, "getDevicesForAttributes"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/media/AudioAttributes;

    aput-object v8, v5, v7

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/MediaRoute;->devicesFor:Ljava/lang/reflect/Method;

    .line 301
    :cond_7c
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->devicesFor:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    sget-object v7, Ldev/flexy/controlcenter/MediaRoute;->MEDIA:Landroid/media/AudioAttributes;

    aput-object v7, v4, v5

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 302
    if-eqz v1, :cond_e1

    .line 303
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_92
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 304
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "getType"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v7, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 305
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v8, "getAddress"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Class;

    invoke-virtual {v1, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-virtual {v1, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 307
    const/4 v7, -0x1

    if-eq v3, v7, :cond_d5

    invoke-static {v3}, Ldev/flexy/controlcenter/MediaRoute;->builtIn(I)Z
    :try_end_d2
    .catch Ljava/lang/Throwable; {:try_start_66 .. :try_end_d2} :catch_d8

    move-result v7

    if-eqz v7, :cond_165

    :cond_d5
    move v3, v4

    :goto_d6
    move-object v2, v1

    .line 311
    goto :goto_92

    .line 313
    :catch_d8
    move-exception v1

    .line 314
    const/4 v4, 0x1

    sput-boolean v4, Ldev/flexy/controlcenter/MediaRoute;->devicesForMissing:Z

    .line 315
    const-string v4, "media route: getDevicesForAttributes"

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 318
    :cond_e1
    const/4 v1, 0x0

    .line 320
    const/4 v4, 0x2

    :try_start_e3
    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;
    :try_end_e6
    .catch Ljava/lang/Throwable; {:try_start_e3 .. :try_end_e6} :catch_108

    move-result-object v0

    move-object v8, v0

    .line 324
    :goto_e8
    const/4 v0, 0x0

    .line 325
    if-eqz v8, :cond_160

    .line 326
    const/4 v1, -0x1

    if-ne v3, v1, :cond_13c

    .line 328
    const v1, 0x7fffffff

    .line 329
    array-length v10, v8

    const/4 v4, 0x0

    move v7, v4

    move-object v5, v0

    :goto_f5
    if-ge v7, v10, :cond_110

    aget-object v4, v8, v7

    .line 330
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/MediaRoute;->rank(I)I

    move-result v0

    .line 331
    if-ge v0, v1, :cond_162

    .line 329
    :goto_103
    add-int/lit8 v7, v7, 0x1

    move v1, v0

    move-object v5, v4

    goto :goto_f5

    .line 321
    :catch_108
    move-exception v0

    .line 322
    const-string v4, "media route: outputs"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v8, v1

    goto :goto_e8

    .line 336
    :cond_110
    if-eqz v5, :cond_11a

    .line 337
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v3

    .line 338
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object v2

    .line 350
    :cond_11a
    :goto_11a
    const/4 v0, 0x0

    .line 351
    if-eqz v5, :cond_136

    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_136

    .line 352
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 353
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_136

    const/4 v0, 0x0

    .line 355
    :cond_136
    invoke-static {v6, v9, v3, v2, v0}, Ldev/flexy/controlcenter/MediaRoute;->describe(Ldev/flexy/controlcenter/MediaRoute$Result;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    move-object v0, v6

    .line 356
    goto/16 :goto_4e

    .line 341
    :cond_13c
    array-length v4, v8

    const/4 v1, 0x0

    :goto_13e
    if-ge v1, v4, :cond_160

    aget-object v5, v8, v1

    .line 342
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v7

    if-ne v7, v3, :cond_15a

    if-eqz v2, :cond_11a

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_11a

    .line 343
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11a

    .line 341
    :cond_15a
    add-int/lit8 v1, v1, 0x1

    goto :goto_13e

    .line 278
    :catch_15d
    move-exception v0

    goto/16 :goto_2d

    :cond_160
    move-object v5, v0

    goto :goto_11a

    :cond_162
    move v0, v1

    move-object v4, v5

    goto :goto_103

    :cond_165
    move-object v1, v2

    goto/16 :goto_d6
.end method

.method private static same(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 545
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_5
.end method

.method private static setRemote(Landroid/media/session/MediaController$PlaybackInfo;)V
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 518
    if-nez p0, :cond_5

    .line 526
    :goto_4
    return-void

    .line 519
    :cond_5
    invoke-virtual {p0}, Landroid/media/session/MediaController$PlaybackInfo;->getPlaybackType()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2f

    move v0, v1

    :goto_d
    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    .line 520
    invoke-virtual {p0}, Landroid/media/session/MediaController$PlaybackInfo;->getVolumeControl()I

    move-result v0

    if-nez v0, :cond_31

    :goto_15
    sput-boolean v1, Ldev/flexy/controlcenter/MediaRoute;->remoteFixed:Z

    .line 521
    invoke-virtual {p0}, Landroid/media/session/MediaController$PlaybackInfo;->getMaxVolume()I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    .line 522
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 524
    :try_start_20
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remotePosted:Z

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Landroid/media/session/MediaController$PlaybackInfo;->getCurrentVolume()I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/MediaRoute;->remoteCur:I

    .line 525
    :cond_2a
    monitor-exit v1

    goto :goto_4

    :catchall_2c
    move-exception v0

    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_20 .. :try_end_2e} :catchall_2c

    throw v0

    :cond_2f
    move v0, v2

    .line 519
    goto :goto_d

    :cond_31
    move v1, v2

    .line 520
    goto :goto_15
.end method

.method static setVolume(F)V
    .registers 5

    .prologue
    .line 575
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    if-nez v0, :cond_8

    .line 576
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setVolume(F)V

    .line 611
    :cond_7
    :goto_7
    return-void

    .line 579
    :cond_8
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remoteFixed:Z

    if-nez v0, :cond_7

    sget v0, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    if-lez v0, :cond_7

    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    if-eqz v0, :cond_7

    .line 580
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    sget v1, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 581
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v1

    .line 582
    if-eqz v1, :cond_7

    .line 583
    sget-object v2, Ldev/flexy/controlcenter/MediaRoute;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 584
    :try_start_29
    sget v3, Ldev/flexy/controlcenter/MediaRoute;->remoteCur:I

    if-ne v0, v3, :cond_36

    sget-boolean v3, Ldev/flexy/controlcenter/MediaRoute;->remotePosted:Z

    if-nez v3, :cond_36

    monitor-exit v2

    goto :goto_7

    .line 590
    :catchall_33
    move-exception v0

    monitor-exit v2
    :try_end_35
    .catchall {:try_start_29 .. :try_end_35} :catchall_33

    throw v0

    .line 585
    :cond_36
    :try_start_36
    sput v0, Ldev/flexy/controlcenter/MediaRoute;->remoteCur:I

    .line 586
    sput v0, Ldev/flexy/controlcenter/MediaRoute;->remoteWant:I

    .line 587
    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->remoteTarget:Landroid/media/session/MediaController;

    .line 588
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remotePosted:Z

    if-eqz v0, :cond_44

    monitor-exit v2

    goto :goto_7

    .line 589
    :cond_44
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remotePosted:Z

    .line 590
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_36 .. :try_end_48} :catchall_33

    .line 591
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_7
.end method

.method static sliderGlyph()Ljava/lang/String;
    .registers 1

    .prologue
    .line 541
    sget-object v0, Ldev/flexy/controlcenter/MediaRoute;->sliderGlyph:Ljava/lang/String;

    return-object v0
.end method

.method private static swap()V
    .registers 4

    .prologue
    const/4 v3, 0x0

    .line 172
    sput-boolean v3, Ldev/flexy/controlcenter/MediaRoute;->swapPosted:Z

    .line 173
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v0

    .line 174
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    if-ne v0, v1, :cond_c

    .line 194
    :goto_b
    return-void

    .line 175
    :cond_c
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    if-eqz v1, :cond_17

    .line 177
    :try_start_10
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    sget-object v2, Ldev/flexy/controlcenter/MediaRoute;->CALLBACK:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_17} :catch_38

    .line 181
    :cond_17
    :goto_17
    sput-object v0, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    .line 182
    sput-boolean v3, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    .line 183
    sput-boolean v3, Ldev/flexy/controlcenter/MediaRoute;->remoteFixed:Z

    .line 184
    sput v3, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    .line 185
    if-eqz v0, :cond_2a

    .line 187
    :try_start_21
    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->CALLBACK:Landroid/media/session/MediaController$Callback;

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_2a} :catch_31

    .line 192
    :cond_2a
    :goto_2a
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->dirty:Z

    .line 193
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->read()V

    goto :goto_b

    .line 188
    :catch_31
    move-exception v0

    .line 189
    const-string v1, "media route: session callback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2a

    .line 178
    :catch_38
    move-exception v1

    goto :goto_17
.end method

.method static sync()V
    .registers 2

    .prologue
    .line 162
    invoke-static {}, Ldev/flexy/controlcenter/Media;->controller()Landroid/media/session/MediaController;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/MediaRoute;->watched:Landroid/media/session/MediaController;

    if-eq v0, v1, :cond_1c

    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->swapPosted:Z

    if-nez v0, :cond_1c

    .line 163
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->swapPosted:Z

    .line 164
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    .line 165
    if-eqz v0, :cond_2a

    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 168
    :cond_1c
    :goto_1c
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->dirty:Z

    if-eqz v0, :cond_29

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->read()V

    .line 169
    :cond_29
    return-void

    .line 166
    :cond_2a
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->swapPosted:Z

    goto :goto_1c
.end method

.method static volume()F
    .registers 2

    .prologue
    .line 560
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    if-eqz v0, :cond_16

    sget v0, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    if-lez v0, :cond_14

    sget v0, Ldev/flexy/controlcenter/MediaRoute;->remoteCur:I

    int-to-float v0, v0

    sget v1, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 561
    :goto_13
    return v0

    .line 560
    :cond_14
    const/4 v0, 0x0

    goto :goto_13

    .line 561
    :cond_16
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget v0, v0, Ldev/flexy/controlcenter/Controls$State;->volume:F

    goto :goto_13
.end method

.method static volumeAdjustable()Z
    .registers 1

    .prologue
    .line 566
    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remote:Z

    if-eqz v0, :cond_c

    sget-boolean v0, Ldev/flexy/controlcenter/MediaRoute;->remoteFixed:Z

    if-nez v0, :cond_e

    sget v0, Ldev/flexy/controlcenter/MediaRoute;->remoteMax:I

    if-lez v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method
