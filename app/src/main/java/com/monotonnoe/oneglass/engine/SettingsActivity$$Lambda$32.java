package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$32 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$32(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$32(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$buildBackup$33(this.arg$1);
    }
}
