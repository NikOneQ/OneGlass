package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$1 implements Runnable {
    private static final ConnState$$Lambda$1 instance = new ConnState$$Lambda$1();

    private ConnState$$Lambda$1() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.changed();
    }
}
