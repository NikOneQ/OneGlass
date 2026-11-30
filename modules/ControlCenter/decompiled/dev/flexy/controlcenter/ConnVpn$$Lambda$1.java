package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnVpn$$Lambda$1 implements Runnable {
    private final boolean arg$1;

    private ConnVpn$$Lambda$1(boolean z) {
        this.arg$1 = z;
    }

    public static Runnable lambdaFactory$(boolean z) {
        return new ConnVpn$$Lambda$1(z);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnVpn.lambda$pollAndPost$1(this.arg$1);
    }
}
