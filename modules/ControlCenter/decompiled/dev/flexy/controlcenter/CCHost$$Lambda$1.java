package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$1 implements Runnable {
    private static final CCHost$$Lambda$1 instance = new CCHost$$Lambda$1();

    private CCHost$$Lambda$1() {
    }

    @Override // java.lang.Runnable
    public void run() {
        CCHost.keyguardChanged();
    }
}
