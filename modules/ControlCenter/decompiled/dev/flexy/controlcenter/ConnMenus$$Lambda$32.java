package dev.flexy.controlcenter;

import dev.flexy.controlcenter.ConnState;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$32 implements Runnable {
    private final ConnState.Sim arg$1;

    private ConnMenus$$Lambda$32(ConnState.Sim sim) {
        this.arg$1 = sim;
    }

    public static Runnable lambdaFactory$(ConnState.Sim sim) {
        return new ConnMenus$$Lambda$32(sim);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnMenus.lambda$cellular$19(this.arg$1);
    }
}
