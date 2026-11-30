package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$1 implements Runnable {
    private final boolean arg$1;

    private TileDirect$$Lambda$1(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new TileDirect$$Lambda$1(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setWifi(this.arg$1);
    }
}
