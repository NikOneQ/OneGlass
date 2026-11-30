package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class SystemBlur$$Lambda$3 implements SafeHook.Body {
    private static final SystemBlur$$Lambda$3 instance = new SystemBlur$$Lambda$3();

    private SystemBlur$$Lambda$3() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        SystemBlur.lambda$installHooks$2(methodHookParam);
    }
}
