package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnWifi;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$$Lambda$5 implements Runnable {
    private final ConnWifi.Net arg$1;

    private ConnWifi$$Lambda$5(ConnWifi.Net net) {
        this.arg$1 = net;
    }

    public static Runnable lambdaFactory$(ConnWifi.Net net) {
        return new ConnWifi$$Lambda$5(net);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.openSettings(this.arg$1);
    }
}
