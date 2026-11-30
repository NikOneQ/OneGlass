package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$10 implements Runnable {
    private static final Controls$$Lambda$10 instance = new Controls$$Lambda$10();

    private Controls$$Lambda$10() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.changed();
    }
}
