package dev.flexy.controlcenter;

import dev.flexy.controlcenter.FocusRoutines;

/* loaded from: classes.dex */
final /* synthetic */ class FocusRoutines$$Lambda$10 implements Runnable {
    private final FocusRoutines.Item arg$1;

    private FocusRoutines$$Lambda$10(FocusRoutines.Item item) {
        this.arg$1 = item;
    }

    public static Runnable lambdaFactory$(FocusRoutines.Item item) {
        return new FocusRoutines$$Lambda$10(item);
    }

    @Override // java.lang.Runnable
    public void run() {
        FocusRoutines.lambda$write$7(this.arg$1);
    }
}
