package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$3 implements Runnable {
    private static final ConnMenus$$Lambda$3 instance = new ConnMenus$$Lambda$3();

    private ConnMenus$$Lambda$3() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.stop();
    }
}
