package com.monotonnoe.oneglass.engine;

final /* synthetic */ class LockButtons$$Lambda$4 implements Runnable {
    static final LockButtons$$Lambda$4 instance = new LockButtons$$Lambda$4();

    private LockButtons$$Lambda$4() {
    }

    @Override // java.lang.Runnable
    public void run() {
        LockButtons.refresh();
    }
}
