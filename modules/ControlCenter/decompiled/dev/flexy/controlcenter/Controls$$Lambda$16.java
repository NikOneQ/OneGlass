package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$16 implements Runnable {
    private final boolean arg$1;

    private Controls$$Lambda$16(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new Controls$$Lambda$16(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.lambda$setSilent$17(this.arg$1);
    }
}
