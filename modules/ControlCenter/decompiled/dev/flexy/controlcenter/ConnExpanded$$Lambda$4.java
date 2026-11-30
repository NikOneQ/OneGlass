package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnExpanded$$Lambda$4 implements Runnable {
    private final boolean arg$1;

    private ConnExpanded$$Lambda$4(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnExpanded$$Lambda$4(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setBluetooth(this.arg$1);
    }
}
