package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final /* synthetic */ class SettingsActivity$$Lambda$2 implements Runnable {
    private final Page arg$1;
    private final int arg$2;

    private SettingsActivity$$Lambda$2(Page page, int i) {
        this.arg$1 = page;
        this.arg$2 = i;
    }

    public static Runnable lambdaFactory$(Page page, int i) {
        return new SettingsActivity$$Lambda$2(page, i);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lambda$rebuild$1(this.arg$1, this.arg$2);
    }
}
