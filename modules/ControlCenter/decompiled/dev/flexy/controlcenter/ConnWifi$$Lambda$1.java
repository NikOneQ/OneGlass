package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$$Lambda$1 implements Runnable {
    private final int arg$1;

    private ConnWifi$$Lambda$1(int i) {
        this.arg$1 = i;
    }

    public static Runnable lambdaFactory$(int i) {
        return new ConnWifi$$Lambda$1(i);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.lambda$poll$0(this.arg$1);
    }
}
