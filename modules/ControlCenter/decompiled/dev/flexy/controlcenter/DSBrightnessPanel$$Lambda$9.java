package dev.flexy.controlcenter;

import dev.flexy.controlcenter.DSSliderPanel;

/* loaded from: classes.dex */
final /* synthetic */ class DSBrightnessPanel$$Lambda$9 implements DSSliderPanel.Action {
    private static final DSBrightnessPanel$$Lambda$9 instance = new DSBrightnessPanel$$Lambda$9();

    private DSBrightnessPanel$$Lambda$9() {
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel.Action
    public void run(CCView cCView, DSSliderPanel.Button button) {
        DSState.toggleAuto();
    }
}
