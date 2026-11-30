package dev.flexy.controlcenter;

import android.content.Context;

/* loaded from: classes.dex */
final /* synthetic */ class Symbols$$Lambda$1 implements Runnable {
    private final Context arg$1;

    private Symbols$$Lambda$1(Context context) {
        this.arg$1 = context;
    }

    public static Runnable lambdaFactory$(Context context) {
        return new Symbols$$Lambda$1(context);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.handler().post(Symbols$$Lambda$2.lambdaFactory$(Symbols.query(r0), this.arg$1));
    }
}
