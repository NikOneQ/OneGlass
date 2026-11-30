package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$9 implements Runnable {
    private final boolean arg$1;

    private FocusModes$$Lambda$9(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new FocusModes$$Lambda$9(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setFocus(this.arg$1);
    }
}
