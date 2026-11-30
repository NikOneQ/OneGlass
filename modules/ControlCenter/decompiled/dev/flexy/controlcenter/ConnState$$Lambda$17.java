package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$17 implements Runnable {
    private final boolean arg$1;

    private ConnState$$Lambda$17(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnState$$Lambda$17(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$toggleHotspot$8(this.arg$1);
    }
}
