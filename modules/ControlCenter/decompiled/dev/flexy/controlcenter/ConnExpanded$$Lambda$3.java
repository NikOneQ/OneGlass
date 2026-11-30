package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnExpanded$$Lambda$3 implements Runnable {
    private final boolean arg$1;

    private ConnExpanded$$Lambda$3(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnExpanded$$Lambda$3(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setWifi(this.arg$1);
    }
}
