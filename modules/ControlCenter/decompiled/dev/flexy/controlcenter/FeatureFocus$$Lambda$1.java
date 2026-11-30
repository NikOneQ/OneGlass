package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class FeatureFocus$$Lambda$1 implements SafeHook.Body {
    private static final FeatureFocus$$Lambda$1 instance = new FeatureFocus$$Lambda$1();

    private FeatureFocus$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        FocusModes.changed();
    }
}
