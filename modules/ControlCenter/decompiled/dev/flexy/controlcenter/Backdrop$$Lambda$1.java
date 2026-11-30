package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Backdrop$$Lambda$1 implements Runnable {
    private static final Backdrop$$Lambda$1 instance = new Backdrop$$Lambda$1();

    private Backdrop$$Lambda$1() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Backdrop.drain();
    }
}
