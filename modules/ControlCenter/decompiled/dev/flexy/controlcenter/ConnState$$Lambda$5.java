package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$5 implements Runnable {
    private final boolean arg$1;

    private ConnState$$Lambda$5(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnState$$Lambda$5(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$toggleHotspot$9(this.arg$1);
    }
}
