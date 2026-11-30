package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$12 implements Runnable {
    private final boolean arg$1;

    private Controls$$Lambda$12(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new Controls$$Lambda$12(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.lambda$setWifi$13(this.arg$1);
    }
}
