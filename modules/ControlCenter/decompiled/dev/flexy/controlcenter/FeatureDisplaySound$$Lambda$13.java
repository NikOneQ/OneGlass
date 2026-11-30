package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$13 implements Runnable {
    private static final FeatureDisplaySound$$Lambda$13 instance = new FeatureDisplaySound$$Lambda$13();

    private FeatureDisplaySound$$Lambda$13() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setRingerMode(1);
    }
}
