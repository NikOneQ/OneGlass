package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$3 implements SafeHook.Body {
    private static final CCHost$$Lambda$3 instance = new CCHost$$Lambda$3();

    private CCHost$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        CCHost.lambda$installHooks$7(methodHookParam);
    }
}
