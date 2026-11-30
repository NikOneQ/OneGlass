package dev.flexy.controlcenter;

import android.content.Context;
import android.content.Intent;

/* loaded from: classes.dex */
final /* synthetic */ class ShotGate$$Lambda$3 implements Runnable {
    private final Context arg$1;
    private final Intent arg$2;

    private ShotGate$$Lambda$3(Context context, Intent intent) {
        this.arg$1 = context;
        this.arg$2 = intent;
    }

    public static Runnable lambdaFactory$(Context context, Intent intent) {
        return new ShotGate$$Lambda$3(context, intent);
    }

    @Override // java.lang.Runnable
    public void run() {
        ShotGate.lambda$static$3(this.arg$1, this.arg$2);
    }
}
