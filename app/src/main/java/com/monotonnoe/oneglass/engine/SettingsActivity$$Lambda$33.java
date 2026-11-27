package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$33 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$33(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$33(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$buildBackup$34(this.arg$1);
    }
}
