package com.monotonnoe.oneglass.engine;

final /* synthetic */ class SettingsActivity$$Lambda$46 implements Runnable {
    private final SettingsActivity arg$1;
    private final boolean arg$2;

    private SettingsActivity$$Lambda$46(SettingsActivity settingsActivity, boolean z) {
        this.arg$1 = settingsActivity;
        this.arg$2 = z;
    }

    public static Runnable lambdaFactory$(SettingsActivity settingsActivity, boolean z) {
        return new SettingsActivity$$Lambda$46(settingsActivity, z);
    }

    @Override // java.lang.Runnable
    public void run() {
        SettingsActivity.lam$onActivityResult$39(this.arg$1, this.arg$2);
    }
}
