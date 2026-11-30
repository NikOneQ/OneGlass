package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchActions$$Lambda$8 implements Runnable {
    private final Runnable arg$1;

    private LaunchActions$$Lambda$8(Runnable runnable) {
        this.arg$1 = runnable;
    }

    public static Runnable lambdaFactory$(Runnable runnable) {
        return new LaunchActions$$Lambda$8(runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.lambda$power$6(this.arg$1);
    }
}
