package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$20 implements Runnable {
    private final boolean arg$1;

    private ConnMenus$$Lambda$20(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnMenus$$Lambda$20(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setAirplane(this.arg$1);
    }
}
