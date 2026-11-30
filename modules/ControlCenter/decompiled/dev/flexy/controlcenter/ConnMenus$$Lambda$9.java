package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$9 implements Runnable {
    private static final ConnMenus$$Lambda$9 instance = new ConnMenus$$Lambda$9();

    private ConnMenus$$Lambda$9() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.changed();
    }
}
