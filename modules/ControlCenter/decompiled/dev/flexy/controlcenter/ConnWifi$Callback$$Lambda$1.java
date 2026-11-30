package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnWifi;
import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$Callback$$Lambda$1 implements Runnable {
    private final int arg$1;
    private final List arg$2;

    private ConnWifi$Callback$$Lambda$1(int i, List list) {
        this.arg$1 = i;
        this.arg$2 = list;
    }

    public static Runnable lambdaFactory$(int i, List list) {
        return new ConnWifi$Callback$$Lambda$1(i, list);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.Callback.lambda$invoke$0(this.arg$1, this.arg$2);
    }
}
