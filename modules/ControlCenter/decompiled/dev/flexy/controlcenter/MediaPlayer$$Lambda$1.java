package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class MediaPlayer$$Lambda$1 implements Runnable {
    private final MediaPlayer arg$1;

    private MediaPlayer$$Lambda$1(MediaPlayer mediaPlayer) {
        this.arg$1 = mediaPlayer;
    }

    public static Runnable lambdaFactory$(MediaPlayer mediaPlayer) {
        return new MediaPlayer$$Lambda$1(mediaPlayer);
    }

    @Override // java.lang.Runnable
    public void run() {
        MediaPlayer.lambda$new$0(this.arg$1);
    }
}
