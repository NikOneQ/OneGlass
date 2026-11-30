package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class DSState$$Lambda$2 implements Runnable {
    private static final DSState$$Lambda$2 instance = new DSState$$Lambda$2();

    private DSState$$Lambda$2() {
    }

    @Override // java.lang.Runnable
    public void run() {
        DSState.read();
    }
}
