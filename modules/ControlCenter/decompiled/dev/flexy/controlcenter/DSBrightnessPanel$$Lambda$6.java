package dev.flexy.controlcenter;

import dev.flexy.controlcenter.DSSliderPanel;

/* loaded from: classes.dex */
final /* synthetic */ class DSBrightnessPanel$$Lambda$6 implements DSSliderPanel.Action {
    private static final DSBrightnessPanel$$Lambda$6 instance = new DSBrightnessPanel$$Lambda$6();

    private DSBrightnessPanel$$Lambda$6() {
    }

    @Override // dev.flexy.controlcenter.DSSliderPanel.Action
    public void run(CCView cCView, DSSliderPanel.Button button) {
        DSState.toggleEye();
    }
}
