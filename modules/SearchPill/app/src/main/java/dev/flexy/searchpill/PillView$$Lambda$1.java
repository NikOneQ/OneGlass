package dev.flexy.searchpill;

final /* synthetic */ class PillView$$Lambda$1 implements Runnable {
    private final PillView arg$1;

    private PillView$$Lambda$1(PillView pillView) {
        this.arg$1 = pillView;
    }

    public static Runnable lambdaFactory$(PillView pillView) {
        return new PillView$$Lambda$1(pillView);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.showDots(false);
    }
}
