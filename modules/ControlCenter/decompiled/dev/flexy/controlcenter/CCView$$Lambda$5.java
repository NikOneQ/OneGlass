package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CCView$$Lambda$5 implements Runnable {
    private final CCView arg$1;

    private CCView$$Lambda$5(CCView cCView) {
        this.arg$1 = cCView;
    }

    public static Runnable lambdaFactory$(CCView cCView) {
        return new CCView$$Lambda$5(cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        CCView.lambda$new$4(this.arg$1);
    }
}
