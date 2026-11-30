package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Backdrop$$Lambda$3 implements Runnable {
    private static final Backdrop$$Lambda$3 instance = new Backdrop$$Lambda$3();

    private Backdrop$$Lambda$3() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Backdrop.lambda$drain$2();
    }
}
