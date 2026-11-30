package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$39 implements Runnable {
    private final boolean arg$1;

    private ConnMenus$$Lambda$39(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnMenus$$Lambda$39(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setBluetooth(this.arg$1);
    }
}
