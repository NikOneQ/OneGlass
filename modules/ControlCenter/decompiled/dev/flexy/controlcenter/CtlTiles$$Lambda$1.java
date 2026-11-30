package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import dev.flexy.controlcenter.SafeHook;

/* loaded from: classes.dex */
final /* synthetic */ class CtlTiles$$Lambda$1 implements SafeHook.Body {
    private final int arg$1;

    private CtlTiles$$Lambda$1(int i) {
        this.arg$1 = i;
    }

    public static SafeHook.Body lambdaFactory$(int i) {
        return new CtlTiles$$Lambda$1(i);
    }

    @Override // dev.flexy.controlcenter.SafeHook.Body
    public void run(XC_MethodHook.MethodHookParam methodHookParam) {
        CtlTiles.lambda$hookCtor$0(this.arg$1, methodHookParam);
    }
}
