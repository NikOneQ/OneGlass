package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class DSState$$Lambda$6 implements Runnable {
    private final boolean arg$1;

    private DSState$$Lambda$6(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new DSState$$Lambda$6(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        DSState.lambda$toggleTorch$7(this.arg$1);
    }
}
