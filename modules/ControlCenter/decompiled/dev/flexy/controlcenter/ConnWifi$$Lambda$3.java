package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnWifi;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$$Lambda$3 implements Runnable {
    private final ConnWifi.Net arg$1;
    private final Object arg$2;

    private ConnWifi$$Lambda$3(ConnWifi.Net net, Object obj) {
        this.arg$1 = net;
        this.arg$2 = obj;
    }

    public static Runnable lambdaFactory$(ConnWifi.Net net, Object obj) {
        return new ConnWifi$$Lambda$3(net, obj);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.lambda$join$3(this.arg$1, this.arg$2);
    }
}
