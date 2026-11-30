package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchMirroringModule$$Lambda$2 implements Runnable {
    private static final LaunchMirroringModule$$Lambda$2 instance = new LaunchMirroringModule$$Lambda$2();

    private LaunchMirroringModule$$Lambda$2() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchMirroringModule.publish(true);
    }
}
