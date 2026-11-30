package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CCView$$Lambda$3 implements Runnable {
    private final CCView arg$1;

    private CCView$$Lambda$3(CCView cCView) {
        this.arg$1 = cCView;
    }

    public static Runnable lambdaFactory$(CCView cCView) {
        return new CCView$$Lambda$3(cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.edgeCaptureNow();
    }
}
