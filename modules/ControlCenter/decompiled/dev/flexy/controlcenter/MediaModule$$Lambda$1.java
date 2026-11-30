package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class MediaModule$$Lambda$1 implements Runnable {
    private final MediaModule arg$1;

    private MediaModule$$Lambda$1(MediaModule mediaModule) {
        this.arg$1 = mediaModule;
    }

    public static Runnable lambdaFactory$(MediaModule mediaModule) {
        return new MediaModule$$Lambda$1(mediaModule);
    }

    @Override // java.lang.Runnable
    public void run() {
        MediaModule.lambda$new$0(this.arg$1);
    }
}
