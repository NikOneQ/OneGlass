package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Backdrop$$Lambda$4 implements Runnable {
    private static final Backdrop$$Lambda$4 instance = new Backdrop$$Lambda$4();

    private Backdrop$$Lambda$4() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Backdrop.edgeDrain();
    }
}
