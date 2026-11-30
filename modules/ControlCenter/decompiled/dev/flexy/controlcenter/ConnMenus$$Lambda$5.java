package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$5 implements Runnable {
    private static final ConnMenus$$Lambda$5 instance = new ConnMenus$$Lambda$5();

    private ConnMenus$$Lambda$5() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnBluetooth.start();
    }
}
