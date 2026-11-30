package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$25 implements Runnable {
    private static final ConnMenus$$Lambda$25 instance = new ConnMenus$$Lambda$25();

    private ConnMenus$$Lambda$25() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.toggleVpn();
    }
}
