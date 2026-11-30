package dev.flexy.controlcenter;

import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class ConnBluetooth$$Lambda$4 implements Runnable {
    private final int arg$1;
    private final List arg$2;

    private ConnBluetooth$$Lambda$4(int i, List list) {
        this.arg$1 = i;
        this.arg$2 = list;
    }

    public static Runnable lambdaFactory$(int i, List list) {
        return new ConnBluetooth$$Lambda$4(i, list);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnBluetooth.lambda$read$1(this.arg$1, this.arg$2);
    }
}
