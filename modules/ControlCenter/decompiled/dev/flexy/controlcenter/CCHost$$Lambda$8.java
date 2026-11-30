package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$8 implements SafeHook.Body {
    private static final CCHost$$Lambda$8 instance = new CCHost$$Lambda$8();

    private CCHost$$Lambda$8() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        CCHost.lambda$installHooks$12(methodHookParam);
    }
}
