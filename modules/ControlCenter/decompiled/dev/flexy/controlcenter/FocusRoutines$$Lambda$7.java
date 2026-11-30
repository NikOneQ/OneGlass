package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusRoutines;

/* loaded from: classes.dex */
final /* synthetic */ class FocusRoutines$$Lambda$7 implements Runnable {
    private final FocusRoutines.Item arg$1;

    private FocusRoutines$$Lambda$7(FocusRoutines.Item item) {
        this.arg$1 = item;
    }

    public static Runnable lambdaFactory$(FocusRoutines.Item item) {
        return new FocusRoutines$$Lambda$7(item);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusRoutines.lambda$send$13(this.arg$1);
    }
}
