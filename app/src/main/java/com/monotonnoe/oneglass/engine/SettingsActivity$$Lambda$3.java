package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$3 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$3(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$3(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.open(SettingsActivity.PAGE_HOME);
    }
}
