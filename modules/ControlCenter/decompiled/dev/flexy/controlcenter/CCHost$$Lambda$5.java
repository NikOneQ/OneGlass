package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.CCHost;

/* loaded from: classes.dex */
final /* synthetic */ class CCHost$$Lambda$5 implements CCHost.CtorBody {
    private static final CCHost$$Lambda$5 instance = new CCHost$$Lambda$5();

    private CCHost$$Lambda$5() {
    }

    @Override // dev.flexy.controlcenter.CCHost.CtorBody
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        CCHost.lambda$installHooks$9(methodHookParam);
    }
}
