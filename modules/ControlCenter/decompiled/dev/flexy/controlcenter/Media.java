package dev.flexy.controlcenter;

import android.content.Context;
import android.graphics.Bitmap;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.SystemClock;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
final class Media {
    private static final MediaController.Callback CALLBACK = new MediaController.Callback() { // from class: dev.flexy.controlcenter.Media.1
        @Override // android.media.session.MediaController.Callback
        public void onPlaybackStateChanged(PlaybackState playbackState) {
            try {
                Media.access$008();
                boolean playing = Media.playing();
                PlaybackState unused = Media.playback = playbackState;
                if (Media.playing() != playing) {
                    Media.pick();
                }
                Media.notifyChanged();
            } catch (Throwable th) {
                Media.logOnce("media state", th);
            }
        }

        @Override // android.media.session.MediaController.Callback
        public void onMetadataChanged(MediaMetadata mediaMetadata) {
            try {
                Media.access$008();
                Media.setMeta(mediaMetadata);
                Media.notifyChanged();
            } catch (Throwable th) {
                Media.logOnce("media metadata", th);
            }
        }

        @Override // android.media.session.MediaController.Callback
        public void onSessionDestroyed() {
            try {
                Media.pick();
            } catch (Throwable th) {
                Media.logOnce("media session gone", th);
            }
        }
    };
    private static final Set<String> LOGGED = new HashSet();
    private static Bitmap artwork;
    private static MediaController current;
    private static int delivered;
    private static boolean installed;
    private static MediaMetadata meta;
    private static int pickGen;
    private static PlaybackState playback;
    private static MediaSessionManager.OnActiveSessionsChangedListener sessions;

    static /* synthetic */ int access$008() {
        int i = delivered;
        delivered = i + 1;
        return i;
    }

    private Media() {
    }

    static void install(Context context) {
        if (!installed) {
            installed = true;
            try {
                MediaSessionManager mediaSessionManager = (MediaSessionManager) context.getSystemService(MediaSessionManager.class);
                sessions = Media$$Lambda$1.instance;
                mediaSessionManager.addOnActiveSessionsChangedListener(sessions, null, Controls.handler());
                pick();
            } catch (Throwable th) {
                XLog.e("media sessions", th);
            }
        }
    }

    static /* synthetic */ void lambda$install$0(List list) {
        try {
            pick();
        } catch (Throwable th) {
            logOnce("media sessions changed", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void pick() {
        int i = pickGen + 1;
        pickGen = i;
        int i2 = delivered;
        Handler handler = Controls.handler();
        Handler background = Controls.background();
        if (handler != null && background != null) {
            background.post(Media$$Lambda$2.lambdaFactory$(handler, i, i2));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x003c A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:22:0x004f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static /* synthetic */ void lambda$pick$2(Handler handler, int i, int i2) {
        boolean z;
        PlaybackState playbackState;
        MediaController mediaController;
        MediaMetadata mediaMetadata;
        try {
            List<MediaController> activeSessions = ((MediaSessionManager) Controls.context().getSystemService(MediaSessionManager.class)).getActiveSessions(null);
            int i3 = 0;
            playbackState = null;
            mediaController = null;
            while (true) {
                if (activeSessions == null) {
                    break;
                }
                try {
                    if (i3 < activeSessions.size()) {
                        MediaController mediaController2 = activeSessions.get(i3);
                        PlaybackState playbackState2 = mediaController2.getPlaybackState();
                        if (playbackState2 != null && playbackState2.getState() == 3) {
                            playbackState = playbackState2;
                            mediaController = mediaController2;
                            break;
                        }
                        if (mediaController != null) {
                            playbackState2 = playbackState;
                            mediaController2 = mediaController;
                        }
                        i3++;
                        playbackState = playbackState2;
                        mediaController = mediaController2;
                    } else {
                        break;
                    }
                } catch (Throwable th) {
                    th = th;
                    z = false;
                    logOnce("media pick", th);
                    mediaMetadata = null;
                    if (!z) {
                    }
                }
            }
            z = true;
        } catch (Throwable th2) {
            th = th2;
            z = false;
            playbackState = null;
            mediaController = null;
        }
        if (mediaController != null) {
            try {
                mediaMetadata = mediaController.getMetadata();
            } catch (Throwable th3) {
                th = th3;
                logOnce("media pick", th);
                mediaMetadata = null;
                if (!z) {
                }
            }
            if (!z) {
                handler.post(Media$$Lambda$3.lambdaFactory$(i, i2, mediaController, playbackState, mediaMetadata));
                return;
            }
            return;
        }
        mediaMetadata = null;
        if (!z) {
        }
    }

    static /* synthetic */ void lambda$pick$1(int i, int i2, MediaController mediaController, PlaybackState playbackState, MediaMetadata mediaMetadata) {
        try {
            apply(i, i2, mediaController, playbackState, mediaMetadata);
        } catch (Throwable th) {
            logOnce("media apply", th);
        }
    }

    private static void apply(int i, int i2, MediaController mediaController, PlaybackState playbackState, MediaMetadata mediaMetadata) {
        if (i == pickGen) {
            if (!((mediaController == null || current == null || !mediaController.getSessionToken().equals(current.getSessionToken())) ? false : true)) {
                if (current != null) {
                    try {
                        current.unregisterCallback(CALLBACK);
                    } catch (Throwable th) {
                    }
                }
                current = mediaController;
                if (current != null) {
                    try {
                        current.registerCallback(CALLBACK, Controls.handler());
                    } catch (Throwable th2) {
                        logOnce("media callback", th2);
                    }
                }
                setMeta(mediaMetadata);
                playback = playbackState;
            } else if (i2 == delivered) {
                setMeta(mediaMetadata);
                playback = playbackState;
            }
            notifyChanged();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void logOnce(String str, Throwable th) {
        synchronized (LOGGED) {
            if (LOGGED.add(str)) {
                XLog.e(str, th);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void setMeta(MediaMetadata mediaMetadata) {
        meta = mediaMetadata;
        Bitmap bitmap = null;
        if (mediaMetadata != null) {
            bitmap = mediaMetadata.getBitmap("android.media.metadata.ALBUM_ART");
            if (bitmap == null) {
                bitmap = mediaMetadata.getBitmap("android.media.metadata.ART");
            }
            if (bitmap == null) {
                bitmap = mediaMetadata.getBitmap("android.media.metadata.DISPLAY_ICON");
            }
        }
        artwork = bitmap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void notifyChanged() {
        ControlCenter.refreshAll();
    }

    static boolean has() {
        return (current == null || meta == null) ? false : true;
    }

    static String title() {
        MediaMetadata mediaMetadata = meta;
        if (mediaMetadata == null) {
            return null;
        }
        CharSequence text = mediaMetadata.getText("android.media.metadata.TITLE");
        if (text == null) {
            text = mediaMetadata.getText("android.media.metadata.DISPLAY_TITLE");
        }
        if (text != null) {
            return text.toString();
        }
        return null;
    }

    static String artist() {
        MediaMetadata mediaMetadata = meta;
        if (mediaMetadata == null) {
            return null;
        }
        CharSequence text = mediaMetadata.getText("android.media.metadata.ARTIST");
        if (text == null) {
            text = mediaMetadata.getText("android.media.metadata.ALBUM_ARTIST");
        }
        if (text == null) {
            text = mediaMetadata.getText("android.media.metadata.DISPLAY_SUBTITLE");
        }
        if (text != null) {
            return text.toString();
        }
        return null;
    }

    static Bitmap art() {
        return artwork;
    }

    static boolean playing() {
        PlaybackState playbackState = playback;
        return playbackState != null && (playbackState.getState() == 3 || playbackState.getState() == 6);
    }

    static String packageName() {
        if (current != null) {
            return current.getPackageName();
        }
        return null;
    }

    static MediaController controller() {
        return current;
    }

    static PlaybackState playbackState() {
        return playback;
    }

    static MediaMetadata metadata() {
        return meta;
    }

    private static boolean can(long j) {
        PlaybackState playbackState = playback;
        if (current == null || playbackState == null) {
            return false;
        }
        long actions = playbackState.getActions();
        return actions == 0 || (actions & j) != 0;
    }

    static boolean canNext() {
        return has() && can(32L);
    }

    static boolean canPrevious() {
        return has() && can(16L);
    }

    static long duration() {
        MediaMetadata mediaMetadata = meta;
        if (mediaMetadata != null) {
            return Math.max(0L, mediaMetadata.getLong("android.media.metadata.DURATION"));
        }
        return 0L;
    }

    static long position() {
        PlaybackState playbackState = playback;
        if (playbackState == null) {
            return 0L;
        }
        long position = playbackState.getPosition();
        if (playbackState.getState() == 3) {
            position += (long) (playbackState.getPlaybackSpeed() * (SystemClock.elapsedRealtime() - playbackState.getLastPositionUpdateTime()));
        }
        long duration = duration();
        return duration > 0 ? Math.max(0L, Math.min(duration, position)) : Math.max(0L, position);
    }

    static void seekTo(long j) {
        if (current != null) {
            try {
                current.getTransportControls().seekTo(j);
            } catch (Throwable th) {
                XLog.e("seek", th);
            }
        }
    }

    static void playPause() {
        if (current != null) {
            try {
                if (playing()) {
                    current.getTransportControls().pause();
                } else {
                    current.getTransportControls().play();
                }
            } catch (Throwable th) {
                XLog.e("play/pause", th);
            }
        }
    }

    static void next() {
        if (current != null) {
            try {
                current.getTransportControls().skipToNext();
            } catch (Throwable th) {
                XLog.e("next", th);
            }
        }
    }

    static void previous() {
        if (current != null) {
            try {
                current.getTransportControls().skipToPrevious();
            } catch (Throwable th) {
                XLog.e("previous", th);
            }
        }
    }
}
