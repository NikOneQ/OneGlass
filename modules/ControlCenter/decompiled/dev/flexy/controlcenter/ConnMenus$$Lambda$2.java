package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$2 implements Runnable {
    private static final ConnMenus$$Lambda$2 instance = new ConnMenus$$Lambda$2();

    private ConnMenus$$Lambda$2() {
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.start();
    }
}
