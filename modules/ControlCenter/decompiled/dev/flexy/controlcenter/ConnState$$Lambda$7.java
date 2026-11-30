package dev.flexy.controlcenter;

import java.util.concurrent.Executor;

/* loaded from: classes.dex */
final /* synthetic */ class ConnState$$Lambda$7 implements Executor {
    private static final ConnState$$Lambda$7 instance = new ConnState$$Lambda$7();

    private ConnState$$Lambda$7() {
    }

    @Override // java.util.concurrent.Executor
    public void execute(Runnable runnable) {
        runnable.run();
    }
}
