package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnectivityModule$$Lambda$1 implements Runnable {
    private final boolean arg$1;

    private ConnectivityModule$$Lambda$1(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnectivityModule$$Lambda$1(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setAirplane(this.arg$1);
    }
}
