package dev.flexy.controlcenter;

import android.os.Handler;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$7 implements Runnable {
    private final boolean arg$1;
    private final Handler arg$2;

    private FocusModes$$Lambda$7(boolean z, Handler handler) {
        this.arg$1 = z;
        this.arg$2 = handler;
    }

    public static Runnable lambdaFactory$(boolean z, Handler handler) {
        return new FocusModes$$Lambda$7(z, handler);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusModes.lambda$dndFallback$9(this.arg$1, this.arg$2);
    }
}
