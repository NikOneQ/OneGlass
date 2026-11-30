package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnWifi$$Lambda$2 implements Runnable {
    private final int arg$1;
    private final String arg$2;

    private ConnWifi$$Lambda$2(int i, String str) {
        this.arg$1 = i;
        this.arg$2 = str;
    }

    public static Runnable lambdaFactory$(int i, String str) {
        return new ConnWifi$$Lambda$2(i, str);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnWifi.lambda$readScanResults$2(this.arg$1, this.arg$2);
    }
}
