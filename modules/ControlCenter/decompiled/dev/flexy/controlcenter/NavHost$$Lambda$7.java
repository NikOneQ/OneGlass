package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class NavHost$$Lambda$7 implements Runnable {
    private final NavHost arg$1;

    private NavHost$$Lambda$7(NavHost navHost) {
        this.arg$1 = navHost;
    }

    public static Runnable lambdaFactory$(NavHost navHost) {
        return new NavHost$$Lambda$7(navHost);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.showOnlyTop();
    }
}
