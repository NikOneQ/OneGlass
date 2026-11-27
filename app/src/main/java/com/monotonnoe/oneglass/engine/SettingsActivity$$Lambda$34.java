package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.GlassToggle;

final /* synthetic */ class SettingsActivity$$Lambda$34 implements GlassToggle.Listener {
    private final SettingsActivity arg$1;
    private final int arg$2;

    private SettingsActivity$$Lambda$34(SettingsActivity settingsActivity, int i) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
    }

    public static GlassToggle.Listener lambdaFactory$(SettingsActivity settingsActivity, int i) {
        return new SettingsActivity$$Lambda$34(settingsActivity, i);
    }

    @Override // com.monotonnoe.oneglass.engine.GlassToggle.Listener
    public void onChanged(boolean z) {
        SettingsActivity.lam$toggle$35(this.arg$1, this.arg$2, z);
    }
}
