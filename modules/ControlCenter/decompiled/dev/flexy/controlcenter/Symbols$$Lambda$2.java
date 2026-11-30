package dev.flexy.controlcenter;

import android.content.Context;
import dev.flexy.controlcenter.Symbols;

/* loaded from: classes.dex */
final /* synthetic */ class Symbols$$Lambda$2 implements Runnable {
    private final Symbols.Row arg$1;
    private final Context arg$2;

    private Symbols$$Lambda$2(Symbols.Row row, Context context) {
        this.arg$1 = row;
        this.arg$2 = context;
    }

    public static Runnable lambdaFactory$(Symbols.Row row, Context context) {
        return new Symbols$$Lambda$2(row, context);
    }

    @Override // java.lang.Runnable
    public void run() {
        Symbols.lambda$retry$0(this.arg$1, this.arg$2);
    }
}
