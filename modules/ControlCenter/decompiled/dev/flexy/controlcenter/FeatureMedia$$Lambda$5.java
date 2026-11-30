package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureMedia$$Lambda$5 implements Runnable {
    private static final FeatureMedia$$Lambda$5 instance = new FeatureMedia$$Lambda$5();

    private FeatureMedia$$Lambda$5() {
    }

    @Override // java.lang.Runnable
    public void run() {
        FeatureMedia.openOutput();
    }
}
