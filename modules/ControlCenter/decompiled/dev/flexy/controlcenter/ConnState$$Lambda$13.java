package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$13 implements Runnable {
    private final boolean arg$1;

    private ConnState$$Lambda$13(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnState$$Lambda$13(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$setDataSim$18(this.arg$1);
    }
}
