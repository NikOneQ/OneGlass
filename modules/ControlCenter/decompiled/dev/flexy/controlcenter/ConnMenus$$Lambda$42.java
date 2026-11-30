package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnWifi;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$42 implements Runnable {
    private final ConnWifi.Net arg$1;
    private final ConnMenu arg$2;

    private ConnMenus$$Lambda$42(ConnWifi.Net net, ConnMenu connMenu) {
        this.arg$1 = net;
        this.arg$2 = connMenu;
    }

    public static Runnable lambdaFactory$(ConnWifi.Net net, ConnMenu connMenu) {
        return new ConnMenus$$Lambda$42(net, connMenu);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnMenus.lambda$wifi$3(this.arg$1, this.arg$2);
    }
}
