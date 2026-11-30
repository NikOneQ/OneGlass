package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$3 implements Runnable {
    private final boolean arg$1;

    private TileDirect$$Lambda$3(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new TileDirect$$Lambda$3(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.setAirplane(this.arg$1);
    }
}
