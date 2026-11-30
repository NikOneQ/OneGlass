.class Ldev/flexy/controlcenter/MediaRoute$1;
.super Landroid/media/session/MediaController$Callback;
.source "MediaRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/MediaRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 72
    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioInfoChanged(Landroid/media/session/MediaController$PlaybackInfo;)V
    .registers 4

    .prologue
    .line 76
    :try_start_0
    # invokes: Ldev/flexy/controlcenter/MediaRoute;->setRemote(Landroid/media/session/MediaController$PlaybackInfo;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/MediaRoute;->access$000(Landroid/media/session/MediaController$PlaybackInfo;)V

    .line 77
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_6} :catch_7

    .line 81
    :goto_6
    return-void

    .line 78
    :catch_7
    move-exception v0

    .line 79
    const-string v1, "media audio info"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/FeatureMedia;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6
.end method
