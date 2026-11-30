package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusModes;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$4 implements Runnable {
    private final FocusModes.Mode arg$1;
    private final boolean arg$2;

    private FocusModes$$Lambda$4(FocusModes.Mode mode, boolean z) {
        this.arg$1 = mode;
        this.arg$2 = z;
    }

    public static Runnable lambdaFactory$(FocusModes.Mode mode, boolean z) {
        return new FocusModes$$Lambda$4(mode, z);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusModes.lambda$deactivate$3(this.arg$1, this.arg$2);
    }
}
