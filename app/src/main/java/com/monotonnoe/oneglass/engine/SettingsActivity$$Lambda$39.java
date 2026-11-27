package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$39 implements Runnable {
    private final SettingsActivity arg$1;
    private final int arg$2;
    private final int arg$3;

    private SettingsActivity$$Lambda$39(SettingsActivity settingsActivity, int i, int i2) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
        this.arg$3 = i2;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, int i, int i2) {
        return new SettingsActivity$$Lambda$39(settingsActivity, i, i2);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$symbolRow$42(this.arg$1, this.arg$2, this.arg$3);
    }
}
