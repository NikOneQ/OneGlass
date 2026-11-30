package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class ShotGate$$Lambda$2 implements SafeHook.Body {
    private static final ShotGate$$Lambda$2 instance = new ShotGate$$Lambda$2();

    private ShotGate$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        ShotGate.lambda$installHooks$1(methodHookParam);
    }
}
