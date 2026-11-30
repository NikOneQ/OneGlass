package dev.flexy.controlcenter;

import android.graphics.Typeface;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchTimerPanel$$Lambda$1 implements Runnable {
    private final Typeface arg$1;

    private LaunchTimerPanel$$Lambda$1(Typeface typeface) {
        this.arg$1 = typeface;
    }

    public static Runnable lambdaFactory$(Typeface typeface) {
        return new LaunchTimerPanel$$Lambda$1(typeface);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchTimerPanel.lambda$makeLight$1(this.arg$1);
    }
}
