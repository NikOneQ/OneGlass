package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$37 implements Runnable {
    private static final CtlControls$$Lambda$37 instance = new CtlControls$$Lambda$37();

    private CtlControls$$Lambda$37() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchActions.createAlarm();
    }
}
