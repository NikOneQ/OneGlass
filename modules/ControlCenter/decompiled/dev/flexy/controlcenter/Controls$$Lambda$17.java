package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$17 implements Runnable {
    private final boolean arg$1;

    private Controls$$Lambda$17(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new Controls$$Lambda$17(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.lambda$setTorch$18(this.arg$1);
    }
}
