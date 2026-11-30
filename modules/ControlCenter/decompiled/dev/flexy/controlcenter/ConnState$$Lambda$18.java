package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$18 implements Runnable {
    private final boolean arg$1;

    private ConnState$$Lambda$18(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnState$$Lambda$18(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$toggleHotspot$7(this.arg$1);
    }
}
