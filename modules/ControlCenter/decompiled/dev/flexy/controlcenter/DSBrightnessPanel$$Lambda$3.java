package dev.flexy.controlcenter;

import dev.flexy.controlcenter.DSSliderPanel;

/* loaded from: classes.dex */
final /* synthetic */ class DSBrightnessPanel$$Lambda$3 implements DSSliderPanel.Action {
    private static final DSBrightnessPanel$$Lambda$3 instance = new DSBrightnessPanel$$Lambda$3();

    private DSBrightnessPanel$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel.Action
    public void run(CCView cCView, DSSliderPanel.Button button) {
        DSState.toggleDark();
    }
}
