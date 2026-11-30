.class Ldev/flexy/controlcenter/Media$1;
.super Landroid/media/session/MediaController$Callback;
.source "Media.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Media;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 27
    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 4

    .prologue
    .line 44
    :try_start_0
    # operator++ for: Ldev/flexy/controlcenter/Media;->delivered:I
    invoke-static {}, Ldev/flexy/controlcenter/Media;->access$008()I

    .line 45
    # invokes: Ldev/flexy/controlcenter/Media;->setMeta(Landroid/media/MediaMetadata;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Media;->access$500(Landroid/media/MediaMetadata;)V

    .line 46
    # invokes: Ldev/flexy/controlcenter/Media;->notifyChanged()V
    invoke-static {}, Ldev/flexy/controlcenter/Media;->access$300()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 50
    :goto_9
    return-void

    .line 47
    :catch_a
    move-exception v0

    .line 48
    const-string v1, "media metadata"

    # invokes: Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Media;->access$400(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 4

    .prologue
    .line 31
    :try_start_0
    # operator++ for: Ldev/flexy/controlcenter/Media;->delivered:I
    invoke-static {}, Ldev/flexy/controlcenter/Media;->access$008()I

    .line 32
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v0

    .line 33
    # setter for: Ldev/flexy/controlcenter/Media;->playback:Landroid/media/session/PlaybackState;
    invoke-static {p1}, Ldev/flexy/controlcenter/Media;->access$102(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    .line 34
    invoke-static {}, Ldev/flexy/controlcenter/Media;->playing()Z

    move-result v1

    if-eq v1, v0, :cond_13

    # invokes: Ldev/flexy/controlcenter/Media;->pick()V
    invoke-static {}, Ldev/flexy/controlcenter/Media;->access$200()V

    .line 35
    :cond_13
    # invokes: Ldev/flexy/controlcenter/Media;->notifyChanged()V
    invoke-static {}, Ldev/flexy/controlcenter/Media;->access$300()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    .line 39
    :goto_16
    return-void

    .line 36
    :catch_17
    move-exception v0

    .line 37
    const-string v1, "media state"

    # invokes: Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Media;->access$400(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16
.end method

.method public onSessionDestroyed()V
    .registers 3

    .prologue
    .line 55
    :try_start_0
    # invokes: Ldev/flexy/controlcenter/Media;->pick()V
    invoke-static {}, Ldev/flexy/controlcenter/Media;->access$200()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 59
    :goto_3
    return-void

    .line 56
    :catch_4
    move-exception v0

    .line 57
    const-string v1, "media session gone"

    # invokes: Ldev/flexy/controlcenter/Media;->logOnce(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Media;->access$400(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method
