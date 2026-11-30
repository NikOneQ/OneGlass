package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureLaunchers$$Lambda$2 implements Runnable {
    private static final FeatureLaunchers$$Lambda$2 instance = new FeatureLaunchers$$Lambda$2();

    private FeatureLaunchers$$Lambda$2() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.camera(0);
    }
}
