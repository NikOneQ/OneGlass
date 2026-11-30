package dev.flexy.controlcenter;

import android.graphics.Typeface;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchTimerPanel$$Lambda$2 implements Runnable {
    private final Typeface arg$1;
    private final Typeface arg$2;

    private LaunchTimerPanel$$Lambda$2(Typeface typeface, Typeface typeface2) {
        this.arg$1 = typeface;
        this.arg$2 = typeface2;
    }

    public static Runnable lambdaFactory$(Typeface typeface, Typeface typeface2) {
        return new LaunchTimerPanel$$Lambda$2(typeface, typeface2);
    }

    @Override // java.lang.Runnable
    public void run() {
        LaunchTimerPanel.lambda$makeLight$0(this.arg$1, this.arg$2);
    }
}
