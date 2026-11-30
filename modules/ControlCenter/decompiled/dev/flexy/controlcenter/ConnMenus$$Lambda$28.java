package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$28 implements Runnable {
    private static final ConnMenus$$Lambda$28 instance = new ConnMenus$$Lambda$28();

    private ConnMenus$$Lambda$28() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.toggleHotspot();
    }
}
