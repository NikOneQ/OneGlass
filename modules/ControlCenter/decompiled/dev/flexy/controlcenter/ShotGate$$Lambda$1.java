package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class ShotGate$$Lambda$1 implements SafeHook.Body {
    private static final ShotGate$$Lambda$1 instance = new ShotGate$$Lambda$1();

    private ShotGate$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        ShotGate.lambda$installHooks$0(methodHookParam);
    }
}
