package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class SystemBlur$$Lambda$5 implements Runnable {
    private static final SystemBlur$$Lambda$5 instance = new SystemBlur$$Lambda$5();

    private SystemBlur$$Lambda$5() {
    }

    @Override // java.lang.Runnable
    public void run() {
        SystemBlur.refresh();
    }
}
