package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.GlassSlider;

final /* synthetic */ class SettingsActivity$$Lambda$9 implements GlassSlider.Listener {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$9(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static GlassSlider.Listener lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$9(settingsActivity);
    }

    @Override // com.monotonnoe.oneglass.engine.GlassSlider.Listener
    public void onChanged(int i, boolean z) {
        SettingsActivity.lam$buildHome$9(this.arg$1, i, z);
    }
}
