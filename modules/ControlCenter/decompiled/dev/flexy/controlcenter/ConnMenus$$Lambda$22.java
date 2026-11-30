package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$22 implements Runnable {
    private static final ConnMenus$$Lambda$22 instance = new ConnMenus$$Lambda$22();

    private ConnMenus$$Lambda$22() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.toggleNfc();
    }
}
