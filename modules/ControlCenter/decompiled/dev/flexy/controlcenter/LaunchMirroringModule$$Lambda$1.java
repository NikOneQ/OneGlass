package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchMirroringModule$$Lambda$1 implements Runnable {
    private static final LaunchMirroringModule$$Lambda$1 instance = new LaunchMirroringModule$$Lambda$1();

    private LaunchMirroringModule$$Lambda$1() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchMirroringModule.ask();
    }
}
