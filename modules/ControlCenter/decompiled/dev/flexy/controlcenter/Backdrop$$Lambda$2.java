package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Backdrop;

/* loaded from: classes.dex */
final /* synthetic */ class Backdrop$$Lambda$2 implements Runnable {
    private final int arg$1;
    private final Backdrop.Snapshot arg$2;

    private Backdrop$$Lambda$2(int i, Backdrop.Snapshot snapshot) {
        this.arg$1 = i;
        this.arg$2 = snapshot;
    }

    public static Runnable lambdaFactory$(int i, Backdrop.Snapshot snapshot) {
        return new Backdrop$$Lambda$2(i, snapshot);
    }

    @Override // java.lang.Runnable
    public void run() {
        Backdrop.lambda$drain$1(this.arg$1, this.arg$2);
    }
}
