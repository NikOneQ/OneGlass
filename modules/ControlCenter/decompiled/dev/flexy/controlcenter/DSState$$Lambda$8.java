package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class DSState$$Lambda$8 implements Runnable {
    private static final DSState$$Lambda$8 instance = new DSState$$Lambda$8();

    private DSState$$Lambda$8() {
    }

    @Override // java.lang.Runnable
    public void run() {
        DSState.showUnavailableNow();
    }
}
