package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureFocus$$Lambda$2 implements SafeHook.Body {
    private static final FeatureFocus$$Lambda$2 instance = new FeatureFocus$$Lambda$2();

    private FeatureFocus$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        FocusModes.changed();
    }
}
