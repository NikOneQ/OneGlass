package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class DSState$$Lambda$5 implements Runnable {
    private final boolean arg$1;

    private DSState$$Lambda$5(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new DSState$$Lambda$5(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        DSState.lambda$toggleAuto$4(this.arg$1);
    }
}
