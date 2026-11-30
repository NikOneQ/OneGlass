package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$4 implements SafeHook.Body {
    private static final CCHost$$Lambda$4 instance = new CCHost$$Lambda$4();

    private CCHost$$Lambda$4() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        CCHost.lambda$installHooks$8(methodHookParam);
    }
}
