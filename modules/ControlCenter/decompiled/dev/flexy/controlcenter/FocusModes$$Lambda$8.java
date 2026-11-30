package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusModes;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$8 implements Runnable {
    private final FocusModes.Mode arg$1;

    private FocusModes$$Lambda$8(FocusModes.Mode mode) {
        this.arg$1 = mode;
    }

    public static Runnable lambdaFactory$(FocusModes.Mode mode) {
        return new FocusModes$$Lambda$8(mode);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusModes.lambda$noWay$10(this.arg$1);
    }
}
