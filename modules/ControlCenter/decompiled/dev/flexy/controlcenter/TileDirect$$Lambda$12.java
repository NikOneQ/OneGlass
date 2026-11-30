package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$12 implements Runnable {
    private final Object arg$1;

    private TileDirect$$Lambda$12(Object obj) {
        this.arg$1 = obj;
    }

    public static Runnable lambdaFactory$(Object obj) {
        return new TileDirect$$Lambda$12(obj);
    }

    @Override // java.lang.Runnable
    public void run() {
        TileDirect.lambda$eyeComfortOn$12(this.arg$1);
    }
}
