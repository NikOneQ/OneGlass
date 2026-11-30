package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class LegacyQs$$Lambda$2 implements SafeHook.Body {
    private static final LegacyQs$$Lambda$2 instance = new LegacyQs$$Lambda$2();

    private LegacyQs$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        LegacyQs.lambda$installHooks$1(methodHookParam);
    }
}
