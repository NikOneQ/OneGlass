package dev.flexy.squarewidgets;

import android.view.View;

/* loaded from: classes.dex */
final /* synthetic */ class Entry$$Lambda$4 implements Runnable {
    private final View arg$1;

    private Entry$$Lambda$4(View view) {
        this.arg$1 = view;
    }

    public static Runnable lambdaFactory$(View view) {
        return new Entry$$Lambda$4(view);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.requestLayout();
    }
}
