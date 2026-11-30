package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnBluetooth$$Lambda$2 implements Runnable {
    private final Object arg$1;
    private final int arg$2;

    private ConnBluetooth$$Lambda$2(Object obj, int i) {
        this.arg$1 = obj;
        this.arg$2 = i;
    }

    public static Runnable lambdaFactory$(Object obj, int i) {
        return new ConnBluetooth$$Lambda$2(obj, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnBluetooth.lambda$read$2(this.arg$1, this.arg$2);
    }
}
