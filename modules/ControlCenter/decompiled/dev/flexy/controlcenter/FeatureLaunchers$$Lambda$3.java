package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureLaunchers$$Lambda$3 implements Runnable {
    private static final FeatureLaunchers$$Lambda$3 instance = new FeatureLaunchers$$Lambda$3();

    private FeatureLaunchers$$Lambda$3() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.camera(1);
    }
}
