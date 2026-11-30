package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureDisplaySound$$Lambda$9 implements Runnable {
    private final ToggleModule arg$1;
    private final CCView arg$2;

    private FeatureDisplaySound$$Lambda$9(ToggleModule toggleModule, CCView cCView) {
        this.arg$1 = toggleModule;
        this.arg$2 = cCView;
    }

    public static Runnable lambdaFactory$(ToggleModule toggleModule, CCView cCView) {
        return new FeatureDisplaySound$$Lambda$9(toggleModule, cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        FeatureDisplaySound.lambda$card$11(this.arg$1, this.arg$2);
    }
}
