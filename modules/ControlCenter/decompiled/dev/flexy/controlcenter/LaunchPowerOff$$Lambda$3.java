package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchPowerOff$$Lambda$3 implements Runnable {
    private final boolean arg$1;

    private LaunchPowerOff$$Lambda$3(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new LaunchPowerOff$$Lambda$3(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.power(this.arg$1, null);
    }
}
