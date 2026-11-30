package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class SystemBlur$$Lambda$2 implements SafeHook.Body {
    private static final SystemBlur$$Lambda$2 instance = new SystemBlur$$Lambda$2();

    private SystemBlur$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        SystemBlur.lambda$installHooks$1(methodHookParam);
    }
}
