package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchActions$$Lambda$7 implements Runnable {
    private final Object arg$1;
    private final boolean arg$2;
    private final Runnable arg$3;

    private LaunchActions$$Lambda$7(Object obj, boolean z, Runnable runnable) {
        this.arg$1 = obj;
        this.arg$2 = z;
        this.arg$3 = runnable;
    }

    public static Runnable lambdaFactory$(Object obj, boolean z, Runnable runnable) {
        return new LaunchActions$$Lambda$7(obj, z, runnable);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.lambda$power$7(this.arg$1, this.arg$2, this.arg$3);
    }
}
