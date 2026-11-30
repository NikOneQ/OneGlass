package dev.flexy.controlcenter;

import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$$Lambda$6 implements Runnable {
    private final int arg$1;
    private final List arg$2;

    private ConnWifi$$Lambda$6(int i, List list) {
        this.arg$1 = i;
        this.arg$2 = list;
    }

    public static Runnable lambdaFactory$(int i, List list) {
        return new ConnWifi$$Lambda$6(i, list);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.lambda$readScanResults$1(this.arg$1, this.arg$2);
    }
}
