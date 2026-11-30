package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$11 implements Runnable {
    private final boolean arg$1;
    private final Object arg$2;

    private TileDirect$$Lambda$11(boolean z, Object obj) {
        this.arg$1 = z;
        this.arg$2 = obj;
    }

    public static Runnable lambdaFactory$(boolean z, Object obj) {
        return new TileDirect$$Lambda$11(z, obj);
    }

    @Override // java.lang.Runnable
    public void run() {
        TileDirect.lambda$eyeComfortOn$13(this.arg$1, this.arg$2);
    }
}
