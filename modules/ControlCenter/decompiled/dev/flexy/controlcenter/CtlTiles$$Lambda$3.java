package dev.flexy.controlcenter;

import java.util.Map;

/* loaded from: classes.dex */
final /* synthetic */ class CtlTiles$$Lambda$3 implements Runnable {
    private final Map arg$1;

    private CtlTiles$$Lambda$3(Map map) {
        this.arg$1 = map;
    }

    public static Runnable lambdaFactory$(Map map) {
        return new CtlTiles$$Lambda$3(map);
    }

    @Override // java.lang.Runnable
    public void run() {
        CtlTiles.lambda$scan$1(this.arg$1);
    }
}
