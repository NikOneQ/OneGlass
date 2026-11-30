package dev.flexy.uikit;

final /* synthetic */ class SettingsScreen$$Lambda$1 implements Runnable {
    private final Page arg$1;
    private final int arg$2;

    private SettingsScreen$$Lambda$1(Page page, int i) {
        this.arg$1 = page;
        this.arg$2 = i;
    }

    public static Runnable lambdaFactory$(Page page, int i) {
        return new SettingsScreen$$Lambda$1(page, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.scroll.scrollTo(0, this.arg$2);
    }
}
