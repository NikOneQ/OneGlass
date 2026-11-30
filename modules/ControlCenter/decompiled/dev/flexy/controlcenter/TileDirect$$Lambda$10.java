package dev.flexy.controlcenter;

import android.os.Handler;

/* loaded from: classes.dex */
final /* synthetic */ class TileDirect$$Lambda$10 implements Runnable {
    private final Handler arg$1;
    private final Object arg$2;

    private TileDirect$$Lambda$10(Handler handler, Object obj) {
        this.arg$1 = handler;
        this.arg$2 = obj;
    }

    public static Runnable lambdaFactory$(Handler handler, Object obj) {
        return new TileDirect$$Lambda$10(handler, obj);
    }

    @Override // java.lang.Runnable
    public void run() {
        TileDirect.lambda$eyeComfortOn$14(this.arg$1, this.arg$2);
    }
}
