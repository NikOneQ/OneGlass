package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$25 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$25(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$25(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.open(SettingsActivity.PAGE_LOCK_RIGHT);
    }
}
