package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$9 implements Runnable {
    private final boolean arg$1;

    private ConnState$$Lambda$9(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnState$$Lambda$9(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$toggleNfc$16(this.arg$1);
    }
}
