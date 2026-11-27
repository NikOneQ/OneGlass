package com.monotonnoe.oneglass.engine;

final /* synthetic */ class LockButtons$$Lambda$3 implements Runnable {
    static final LockButtons$$Lambda$3 instance = new LockButtons$$Lambda$3();

    private LockButtons$$Lambda$3() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LockScreenDiag.report();
    }
}
