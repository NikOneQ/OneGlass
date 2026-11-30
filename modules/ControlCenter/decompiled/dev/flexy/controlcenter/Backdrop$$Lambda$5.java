package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Backdrop;

/* loaded from: classes.dex */
final /* synthetic */ class Backdrop$$Lambda$5 implements Runnable {
    private final int arg$1;
    private final Backdrop.Snapshot arg$2;

    private Backdrop$$Lambda$5(int i, Backdrop.Snapshot snapshot) {
        this.arg$1 = i;
        this.arg$2 = snapshot;
    }

    public static Runnable lambdaFactory$(int i, Backdrop.Snapshot snapshot) {
        return new Backdrop$$Lambda$5(i, snapshot);
    }

    @Override // java.lang.Runnable
    public void run() {
        Backdrop.lambda$edgeDrain$4(this.arg$1, this.arg$2);
    }
}
