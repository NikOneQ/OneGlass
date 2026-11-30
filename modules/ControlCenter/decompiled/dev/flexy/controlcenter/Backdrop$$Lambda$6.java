package dev.flexy.controlcenter;

import java.util.concurrent.CountDownLatch;

/* loaded from: classes.dex */
final /* synthetic */ class Backdrop$$Lambda$6 implements Runnable {
    private final Object[] arg$1;
    private final int arg$2;
    private final CountDownLatch arg$3;

    private Backdrop$$Lambda$6(Object[] objArr, int i, CountDownLatch countDownLatch) {
        this.arg$1 = objArr;
        this.arg$2 = i;
        this.arg$3 = countDownLatch;
    }

    public static Runnable lambdaFactory$(Object[] objArr, int i, CountDownLatch countDownLatch) {
        return new Backdrop$$Lambda$6(objArr, i, countDownLatch);
    }

    @Override // java.lang.Runnable
    public void run() {
        Backdrop.lambda$aospCapture$5(this.arg$1, this.arg$2, this.arg$3);
    }
}
