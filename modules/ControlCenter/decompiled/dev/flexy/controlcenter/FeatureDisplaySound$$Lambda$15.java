package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$15 implements Runnable {
    private static final FeatureDisplaySound$$Lambda$15 instance = new FeatureDisplaySound$$Lambda$15();

    private FeatureDisplaySound$$Lambda$15() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setRingerMode(0);
    }
}
