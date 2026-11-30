package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$7 implements SafeHook.Body {
    private static final CCHost$$Lambda$7 instance = new CCHost$$Lambda$7();

    private CCHost$$Lambda$7() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        CCHost.lambda$installHooks$11(methodHookParam);
    }
}
