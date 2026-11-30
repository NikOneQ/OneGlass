package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class DSState$$Lambda$4 implements Runnable {
    private final boolean arg$1;

    private DSState$$Lambda$4(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new DSState$$Lambda$4(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        DSState.lambda$toggleDark$3(this.arg$1);
    }
}
