package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$6 implements Runnable {
    private final Runnable arg$1;

    private FocusModes$$Lambda$6(Runnable runnable) {
        this.arg$1 = runnable;
    }

    public static Runnable lambdaFactory$(Runnable runnable) {
        return new FocusModes$$Lambda$6(runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusModes.lambda$background$5(this.arg$1);
    }
}
