package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$4 implements Runnable {
    private final Object arg$1;
    private final boolean arg$2;
    private final Object arg$3;
    private final Object arg$4;

    private ConnState$$Lambda$4(Object obj, boolean z, Object obj2, Object obj3) {
        this.arg$1 = obj;
        this.arg$2 = z;
        this.arg$3 = obj2;
        this.arg$4 = obj3;
    }

    public static Runnable lambdaFactory$(Object obj, boolean z, Object obj2, Object obj3) {
        return new ConnState$$Lambda$4(obj, z, obj2, obj3);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.lambda$readBackground$6(this.arg$1, this.arg$2, this.arg$3, this.arg$4);
    }
}
