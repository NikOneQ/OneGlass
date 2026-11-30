package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$44 implements Runnable {
    private final boolean arg$1;

    private ConnMenus$$Lambda$44(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnMenus$$Lambda$44(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setWifi(this.arg$1);
    }
}
