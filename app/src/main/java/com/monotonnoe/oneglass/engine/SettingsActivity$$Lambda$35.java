package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.engine.GlassSlider;
import com.monotonnoe.oneglass.engine.Rows;

final /* synthetic */ class SettingsActivity$$Lambda$35 implements GlassSlider.Listener {
    private final SettingsActivity arg$1;
    private final int arg$2;
    private final Rows.SliderCell arg$3;
    private final int arg$4;

    private SettingsActivity$$Lambda$35(SettingsActivity settingsActivity, int i, Rows.SliderCell sliderCell, int i2) {
        this.arg$1 = settingsActivity;
        this.arg$2 = i;
        this.arg$3 = sliderCell;
        this.arg$4 = i2;
    }

    public static GlassSlider.Listener lambdaFactory$(SettingsActivity settingsActivity, int i, Rows.SliderCell sliderCell, int i2) {
        return new SettingsActivity$$Lambda$35(settingsActivity, i, sliderCell, i2);
    }

    @Override // com.monotonnoe.oneglass.engine.GlassSlider.Listener
    public void onChanged(int i, boolean z) {
        SettingsActivity.lam$slider$36(this.arg$1, this.arg$2, this.arg$3, this.arg$4, i, z);
    }
}
