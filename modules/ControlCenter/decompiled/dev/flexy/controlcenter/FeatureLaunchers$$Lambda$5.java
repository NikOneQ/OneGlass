package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureLaunchers$$Lambda$5 implements Runnable {
    private static final FeatureLaunchers$$Lambda$5 instance = new FeatureLaunchers$$Lambda$5();

    private FeatureLaunchers$$Lambda$5() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.camera(3);
    }
}
