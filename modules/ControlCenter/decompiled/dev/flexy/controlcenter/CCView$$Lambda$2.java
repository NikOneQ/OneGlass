package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CCView$$Lambda$2 implements Runnable {
    private final CCView arg$1;

    private CCView$$Lambda$2(CCView cCView) {
        this.arg$1 = cCView;
    }

    public static Runnable lambdaFactory$(CCView cCView) {
        return new CCView$$Lambda$2(cCView);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.onBackdropArrived();
    }
}
