package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchPowerOff$$Lambda$2 implements Runnable {
    private final LaunchPowerOff arg$1;

    private LaunchPowerOff$$Lambda$2(LaunchPowerOff launchPowerOff) {
        this.arg$1 = launchPowerOff;
    }

    public static Runnable lambdaFactory$(LaunchPowerOff launchPowerOff) {
        return new LaunchPowerOff$$Lambda$2(launchPowerOff);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.onHold();
    }
}
