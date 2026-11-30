package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$11 implements Runnable {
    private static final FeatureDisplaySound$$Lambda$11 instance = new FeatureDisplaySound$$Lambda$11();

    private FeatureDisplaySound$$Lambda$11() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setRingerMode(2);
    }
}
