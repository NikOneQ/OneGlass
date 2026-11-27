package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$12 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$12(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$12(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.customTint();
    }
}
