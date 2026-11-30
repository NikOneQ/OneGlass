package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchActions$$Lambda$2 implements Runnable {
    private final Runnable arg$1;

    private LaunchActions$$Lambda$2(Runnable runnable) {
        this.arg$1 = runnable;
    }

    public static Runnable lambdaFactory$(Runnable runnable) {
        return new LaunchActions$$Lambda$2(runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.lambda$afterUnlock$1(this.arg$1);
    }
}
