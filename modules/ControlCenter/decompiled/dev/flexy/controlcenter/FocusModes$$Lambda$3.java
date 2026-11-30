package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusModes;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$3 implements Runnable {
    private final long arg$1;
    private final FocusModes.Mode arg$2;

    private FocusModes$$Lambda$3(long j, FocusModes.Mode mode) {
        this.arg$1 = j;
        this.arg$2 = mode;
    }

    public static Runnable lambdaFactory$(long j, FocusModes.Mode mode) {
        return new FocusModes$$Lambda$3(j, mode);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusModes.lambda$activate$2(this.arg$1, this.arg$2);
    }
}
