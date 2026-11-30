package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnBluetooth$$Lambda$3 implements Runnable {
    private final boolean arg$1;
    private final Object arg$2;

    private ConnBluetooth$$Lambda$3(boolean z, Object obj) {
        this.arg$1 = z;
        this.arg$2 = obj;
    }

    public static Runnable lambdaFactory$(boolean z, Object obj) {
        return new ConnBluetooth$$Lambda$3(z, obj);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnBluetooth.lambda$toggle$3(this.arg$1, this.arg$2);
    }
}
