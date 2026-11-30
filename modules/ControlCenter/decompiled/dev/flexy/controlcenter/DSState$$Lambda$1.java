package dev.flexy.controlcenter;

import android.content.Context;
import android.os.Handler;

/* loaded from: classes.dex */
final /* synthetic */ class DSState$$Lambda$1 implements Runnable {
    private final Handler arg$1;
    private final Context arg$2;

    private DSState$$Lambda$1(Handler handler, Context context) {
        this.arg$1 = handler;
        this.arg$2 = context;
    }

    public static Runnable lambdaFactory$(Handler handler, Context context) {
        return new DSState$$Lambda$1(handler, context);
    }

    @Override // java.lang.Runnable
    public void run() {
        DSState.lambda$install$0(this.arg$1, this.arg$2);
    }
}
