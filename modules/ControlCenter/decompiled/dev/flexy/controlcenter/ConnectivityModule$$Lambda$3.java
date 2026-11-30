package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnectivityModule$$Lambda$3 implements Runnable {
    private final boolean arg$1;

    private ConnectivityModule$$Lambda$3(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnectivityModule$$Lambda$3(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setBluetooth(this.arg$1);
    }
}
