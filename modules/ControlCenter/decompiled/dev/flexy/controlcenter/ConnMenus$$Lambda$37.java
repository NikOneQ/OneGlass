package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnBluetooth;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$37 implements Runnable {
    private final ConnBluetooth.Dev arg$1;

    private ConnMenus$$Lambda$37(ConnBluetooth.Dev dev2) {
        this.arg$1 = dev2;
    }

    public static Runnable lambdaFactory$(ConnBluetooth.Dev dev2) {
        return new ConnMenus$$Lambda$37(dev2);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnBluetooth.toggle(this.arg$1);
    }
}
