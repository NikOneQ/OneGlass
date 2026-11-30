.class final Ldev/flexy/controlcenter/Media;
.super Ljava/lang/Object;
.source "Media.java"


# static fields
.field private static final CALLBACK:Landroid/media/session/MediaController$Callback;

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

.field private static artwork:Landroid/graphics/Bitmap;

.field private static current:Landroid/media/session/MediaController;

.field private static delivered:I

.field private static installed:Z

.field private static meta:Landroid/media/MediaMetadata;

.field private static pickGen:I

.field private static playback:Landroid/media/session/PlaybackState;

.field private static sessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 27
    new-instance v0, Ldev/flexy/controlcenter/Media$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Media$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Media;->CALLBACK:Landroid/media/session/MediaController$Callback;

    .line 171
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Media;->LOGGED:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    return-void
.end method

.method static synthetic access$008()I
    .registers 2

    .prologue
    .line 17
    sget v0, Ldev/flexy/controlcenter/Media;->delivered:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Ldev/flexy/controlcenter/Media;->delivered:I

    return v0
.end method

.method static synthetic access$102(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 1

    .prologue
    .line 17
    sput-object p0, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    return-object p0
.end method

.method static synthetic access$200()V
    .registers 0

    .prologue
    .line 17
    invoke-static {}, Ldev/flexy/controlcenter/Media;->pick()V

    return-void
.end method

.method static synthetic access$300()V
    .registers 0

    .prologue
    .line 17
    invoke-static {}, Ldev/flexy/controlcenter/Media;->notifyChanged()V

    return-void
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 17
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$500(Landroid/media/MediaMetadata;)V
    .registers 1

    .prologue
    .line 17
    invoke-static {p0}, Ldev/flexy/controlcenter/Media;->setMeta(Landroid/media/MediaMetadata;)V

    return-void
.end method

.method private static apply(IILandroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)V
    .registers 8

    .prologue
    .line 142
    sget v0, Ldev/flexy/controlcenter/Media;->pickGen:I

    if-eq p0, v0, :cond_5

    .line 168
    :goto_4
    return-void

    .line 143
    :cond_5
    if-eqz p2, :cond_43

    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-eqz v0, :cond_43

    .line 144
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    const/4 v0, 0x1

    .line 145
    :goto_1c
    if-nez v0, :cond_4c

    .line 146
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-eqz v0, :cond_29

    .line 148
    :try_start_22
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    sget-object v1, Ldev/flexy/controlcenter/Media;->CALLBACK:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_29} :catch_56

    .line 152
    :cond_29
    :goto_29
    sput-object p2, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    .line 153
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-eqz v0, :cond_3a

    .line 155
    :try_start_2f
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    sget-object v1, Ldev/flexy/controlcenter/Media;->CALLBACK:Landroid/media/session/MediaController$Callback;

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_3a} :catch_45

    .line 160
    :cond_3a
    :goto_3a
    invoke-static {p4}, Ldev/flexy/controlcenter/Media;->setMeta(Landroid/media/MediaMetadata;)V

    .line 161
    sput-object p3, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    .line 167
    :cond_3f
    :goto_3f
    invoke-static {}, Ldev/flexy/controlcenter/Media;->notifyChanged()V

    goto :goto_4

    .line 144
    :cond_43
    const/4 v0, 0x0

    goto :goto_1c

    .line 156
    :catch_45
    move-exception v0

    .line 157
    const-string v1, "media callback"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3a

    .line 162
    :cond_4c
    sget v0, Ldev/flexy/controlcenter/Media;->delivered:I

    if-ne p1, v0, :cond_3f

    .line 164
    invoke-static {p4}, Ldev/flexy/controlcenter/Media;->setMeta(Landroid/media/MediaMetadata;)V

    .line 165
    sput-object p3, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    goto :goto_3f

    .line 149
    :catch_56
    move-exception v0

    goto :goto_29
.end method

.method static art()Landroid/graphics/Bitmap;
    .registers 1

    .prologue
    .line 217
    sget-object v0, Ldev/flexy/controlcenter/Media;->artwork:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static artist()Ljava/lang/String;
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 208
    sget-object v2, Ldev/flexy/controlcenter/Media;->meta:Landroid/media/MediaMetadata;

    .line 209
    if-nez v2, :cond_6

    .line 213
    :cond_5
    :goto_5
    return-object v0

    .line 210
    :cond_6
    const-string v1, "android.media.metadata.ARTIST"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 211
    if-nez v1, :cond_14

    const-string v1, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 212
    :cond_14
    if-nez v1, :cond_1c

    const-string v1, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 213
    :cond_1c
    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5
.end method

.method private static can(J)Z
    .registers 8

    .prologue
    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    .line 246
    sget-object v1, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    .line 247
    sget-object v2, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-eqz v2, :cond_b

    if-nez v1, :cond_c

    .line 250
    :cond_b
    :goto_b
    return v0

    .line 248
    :cond_c
    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v2

    .line 250
    cmp-long v1, v2, v4

    if-eqz v1, :cond_19

    and-long/2addr v2, p0

    cmp-long v1, v2, v4

    if-eqz v1, :cond_b

    :cond_19
    const/4 v0, 0x1

    goto :goto_b
.end method

.method static canNext()Z
    .registers 2

    .prologue
    .line 255
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    if-eqz v0, :cond_10

    const-wide/16 v0, 0x20

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->can(J)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static canPrevious()Z
    .registers 2

    .prologue
    .line 259
    invoke-static {}, Ldev/flexy/controlcenter/Media;->has()Z

    move-result v0

    if-eqz v0, :cond_10

    const-wide/16 v0, 0x10

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Media;->can(J)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static controller()Landroid/media/session/MediaController;
    .registers 1

    .prologue
    .line 232
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    return-object v0
.end method

.method static duration()J
    .registers 4

    .prologue
    const-wide/16 v0, 0x0

    .line 264
    sget-object v2, Ldev/flexy/controlcenter/Media;->meta:Landroid/media/MediaMetadata;

    .line 265
    if-eqz v2, :cond_10

    const-string v3, "android.media.metadata.DURATION"

    invoke-virtual {v2, v3}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_10
    return-wide v0
.end method

.method static has()Z
    .registers 1

    .prologue
    .line 196
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-eqz v0, :cond_a

    sget-object v0, Ldev/flexy/controlcenter/Media;->meta:Landroid/media/MediaMetadata;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static install(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 69
    sget-boolean v0, Ldev/flexy/controlcenter/Media;->installed:Z

    if-eqz v0, :cond_5

    .line 85
    :goto_4
    return-void

    .line 70
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/Media;->installed:Z

    .line 72
    :try_start_8
    const-class v0, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 73
    invoke-static {}, Ldev/flexy/controlcenter/Media$$Lambda$1;->lambdaFactory$()Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/Media;->sessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 80
    sget-object v1, Ldev/flexy/controlcenter/Media;->sessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    const/4 v2, 0x0

    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    .line 81
    invoke-static {}, Ldev/flexy/controlcenter/Media;->pick()V
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_23} :catch_24

    goto :goto_4

    .line 82
    :catch_24
    move-exception v0

    .line 83
    const-string v1, "media sessions"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method static synthetic lambda$install$0(Ljava/util/List;)V
    .registers 3

    .prologue
    .line 75
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Media;->pick()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 79
    :goto_3
    return-void

    .line 76
    :catch_4
    move-exception v0

    .line 77
    const-string v1, "media sessions changed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$pick$1(IILandroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)V
    .registers 7

    .prologue
    .line 131
    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/Media;->apply(IILandroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 135
    :goto_3
    return-void

    .line 132
    :catch_4
    move-exception v0

    .line 133
    const-string v1, "media apply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$pick$2(Landroid/os/Handler;II)V
    .registers 13

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 99
    .line 104
    :try_start_2
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/media/session/MediaSessionManager;

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 106
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_12} :catch_44

    move-result-object v7

    move v6, v5

    move-object v2, v4

    move-object v3, v4

    .line 107
    :goto_16
    if-eqz v7, :cond_33

    :try_start_18
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_33

    .line 108
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaController;

    .line 109
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 110
    if-eqz v1, :cond_3d

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_2d} :catch_57

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_3d

    move-object v2, v1

    move-object v3, v0

    .line 120
    :cond_33
    const/4 v1, 0x1

    .line 121
    if-eqz v3, :cond_4d

    :try_start_36
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_36 .. :try_end_39} :catch_5a

    move-result-object v0

    .line 125
    :goto_3a
    if-nez v1, :cond_4f

    .line 136
    :goto_3c
    return-void

    .line 115
    :cond_3d
    if-nez v3, :cond_5c

    .line 107
    :goto_3f
    add-int/lit8 v6, v6, 0x1

    move-object v2, v1

    move-object v3, v0

    goto :goto_16

    .line 122
    :catch_44
    move-exception v0

    move v1, v5

    move-object v2, v4

    move-object v3, v4

    .line 123
    :goto_48
    const-string v5, "media pick"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4d
    move-object v0, v4

    goto :goto_3a

    .line 129
    :cond_4f
    invoke-static {p1, p2, v3, v2, v0}, Ldev/flexy/controlcenter/Media$$Lambda$3;->lambdaFactory$(IILandroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c

    .line 122
    :catch_57
    move-exception v0

    move v1, v5

    goto :goto_48

    :catch_5a
    move-exception v0

    goto :goto_48

    :cond_5c
    move-object v1, v2

    move-object v0, v3

    goto :goto_3f
.end method

.method private static logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 174
    sget-object v1, Ldev/flexy/controlcenter/Media;->LOGGED:Ljava/util/Set;

    monitor-enter v1

    .line 175
    :try_start_3
    sget-object v0, Ldev/flexy/controlcenter/Media;->LOGGED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    monitor-exit v1

    .line 178
    :goto_c
    return-void

    .line 176
    :cond_d
    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_12

    .line 177
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    .line 176
    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method static metadata()Landroid/media/MediaMetadata;
    .registers 1

    .prologue
    .line 242
    sget-object v0, Ldev/flexy/controlcenter/Media;->meta:Landroid/media/MediaMetadata;

    return-object v0
.end method

.method static next()V
    .registers 2

    .prologue
    .line 301
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-nez v0, :cond_5

    .line 307
    :goto_4
    return-void

    .line 303
    :cond_5
    :try_start_5
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_e} :catch_f

    goto :goto_4

    .line 304
    :catch_f
    move-exception v0

    .line 305
    const-string v1, "next"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method private static notifyChanged()V
    .registers 0

    .prologue
    .line 192
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    .line 193
    return-void
.end method

.method static packageName()Ljava/lang/String;
    .registers 1

    .prologue
    .line 227
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-eqz v0, :cond_b

    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method private static pick()V
    .registers 4

    .prologue
    .line 93
    sget v0, Ldev/flexy/controlcenter/Media;->pickGen:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Media;->pickGen:I

    .line 94
    sget v1, Ldev/flexy/controlcenter/Media;->delivered:I

    .line 95
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v2

    .line 96
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->background()Landroid/os/Handler;

    move-result-object v3

    .line 97
    if-eqz v2, :cond_14

    if-nez v3, :cond_15

    .line 137
    :cond_14
    :goto_14
    return-void

    .line 98
    :cond_15
    invoke-static {v2, v0, v1}, Ldev/flexy/controlcenter/Media$$Lambda$2;->lambdaFactory$(Landroid/os/Handler;II)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_14
.end method

.method static playPause()V
    .registers 2

    .prologue
    .line 291
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-nez v0, :cond_5

    .line 298
    :goto_4
    return-void

    .line 293
    :cond_5
    :try_start_5
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_4

    .line 295
    :catch_15
    move-exception v0

    .line 296
    const-string v1, "play/pause"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 294
    :cond_1c
    :try_start_1c
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->play()V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_25} :catch_15

    goto :goto_4
.end method

.method static playbackState()Landroid/media/session/PlaybackState;
    .registers 1

    .prologue
    .line 237
    sget-object v0, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    return-object v0
.end method

.method static playing()Z
    .registers 3

    .prologue
    .line 221
    sget-object v0, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    .line 222
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_12

    .line 223
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_14

    :cond_12
    const/4 v0, 0x1

    .line 222
    :goto_13
    return v0

    .line 223
    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method static position()J
    .registers 10

    .prologue
    const-wide/16 v2, 0x0

    .line 270
    sget-object v4, Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;

    .line 271
    if-nez v4, :cond_8

    move-wide v0, v2

    .line 278
    :goto_7
    return-wide v0

    .line 272
    :cond_8
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v0

    .line 273
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getState()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_24

    .line 274
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v8

    sub-long/2addr v6, v8

    .line 275
    long-to-float v5, v6

    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v4

    mul-float/2addr v4, v5

    float-to-long v4, v4

    add-long/2addr v0, v4

    .line 277
    :cond_24
    invoke-static {}, Ldev/flexy/controlcenter/Media;->duration()J

    move-result-wide v4

    .line 278
    cmp-long v6, v4, v2

    if-lez v6, :cond_35

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_7

    :cond_35
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_7
.end method

.method static previous()V
    .registers 2

    .prologue
    .line 310
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-nez v0, :cond_5

    .line 316
    :goto_4
    return-void

    .line 312
    :cond_5
    :try_start_5
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_e} :catch_f

    goto :goto_4

    .line 313
    :catch_f
    move-exception v0

    .line 314
    const-string v1, "previous"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method static seekTo(J)V
    .registers 4

    .prologue
    .line 282
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    if-nez v0, :cond_5

    .line 288
    :goto_4
    return-void

    .line 284
    :cond_5
    :try_start_5
    sget-object v0, Ldev/flexy/controlcenter/Media;->current:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_e} :catch_f

    goto :goto_4

    .line 285
    :catch_f
    move-exception v0

    .line 286
    const-string v1, "seek"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method private static setMeta(Landroid/media/MediaMetadata;)V
    .registers 2

    .prologue
    .line 181
    sput-object p0, Ldev/flexy/controlcenter/Media;->meta:Landroid/media/MediaMetadata;

    .line 182
    const/4 v0, 0x0

    .line 183
    if-eqz p0, :cond_1b

    .line 184
    const-string v0, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 185
    if-nez v0, :cond_13

    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 186
    :cond_13
    if-nez v0, :cond_1b

    const-string v0, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 188
    :cond_1b
    sput-object v0, Ldev/flexy/controlcenter/Media;->artwork:Landroid/graphics/Bitmap;

    .line 189
    return-void
.end method

.method static title()Ljava/lang/String;
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 200
    sget-object v2, Ldev/flexy/controlcenter/Media;->meta:Landroid/media/MediaMetadata;

    .line 201
    if-nez v2, :cond_6

    .line 204
    :cond_5
    :goto_5
    return-object v0

    .line 202
    :cond_6
    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 203
    if-nez v1, :cond_14

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {v2, v1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 204
    :cond_14
    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5
.end method
