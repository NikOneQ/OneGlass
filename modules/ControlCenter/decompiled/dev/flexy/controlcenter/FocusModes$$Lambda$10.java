package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusModes;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$10 implements Runnable {
    private final int arg$1;
    private final FocusModes.Snapshot arg$2;

    private FocusModes$$Lambda$10(int i, FocusModes.Snapshot snapshot) {
        this.arg$1 = i;
        this.arg$2 = snapshot;
    }

    public static Runnable lambdaFactory$(int i, FocusModes.Snapshot snapshot) {
        return new FocusModes$$Lambda$10(i, snapshot);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusModes.lambda$static$6(this.arg$1, this.arg$2);
    }
}
