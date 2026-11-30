package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusModes;

/* loaded from: classes.dex */
final /* synthetic */ class FocusRoutines$$Lambda$3 implements Runnable {
    private final FocusModes.Mode arg$1;

    private FocusRoutines$$Lambda$3(FocusModes.Mode mode) {
        this.arg$1 = mode;
    }

    public static Runnable lambdaFactory$(FocusModes.Mode mode) {
        return new FocusRoutines$$Lambda$3(mode);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusRoutines.lambda$write$6(this.arg$1);
    }
}
