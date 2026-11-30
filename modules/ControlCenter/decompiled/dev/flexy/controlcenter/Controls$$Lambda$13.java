package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$13 implements Runnable {
    private final boolean arg$1;

    private Controls$$Lambda$13(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new Controls$$Lambda$13(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.lambda$setBluetooth$14(this.arg$1);
    }
}
