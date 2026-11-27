package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.GlassSegmented;

final /* synthetic */ class SettingsActivity$$Lambda$10 implements GlassSegmented.Listener {
    private final SettingsActivity arg$1;

    private SettingsActivity$$Lambda$10(SettingsActivity settingsActivity) {
        this.arg$1 = settingsActivity;
    }

    public static GlassSegmented.Listener lambdaFactory$(SettingsActivity settingsActivity) {
        return new SettingsActivity$$Lambda$10(settingsActivity);
    }

    @Override // com.monotonnoe.oneglass.engine.GlassSegmented.Listener
    public void onSelected(int i) {
        SettingsActivity.lam$buildHome$10(this.arg$1, i);
    }
}
