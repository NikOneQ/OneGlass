package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnBluetooth$$Lambda$1 implements Runnable {
    private final int arg$1;

    private ConnBluetooth$$Lambda$1(int i) {
        this.arg$1 = i;
    }

    public static Runnable lambdaFactory$(int i) {
        return new ConnBluetooth$$Lambda$1(i);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnBluetooth.lambda$poll$0(this.arg$1);
    }
}
