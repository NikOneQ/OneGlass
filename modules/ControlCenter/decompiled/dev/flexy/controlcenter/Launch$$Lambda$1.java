package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Launch$$Lambda$1 implements Runnable {
    private final Runnable arg$1;

    private Launch$$Lambda$1(Runnable runnable) {
        this.arg$1 = runnable;
    }

    public static Runnable lambdaFactory$(Runnable runnable) {
        return new Launch$$Lambda$1(runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        Launch.lambda$secured$0(this.arg$1);
    }
}
