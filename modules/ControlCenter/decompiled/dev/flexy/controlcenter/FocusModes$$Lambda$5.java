package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$5 implements Runnable {
    private final boolean arg$1;

    private FocusModes$$Lambda$5(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new FocusModes$$Lambda$5(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setFocus(this.arg$1);
    }
}
