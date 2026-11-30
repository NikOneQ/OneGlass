package dev.flexy.controlcenter;

import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.PlaybackState;

/* loaded from: classes.dex */
final /* synthetic */ class Media$$Lambda$3 implements Runnable {
    private final int arg$1;
    private final int arg$2;
    private final MediaController arg$3;
    private final PlaybackState arg$4;
    private final MediaMetadata arg$5;

    private Media$$Lambda$3(int i, int i2, MediaController mediaController, PlaybackState playbackState, MediaMetadata mediaMetadata) {
        this.arg$1 = i;
        this.arg$2 = i2;
        this.arg$3 = mediaController;
        this.arg$4 = playbackState;
        this.arg$5 = mediaMetadata;
    }

    public static Runnable lambdaFactory$(int i, int i2, MediaController mediaController, PlaybackState playbackState, MediaMetadata mediaMetadata) {
        return new Media$$Lambda$3(i, i2, mediaController, playbackState, mediaMetadata);
    }

    @Override // java.lang.Runnable
    public void run() {
        Media.lambda$pick$1(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5);
    }
}
