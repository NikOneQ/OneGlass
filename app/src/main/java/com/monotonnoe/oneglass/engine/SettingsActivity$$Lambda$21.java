package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$21 implements Runnable {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$21(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$21(settingsActivity);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.arg$1.pickFont(5);
    }
}
