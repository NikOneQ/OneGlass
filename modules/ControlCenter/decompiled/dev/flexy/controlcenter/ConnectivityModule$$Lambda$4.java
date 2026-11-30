package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnectivityModule$$Lambda$4 implements Runnable {
    private final boolean arg$1;

    private ConnectivityModule$$Lambda$4(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnectivityModule$$Lambda$4(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setMobileData(this.arg$1);
    }
}
