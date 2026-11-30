package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$11 implements Runnable {
    private final int arg$1;

    private ConnState$$Lambda$11(int i) {
        this.arg$1 = i;
    }

    public static Runnable lambdaFactory$(int i) {
        return new ConnState$$Lambda$11(i);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$setDataSim$20(this.arg$1);
    }
}
