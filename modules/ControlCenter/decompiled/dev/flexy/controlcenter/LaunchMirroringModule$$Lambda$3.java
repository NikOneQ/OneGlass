package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchMirroringModule$$Lambda$3 implements Runnable {
    private static final LaunchMirroringModule$$Lambda$3 instance = new LaunchMirroringModule$$Lambda$3();

    private LaunchMirroringModule$$Lambda$3() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchMirroringModule.publish(false);
    }
}
