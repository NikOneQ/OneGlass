package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CCView$$Lambda$11 implements Runnable {
    private final CCView arg$1;

    private CCView$$Lambda$11(CCView cCView) {
        this.arg$1 = cCView;
    }

    public static Runnable lambdaFactory$(CCView cCView) {
        return new CCView$$Lambda$11(cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        CCView.lambda$new$10(this.arg$1);
    }
}
