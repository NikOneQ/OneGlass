package dev.flexy.controlcenter;

import android.view.View;

/* loaded from: classes.dex */
final /* synthetic */ class Rows$$Lambda$1 implements View.OnClickListener {
    private final Runnable arg$1;

    private Rows$$Lambda$1(Runnable runnable) {
        this.arg$1 = runnable;
    }

    public static View.OnClickListener lambdaFactory$(Runnable runnable) {
        return new Rows$$Lambda$1(runnable);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.arg$1.run();
    }
}
