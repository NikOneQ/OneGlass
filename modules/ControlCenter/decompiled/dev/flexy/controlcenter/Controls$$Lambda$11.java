package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$11 implements Runnable {
    private final Runnable arg$1;
    private final String arg$2;

    private Controls$$Lambda$11(Runnable runnable, String str) {
        this.arg$1 = runnable;
        this.arg$2 = str;
    }

    public static Runnable lambdaFactory$(Runnable runnable, String str) {
        return new Controls$$Lambda$11(runnable, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.lambda$write$12(this.arg$1, this.arg$2);
    }
}
