package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$34 implements Runnable {
    private final boolean arg$1;

    private ConnMenus$$Lambda$34(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnMenus$$Lambda$34(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setMobileData(this.arg$1);
    }
}
