package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$16 implements Runnable {
    private static final FeatureDisplaySound$$Lambda$16 instance = new FeatureDisplaySound$$Lambda$16();

    private FeatureDisplaySound$$Lambda$16() {
    }

    @Override // java.lang.Runnable
    public void run() {
        Launch.settings("android.settings.SOUND_SETTINGS");
    }
}
