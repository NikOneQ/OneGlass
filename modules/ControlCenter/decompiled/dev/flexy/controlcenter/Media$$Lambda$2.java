package dev.flexy.controlcenter;

import android.os.Handler;

/* loaded from: classes.dex */
final /* synthetic */ class Media$$Lambda$2 implements Runnable {
    private final Handler arg$1;
    private final int arg$2;
    private final int arg$3;

    private Media$$Lambda$2(Handler handler, int i, int i2) {
        this.arg$1 = handler;
        this.arg$2 = i;
        this.arg$3 = i2;
    }

    public static Runnable lambdaFactory$(Handler handler, int i, int i2) {
        return new Media$$Lambda$2(handler, i, i2);
    }

    @Override // java.lang.Runnable
    public void run() {
        Media.lambda$pick$2(this.arg$1, this.arg$2, this.arg$3);
    }
}
