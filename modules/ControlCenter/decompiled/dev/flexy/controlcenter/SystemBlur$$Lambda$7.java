package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class SystemBlur$$Lambda$7 implements Runnable {
    private static final SystemBlur$$Lambda$7 instance = new SystemBlur$$Lambda$7();

    private SystemBlur$$Lambda$7() {
    }

    @Override // java.lang.Runnable
    public void run() {
        SystemBlur.decide();
    }
}
