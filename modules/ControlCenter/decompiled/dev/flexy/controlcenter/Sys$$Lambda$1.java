package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class Sys$$Lambda$1 implements SafeHook.Body {
    private static final Sys$$Lambda$1 instance = new Sys$$Lambda$1();

    private Sys$$Lambda$1() {
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        Sys.lambda$installHooks$0(methodHookParam);
    }
}
