package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class Controls$$Lambda$18 implements Runnable {
    private final Controls.State arg$1;

    private Controls$$Lambda$18(Controls.State state) {
        this.arg$1 = state;
    }

    public static Runnable lambdaFactory$(Controls.State state) {
        return new Controls$$Lambda$18(state);
    }

    @Override // java.lang.Runnable
    public void run() {
        Controls.publishRead(this.arg$1);
    }
}
