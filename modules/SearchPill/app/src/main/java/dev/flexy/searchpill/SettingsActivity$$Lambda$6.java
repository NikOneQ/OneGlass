package dev.flexy.searchpill;

import dev.flexy.uikit.GlassSlider;

final /* synthetic */ class SettingsActivity$$Lambda$6 implements GlassSlider.Listener {
    private final SettingsActivity arg$1;
    private final int arg$2;

    private SettingsActivity$$Lambda$6(SettingsActivity settingsActivity, int i) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
    }

    public static GlassSlider.Listener lambdaFactory$(SettingsActivity settingsActivity, int i) {
        return new SettingsActivity$$Lambda$6(settingsActivity, i);
    }

    @Override // dev.flexy.uikit.GlassSlider.Listener
    public void onChanged(int i, boolean z) {
        SettingsActivity.lam$slider$3(this.arg$1, this.arg$2, i, z);
    }
}
