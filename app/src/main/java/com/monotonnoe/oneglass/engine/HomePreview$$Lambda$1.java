package com.monotonnoe.oneglass.engine;

import android.view.View;

final /* synthetic */ class HomePreview$$Lambda$1 implements View.OnClickListener {
    private final Runnable arg$1;

    private HomePreview$$Lambda$1(Runnable runnable) {
        this.arg$1 = runnable;
    }

    public static View.OnClickListener lambdaFactory$(Runnable runnable) {
        return new HomePreview$$Lambda$1(runnable);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.arg$1.run();
    }
}
