package dev.flexy.controlcenter;

import dev.flexy.controlcenter.Controls;

/* loaded from: classes.dex */
final /* synthetic */ class FocusModes$$Lambda$1 implements Controls.Listener {
    private static final FocusModes$$Lambda$1 instance = new FocusModes$$Lambda$1();

    private FocusModes$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.Controls.Listener
    public void onControlsChanged() {
        FocusModes.lambda$install$0();
    }
}
