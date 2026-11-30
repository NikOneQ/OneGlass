package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class PopOver$$Lambda$2 implements SafeHook.Body {
    private static final PopOver$$Lambda$2 instance = new PopOver$$Lambda$2();

    private PopOver$$Lambda$2() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        PopOver.lambda$installHooks$1(methodHookParam);
    }
}
