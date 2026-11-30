package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$5 implements Runnable {
    private static final TileDirect$$Lambda$5 instance = new TileDirect$$Lambda$5();

    private TileDirect$$Lambda$5() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.toggleNfc();
    }
}
