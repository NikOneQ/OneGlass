package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class MediaRoute$$Lambda$2 implements Runnable {
    private static final MediaRoute$$Lambda$2 instance = new MediaRoute$$Lambda$2();

    private MediaRoute$$Lambda$2() {
    }

    @Override // java.lang.Runnable
    public void run() {
        MediaRoute.swap();
    }
}
