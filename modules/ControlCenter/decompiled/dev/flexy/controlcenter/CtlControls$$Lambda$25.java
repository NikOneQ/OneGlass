package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$25 implements Runnable {
    private final boolean arg$1;

    private CtlControls$$Lambda$25(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new CtlControls$$Lambda$25(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        CtlControls.lambda$lowPower$36(this.arg$1);
    }
}
