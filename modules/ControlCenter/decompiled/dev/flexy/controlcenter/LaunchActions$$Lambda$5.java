package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchActions$$Lambda$5 implements Runnable {
    private static final LaunchActions$$Lambda$5 instance = new LaunchActions$$Lambda$5();

    private LaunchActions$$Lambda$5() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Launch.open(LaunchActions.CLOCK);
    }
}
