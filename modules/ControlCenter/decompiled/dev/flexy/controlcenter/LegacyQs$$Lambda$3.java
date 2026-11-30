package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class LegacyQs$$Lambda$3 implements SafeHook.Body {
    private static final LegacyQs$$Lambda$3 instance = new LegacyQs$$Lambda$3();

    private LegacyQs$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        LegacyQs.lambda$hookSlide$2(methodHookParam);
    }
}
