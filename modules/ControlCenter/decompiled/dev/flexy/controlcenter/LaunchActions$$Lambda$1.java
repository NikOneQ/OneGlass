package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class LaunchActions$$Lambda$1 implements SafeHook.Body {
    private static final LaunchActions$$Lambda$1 instance = new LaunchActions$$Lambda$1();

    private LaunchActions$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        LaunchActions.lambda$installHooks$0(methodHookParam);
    }
}
