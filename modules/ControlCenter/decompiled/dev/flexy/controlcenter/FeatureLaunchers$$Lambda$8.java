package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureLaunchers$$Lambda$8 implements Runnable {
    private static final FeatureLaunchers$$Lambda$8 instance = new FeatureLaunchers$$Lambda$8();

    private FeatureLaunchers$$Lambda$8() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.createAlarm();
    }
}
