package dev.flexy.controlcenter;

import android.content.Intent;

/* loaded from: classes.dex */
final /* synthetic */ class CtlControls$$Lambda$26 implements Runnable {
    private final Intent arg$1;

    private CtlControls$$Lambda$26(Intent intent) {
        this.arg$1 = intent;
    }

    public static Runnable lambdaFactory$(Intent intent) {
        return new CtlControls$$Lambda$26(intent);
    }

    @Override // java.lang.Runnable
    public void run() {
        CtlControls.lambda$magnifier$34(this.arg$1);
    }
}
