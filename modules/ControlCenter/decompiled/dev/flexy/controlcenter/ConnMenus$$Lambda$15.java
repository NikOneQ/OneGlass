package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class ConnMenus$$Lambda$15 implements Runnable {
    private final int arg$1;

    private ConnMenus$$Lambda$15(int i) {
        this.arg$1 = i;
    }

    public static Runnable lambdaFactory$(int i) {
        return new ConnMenus$$Lambda$15(i);
    }

    @Override // java.lang.Runnable
    public void run() {
        ConnState.setQuickShare(this.arg$1);
    }
}
