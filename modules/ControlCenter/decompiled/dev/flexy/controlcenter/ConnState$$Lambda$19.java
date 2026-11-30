package dev.flexy.controlcenter;

import java.util.List;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$19 implements Runnable {
    private final List arg$1;
    private final int arg$2;
    private final String arg$3;
    private final int arg$4;
    private final int arg$5;

    private ConnState$$Lambda$19(List list, int i, String str, int i2, int i3) {
        this.arg$1 = list;
        this.arg$2 = i;
        this.arg$3 = str;
        this.arg$4 = i2;
        this.arg$5 = i3;
    }

    public static Runnable lambdaFactory$(List list, int i, String str, int i2, int i3) {
        return new ConnState$$Lambda$19(list, i, str, i2, i3);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$readBackground$5(this.arg$1, this.arg$2, this.arg$3, this.arg$4, this.arg$5);
    }
}
